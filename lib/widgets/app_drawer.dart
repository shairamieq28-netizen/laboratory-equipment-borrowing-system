import 'package:flutter/material.dart';
import 'package:capstone_proj/services/auth_service.dart';

/// Application navigation drawer
class AppDrawer extends StatelessWidget {
  final Function(String)? onNavigate;
  final VoidCallback? onLogout;
  final String currentRoute;

  const AppDrawer({
    Key? key,
    this.onNavigate,
    this.onLogout,
    this.currentRoute = '/',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final user = authService.currentUser;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF2196F3)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Icon(
                  Icons.admin_panel_settings,
                  size: 48,
                  color: Colors.white,
                ),
                const SizedBox(height: 12),
                Text(
                  user?.fullName ?? 'Administrator',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  user?.role ?? 'Admin',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.dashboard,
            label: 'Dashboard',
            routeName: '/dashboard',
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'MANAGEMENT',
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.devices,
            label: 'Equipment',
            routeName: '/equipment',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.assignment,
            label: 'Borrowing Requests',
            routeName: '/borrowing',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.history,
            label: 'Active Borrowings',
            routeName: '/active-borrowings',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.receipt,
            label: 'Records',
            routeName: '/records',
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'ADMINISTRATION',
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.people,
            label: 'Users',
            routeName: '/users',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.settings,
            label: 'Settings',
            routeName: '/settings',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.help_outline,
            label: 'FAQ',
            routeName: '/faq',
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              onLogout?.call();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String routeName,
  }) {
    final isActive = currentRoute == routeName;

    return ListTile(
      leading: Icon(icon, color: isActive ? Colors.blue : Colors.grey),
      title: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.blue : Colors.black87,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isActive,
      selectedTileColor: Colors.blue.withOpacity(0.1),
      onTap: () {
        Navigator.pop(context);
        onNavigate?.call(routeName);
      },
    );
  }
}
