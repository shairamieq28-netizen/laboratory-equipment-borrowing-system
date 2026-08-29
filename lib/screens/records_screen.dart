import 'package:flutter/material.dart';
import 'package:capstone_proj/services/borrowing_service.dart';
import 'package:capstone_proj/models/borrowing_request.dart';
import 'package:capstone_proj/widgets/borrowing_card.dart';
import 'package:capstone_proj/widgets/app_drawer.dart';

/// Records and history screen
class RecordsScreen extends StatefulWidget {
  final Function(String)? onNavigate;
  final VoidCallback? onLogout;

  const RecordsScreen({Key? key, this.onNavigate, this.onLogout})
    : super(key: key);

  @override
  State<RecordsScreen> createState() => _RecordsScreenState();
}

class _RecordsScreenState extends State<RecordsScreen> {
  late BorrowingService _borrowingService;
  String _selectedTab = 'all';

  @override
  void initState() {
    super.initState();
    _borrowingService = BorrowingService();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Records & Reports'),
        backgroundColor: const Color(0xFF2196F3),
      ),
      drawer: AppDrawer(
        currentRoute: '/records',
        onNavigate: (route) => widget.onNavigate?.call(route),
        onLogout: () => widget.onLogout?.call(),
      ),
      body: Column(
        children: [
          // Tab Selection
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                _buildTabButton('All', 'all'),
                const SizedBox(width: 8),
                _buildTabButton('Borrowing History', 'borrowing'),
                const SizedBox(width: 8),
                _buildTabButton('Returned', 'returned'),
                const SizedBox(width: 8),
                _buildTabButton('Overdue', 'overdue'),
                const SizedBox(width: 8),
                _buildTabButton('Rejected', 'rejected'),
              ],
            ),
          ),
          // Content
          Expanded(child: _buildTabContent()),
        ],
      ),
    );
  }

  Widget _buildTabButton(String label, String tabName) {
    final isSelected = _selectedTab == tabName;

    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedTab = selected ? tabName : 'all';
        });
      },
      backgroundColor: Colors.grey[200],
      selectedColor: Colors.blue,
      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
    );
  }

  Widget _buildTabContent() {
    List<BorrowingRequest> records = [];

    switch (_selectedTab) {
      case 'borrowing':
        records = _borrowingService.getBorrowingsByStatus(
          BorrowingStatus.active,
        );
        break;
      case 'returned':
        records = _borrowingService.getReturnedBorrowings();
        break;
      case 'overdue':
        records = _borrowingService.getOverdueBorrowings();
        break;
      case 'rejected':
        records = _borrowingService.getBorrowingsByStatus(
          BorrowingStatus.rejected,
        );
        break;
      default:
        records = _borrowingService.getAllBorrowings();
    }

    if (records.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.folder_open, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text(
              'No records found',
              style: Theme.of(context).textTheme.bodyLarge
                  ?.copyWith(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView(
      children: records
          .map((record) => BorrowingCard(borrowing: record))
          .toList(),
    );
  }
}
