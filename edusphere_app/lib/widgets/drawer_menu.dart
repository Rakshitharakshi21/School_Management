import 'package:flutter/material.dart';
import '../theme.dart';

class DrawerMenu extends StatelessWidget {
  final String currentRoute;

  const DrawerMenu({super.key, required this.currentRoute});

  Widget _buildDrawerItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String route,
  }) {
    final bool isSelected = currentRoute == route;
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? EdusphereTheme.primary : EdusphereTheme.textSecondary,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? EdusphereTheme.primary : EdusphereTheme.textPrimary,
        ),
      ),
      selected: isSelected,
      selectedTileColor: EdusphereTheme.primary.withOpacity(0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      onTap: () {
        Navigator.pop(context); // Close drawer
        if (!isSelected) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            // Header
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: EdusphereTheme.primary,
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(
                  'JD',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: EdusphereTheme.primary,
                  ),
                ),
              ),
              accountName: const Text(
                'John Doe',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              accountEmail: const Text(
                'Roll No: 2026042 • Class: X-A',
                style: TextStyle(color: Colors.white70),
              ),
            ),

            // Scrollable Menu Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                children: [
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.dashboard_outlined,
                    title: 'Student Dashboard',
                    route: '/student_dashboard',
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.class_outlined,
                    title: 'My Classes',
                    route: '/classes',
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.assignment_outlined,
                    title: 'Assignments',
                    route: '/assignments',
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.calendar_today_outlined,
                    title: 'Attendance',
                    route: '/attendance',
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.account_balance_wallet_outlined,
                    title: 'Fees & Billing',
                    route: '/fees',
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.schedule_outlined,
                    title: 'Timetable',
                    route: '/timetable',
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.emoji_events_outlined,
                    title: 'Academic Results',
                    route: '/results',
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.notifications_none_outlined,
                    title: 'Notices & Board',
                    route: '/notices',
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.directions_bus_outlined,
                    title: 'Transport Details',
                    route: '/transport',
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.psychology_outlined,
                    title: 'Edusphere AI Tutor',
                    route: '/ai_tutor',
                  ),
                  const Divider(),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.lock_outline,
                    title: 'Change Password',
                    route: '/change_password',
                  ),
                  const Divider(),
                  // Role Swappers
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.supervised_user_circle_outlined,
                    title: 'Teacher Dashboard View',
                    route: '/teacher_dashboard',
                  ),
                  _buildDrawerItem(
                    context: context,
                    icon: Icons.family_restroom_outlined,
                    title: 'Parent Dashboard View',
                    route: '/parent_dashboard',
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.exit_to_app, color: Colors.redAccent),
                    title: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
