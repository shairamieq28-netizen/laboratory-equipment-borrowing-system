import 'package:flutter/material.dart';
import 'package:capstone_proj/models/student.dart';
import 'package:capstone_proj/models/borrowing_request.dart';
import 'package:capstone_proj/services/borrowing_service.dart';
import 'package:capstone_proj/widgets/borrowing_card.dart';
import 'package:intl/intl.dart';

class StudentRecordsScreen extends StatefulWidget {
  final Student student;
  final Function() onBack;

  const StudentRecordsScreen({
    Key? key,
    required this.student,
    required this.onBack,
  }) : super(key: key);

  @override
  State<StudentRecordsScreen> createState() => _StudentRecordsScreenState();
}

class _StudentRecordsScreenState extends State<StudentRecordsScreen> {
  late BorrowingService _borrowingService;
  String _selectedFilter = 'All';
  final List<String> _filterOptions = [
    'All',
    'Pending',
    'Active',
    'Returned',
    'Overdue',
    'Rejected',
  ];

  @override
  void initState() {
    super.initState();
    _borrowingService = BorrowingService();
  }

  List<BorrowingRequest> _getFilteredBorrowings() {
    var borrowings = _borrowingService
        .getAllBorrowings()
        .where((b) => b.borrowerId == widget.student.id)
        .toList();

    if (_selectedFilter != 'All') {
      borrowings = borrowings
          .where((b) => b.status.name == _selectedFilter.toLowerCase())
          .toList();
    }

    // Sort by date (newest first)
    borrowings.sort((a, b) => b.dateRequested.compareTo(a.dateRequested));

    return borrowings;
  }

  Map<String, int> _getStats() {
    final all = _borrowingService
        .getAllBorrowings()
        .where((b) => b.borrowerId == widget.student.id)
        .toList();

    return {
      'total': all.length,
      'pending': all.where((b) => b.status.name == 'pending').length,
      'active': all.where((b) => b.status.name == 'active').length,
      'returned': all.where((b) => b.status.name == 'returned').length,
      'overdue': all.where((b) => b.status.name == 'overdue').length,
      'rejected': all.where((b) => b.status.name == 'rejected').length,
    };
  }

  @override
  Widget build(BuildContext context) {
    final filteredBorrowings = _getFilteredBorrowings();
    final stats = _getStats();

    return WillPopScope(
      onWillPop: () {
        widget.onBack();
        return Future.value(false);
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Borrowing Records'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: widget.onBack,
          ),
        ),
        body: Column(
          children: [
            // Summary Cards
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: _buildSummaryCard(
                      label: 'Total',
                      count: stats['total'] ?? 0,
                      color: Colors.blue,
                      icon: Icons.list,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildSummaryCard(
                      label: 'Active',
                      count: stats['active'] ?? 0,
                      color: Colors.green,
                      icon: Icons.check_circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildSummaryCard(
                      label: 'Overdue',
                      count: stats['overdue'] ?? 0,
                      color: Colors.red,
                      icon: Icons.warning,
                    ),
                  ),
                ],
              ),
            ),

            // Filter Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _filterOptions.map((filter) {
                    final isSelected = _selectedFilter == filter;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(filter),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedFilter = filter;
                          });
                        },
                        backgroundColor: Colors.grey[200],
                        selectedColor: const Color(0xFF2196F3),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey[700],
                          fontSize: 12,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Records List
            Expanded(
              child: filteredBorrowings.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.history,
                            size: 64,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No records found',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Your borrowing requests will appear here',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.only(
                        left: 16,
                        right: 16,
                        bottom: 22,
                      ),
                      itemCount: filteredBorrowings.length,
                      itemBuilder: (context, index) {
                        final borrowing = filteredBorrowings[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: BorrowingCard(
                            borrowing: borrowing,
                            onTap: () {
                              _showBorrowingDetails(borrowing);
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard({
    required String label,
    required int count,
    required Color color,
    required IconData icon,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 4),
            Text(
              count.toString(),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(fontSize: 10, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  void _showBorrowingDetails(BorrowingRequest borrowing) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Request Details',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildDetailRow('Request ID:', borrowing.id),
                _buildDetailRow('Equipment:', borrowing.equipmentName),
                _buildDetailRow('Quantity:', borrowing.quantity.toString()),
                _buildDetailRow(
                  'Date Requested:',
                  DateFormat('MMM dd, yyyy').format(borrowing.dateRequested),
                ),
                if (borrowing.borrowDate != null)
                  _buildDetailRow(
                    'Borrow Date:',
                    DateFormat('MMM dd, yyyy').format(borrowing.borrowDate!),
                  ),
                _buildDetailRow(
                  'Expected Return:',
                  DateFormat('MMM dd, yyyy')
                      .format(borrowing.expectedReturnDate),
                ),
                if (borrowing.actualReturnDate != null)
                  _buildDetailRow(
                    'Actual Return:',
                    DateFormat('MMM dd, yyyy')
                        .format(borrowing.actualReturnDate!),
                  ),
                _buildDetailRow('Purpose:', borrowing.purpose),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _getStatusColor(borrowing.status),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _getStatusIcon(borrowing.status),
                        color: Colors.white,
                        size: 16,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        borrowing.status.name.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      if (borrowing.isOverdue)
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red[700],
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '${borrowing.daysOverdue} days overdue',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(BorrowingStatus status) {
    switch (status) {
      case BorrowingStatus.pending:
        return Colors.orange;
      case BorrowingStatus.approved:
        return Colors.blue;
      case BorrowingStatus.rejected:
        return Colors.red;
      case BorrowingStatus.active:
        return Colors.green;
      case BorrowingStatus.returned:
        return Colors.teal;
      case BorrowingStatus.overdue:
        return Colors.red;
      case BorrowingStatus.notYetReturned:
        return Colors.purple;
    }
  }

  IconData _getStatusIcon(BorrowingStatus status) {
    switch (status) {
      case BorrowingStatus.pending:
        return Icons.schedule;
      case BorrowingStatus.approved:
        return Icons.check;
      case BorrowingStatus.rejected:
        return Icons.close;
      case BorrowingStatus.active:
        return Icons.check_circle;
      case BorrowingStatus.returned:
        return Icons.done_all;
      case BorrowingStatus.overdue:
        return Icons.warning;
      case BorrowingStatus.notYetReturned:
        return Icons.help;
    }
  }
}
