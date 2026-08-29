import 'package:flutter/material.dart';
import 'package:capstone_proj/services/borrowing_service.dart';
import 'package:capstone_proj/models/borrowing_request.dart';
import 'package:capstone_proj/widgets/borrowing_card.dart';
import 'package:capstone_proj/widgets/app_drawer.dart';

/// Borrowing requests management screen
class BorrowingScreen extends StatefulWidget {
  final Function(String)? onNavigate;
  final VoidCallback? onLogout;

  const BorrowingScreen({Key? key, this.onNavigate, this.onLogout})
    : super(key: key);

  @override
  State<BorrowingScreen> createState() => _BorrowingScreenState();
}

class _BorrowingScreenState extends State<BorrowingScreen> {
  late BorrowingService _borrowingService;
  BorrowingStatus? _selectedFilter;

  @override
  void initState() {
    super.initState();
    _borrowingService = BorrowingService();
  }

  @override
  Widget build(BuildContext context) {
    final allBorrowings = _selectedFilter == null
        ? _borrowingService.getAllBorrowings()
        : _borrowingService.getBorrowingsByStatus(_selectedFilter!);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Borrowing Requests'),
        backgroundColor: const Color(0xFF2196F3),
      ),
      drawer: AppDrawer(
        currentRoute: '/borrowing',
        onNavigate: (route) => widget.onNavigate?.call(route),
        onLogout: () => widget.onLogout?.call(),
      ),
      body: Column(
        children: [
          // Filter Tabs
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  _buildFilterChip('All', null),
                  const SizedBox(width: 8),
                  _buildFilterChip('Pending', BorrowingStatus.pending),
                  const SizedBox(width: 8),
                  _buildFilterChip('Approved', BorrowingStatus.approved),
                  const SizedBox(width: 8),
                  _buildFilterChip('Rejected', BorrowingStatus.rejected),
                  const SizedBox(width: 8),
                  _buildFilterChip('Active', BorrowingStatus.active),
                  const SizedBox(width: 8),
                  _buildFilterChip('Returned', BorrowingStatus.returned),
                ],
              ),
            ),
          ),
          // Borrowing List
          Expanded(
            child: allBorrowings.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.assignment_late,
                          size: 64,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No borrowing requests',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView(
                    children: allBorrowings
                        .map(
                          (borrowing) => BorrowingCard(
                            borrowing: borrowing,
                            onApprove:
                                borrowing.status == BorrowingStatus.pending
                                ? () async {
                                    final success = await _borrowingService
                                        .approveBorrowing(borrowing.id);
                                    if (mounted) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                success
                                                    ? 'Borrowing approved!'
                                                    : 'Failed to approve',
                                              ),
                                            ),
                                          );
                                      setState(() {});
                                    }
                                  }
                                : null,
                            onReject:
                                borrowing.status == BorrowingStatus.pending
                                ? () async {
                                    final success = await _borrowingService
                                        .rejectBorrowing(
                                          borrowing.id,
                                          reason: 'Rejected by admin',
                                        );
                                    if (mounted) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                success
                                                    ? 'Borrowing rejected!'
                                                    : 'Failed to reject',
                                              ),
                                            ),
                                          );
                                      setState(() {});
                                    }
                                  }
                                : null,
                          ),
                        )
                        .toList(),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, BorrowingStatus? status) {
    final isSelected = _selectedFilter == status;

    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedFilter = selected ? status : null;
        });
      },
      backgroundColor: Colors.grey[200],
      selectedColor: Colors.blue,
      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
    );
  }
}
