import 'package:flutter/material.dart';
import 'package:capstone_proj/services/borrowing_service.dart';
import 'package:capstone_proj/widgets/borrowing_card.dart';
import 'package:capstone_proj/widgets/app_drawer.dart';

/// Active borrowings management screen
class ActiveBorrowingsScreen extends StatefulWidget {
  final Function(String)? onNavigate;
  final VoidCallback? onLogout;

  const ActiveBorrowingsScreen({Key? key, this.onNavigate, this.onLogout})
    : super(key: key);

  @override
  State<ActiveBorrowingsScreen> createState() => _ActiveBorrowingsScreenState();
}

class _ActiveBorrowingsScreenState extends State<ActiveBorrowingsScreen> {
  late BorrowingService _borrowingService;

  @override
  void initState() {
    super.initState();
    _borrowingService = BorrowingService();
  }

  @override
  Widget build(BuildContext context) {
    final activeBorrowings = _borrowingService.getActiveBorrowings();
    final overdueBorrowings = _borrowingService.getOverdueBorrowings();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Active Borrowings'),
        backgroundColor: const Color(0xFF2196F3),
      ),
      drawer: AppDrawer(
        currentRoute: '/active-borrowings',
        onNavigate: (route) => widget.onNavigate?.call(route),
        onLogout: () => widget.onLogout?.call(),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overdue Warning
            if (overdueBorrowings.isNotEmpty) ...[
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning, color: Colors.red, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Overdue Items Alert',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${overdueBorrowings.length} item(s) are overdue',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Overdue Borrowings Section
            if (overdueBorrowings.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Text(
                  'Overdue Borrowings',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ),
              ...overdueBorrowings.map(
                (borrowing) => BorrowingCard(
                  borrowing: borrowing,
                  onReturn: () async {
                    final success = await _borrowingService
                        .processBorrowingReturn(
                          borrowing.id,
                          returnDate: DateTime.now(),
                        );
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            success
                                ? 'Equipment returned!'
                                : 'Failed to process return',
                          ),
                        ),
                      );
                      setState(() {});
                    }
                  },
                ),
              ),
            ],

            // Active Borrowings Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Text(
                'Active Borrowings',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),

            if (activeBorrowings.isEmpty)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.done_all, size: 64, color: Colors.grey[300]),
                    const SizedBox(height: 16),
                    Text(
                      'No active borrowings',
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              )
            else
              ...activeBorrowings
                  .where((b) => !b.isOverdue)
                  .map(
                    (borrowing) => BorrowingCard(
                      borrowing: borrowing,
                      onReturn: () async {
                        final success = await _borrowingService
                            .processBorrowingReturn(
                              borrowing.id,
                              returnDate: DateTime.now(),
                            );
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                success
                                    ? 'Equipment returned!'
                                    : 'Failed to process return',
                              ),
                            ),
                          );
                          setState(() {});
                        }
                      },
                    ),
                  )
                  .toList(),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
