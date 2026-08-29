import 'package:flutter/material.dart';
import 'package:capstone_proj/models/equipment.dart';
import 'package:capstone_proj/services/auth_service.dart';
import 'package:capstone_proj/services/equipment_service.dart';
import 'package:capstone_proj/services/borrowing_service.dart';
import 'package:capstone_proj/widgets/dashboard_card.dart';
import 'package:capstone_proj/widgets/app_drawer.dart';

/// Dashboard screen showing laboratory overview and statistics
class DashboardScreen extends StatefulWidget {
  final Function(String)? onNavigate;
  final VoidCallback? onLogout;

  const DashboardScreen({Key? key, this.onNavigate, this.onLogout})
    : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late final AuthService _authService;
  late final EquipmentService _equipmentService;
  late final BorrowingService _borrowingService;

  @override
  void initState() {
    super.initState();
    _authService = AuthService();
    _equipmentService = EquipmentService();
    _borrowingService = BorrowingService();
  }

  @override
  Widget build(BuildContext context) {
    final greeting = _authService.getGreeting();
    final currentDate = DateTime.now();
    final dateString = _formatDate(currentDate);

    // Get statistics
    final equipmentStats = _equipmentService.getEquipmentStats();
    final borrowingStats = _borrowingService.getBorrowingStats();
    final allEquipment = _equipmentService.getAllEquipment();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laboratory Equipment System'),
        backgroundColor: const Color(0xFF2196F3),
        elevation: 0,
      ),
      drawer: AppDrawer(
        currentRoute: '/dashboard',
        onNavigate: (route) {
          widget.onNavigate?.call(route);
        },
        onLogout: () {
          _authService.logout();
          widget.onLogout?.call();
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting Section
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  greeting,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  dateString,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: Colors.grey[600]),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Overview Cards
            Text(
              'Overview',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            // First Row of Cards
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                DashboardCard(
                  title: 'Total Equipment',
                  value: '${equipmentStats['total'] ?? 0}',
                  icon: Icons.devices,
                  backgroundColor: const Color(0xFFE3F2FD),
                  iconColor: const Color(0xFF2196F3),
                  onTap: () => widget.onNavigate?.call('/equipment'),
                ),
                DashboardCard(
                  title: 'Available',
                  value: '${equipmentStats['available'] ?? 0}',
                  icon: Icons.check_circle,
                  backgroundColor: const Color(0xFFE8F5E9),
                  iconColor: const Color(0xFF4CAF50),
                ),
                DashboardCard(
                  title: 'Borrowed',
                  value: '${equipmentStats['borrowed'] ?? 0}',
                  icon: Icons.shopping_cart,
                  backgroundColor: const Color(0xFFFFF3E0),
                  iconColor: const Color(0xFFFF9800),
                ),
                DashboardCard(
                  title: 'Pending Requests',
                  value: '${borrowingStats['pending'] ?? 0}',
                  icon: Icons.pending_actions,
                  backgroundColor: const Color(0xFFFCE4EC),
                  iconColor: const Color(0xFFE91E63),
                  onTap: () => widget.onNavigate?.call('/borrowing'),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Second Row of Cards
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                DashboardCard(
                  title: 'Overdue Items',
                  value: '${borrowingStats['overdue'] ?? 0}',
                  icon: Icons.warning,
                  backgroundColor: const Color(0xFFFFEBEE),
                  iconColor: const Color(0xFFF44336),
                ),
                DashboardCard(
                  title: 'Under Maintenance',
                  value:
                      '${allEquipment.where((e) => e.status == EquipmentStatus.maintenance).length}',
                  icon: Icons.build,
                  backgroundColor: const Color(0xFFE0F2F1),
                  iconColor: const Color(0xFF009688),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Quick Actions Section
            Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: _buildQuickActionButton(
                    context,
                    icon: Icons.add_circle_outline,
                    label: 'Borrow Equipment',
                    onTap: () => widget.onNavigate?.call('/borrowing'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildQuickActionButton(
                    context,
                    icon: Icons.assignment_return,
                    label: 'Return Equipment',
                    onTap: () => widget.onNavigate?.call('/active-borrowings'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _buildQuickActionButton(
                    context,
                    icon: Icons.qr_code_scanner,
                    label: 'Scan Student ID',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('QR scanning coming soon'),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildQuickActionButton(
                    context,
                    icon: Icons.help_outline,
                    label: 'FAQ',
                    onTap: () => widget.onNavigate?.call('/faq'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Recent Activity Section
            Text(
              'Recent Activity',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildActivityItem(
                    icon: Icons.devices,
                    iconColor: Colors.blue,
                    text: 'Arduino Uno borrowed by Juan Dela Cruz',
                    timestamp: 'Today 10:30 AM',
                  ),
                  const SizedBox(height: 12),
                  _buildActivityItem(
                    icon: Icons.assignment_return,
                    iconColor: Colors.green,
                    text: 'Ultrasonic Sensor returned by Jose Garcia',
                    timestamp: 'Yesterday 2:45 PM',
                  ),
                  const SizedBox(height: 12),
                  _buildActivityItem(
                    icon: Icons.build,
                    iconColor: Colors.orange,
                    text: 'Oscilloscope marked under maintenance',
                    timestamp: 'August 25, 2:00 PM',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue, width: 1.5),
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.blue, size: 32),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(fontWeight: FontWeight.w600, color: Colors.blue),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityItem({
    required IconData icon,
    required Color iconColor,
    required String text,
    required String timestamp,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: iconColor, size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(text, style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 4),
              Text(
                timestamp,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    final days = [
      'Sunday',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
    ];
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${days[date.weekday % 7]}, ${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
