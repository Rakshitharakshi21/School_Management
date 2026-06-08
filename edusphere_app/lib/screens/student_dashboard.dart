import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.05),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              radius: 20,
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: EdusphereTheme.textPrimary,
                  ),
                ),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: EdusphereTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Color color,
    required String route,
  }) {
    return Card(
      elevation: 1,
      child: InkWell(
        onTap: () => Navigator.pushReplacementNamed(context, route),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: color.withOpacity(0.1),
                radius: 24,
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: EdusphereTheme.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SpecOverlay(
      imageName: 'edusphere_student_dashboard.png',
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Edusphere',
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 0.5),
          ),
          actions: [
            IconButton(
              icon: const Badge(
                label: Text('2'),
                child: Icon(Icons.notifications_outlined),
              ),
              onPressed: () => Navigator.pushReplacementNamed(context, '/notices'),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const CircleAvatar(
                backgroundColor: EdusphereTheme.primary,
                radius: 16,
                child: Text(
                  'JD',
                  style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
              onPressed: () => Navigator.pushReplacementNamed(context, '/profile'),
            ),
            const SizedBox(width: 12),
          ],
        ),
        drawer: const DrawerMenu(currentRoute: '/student_dashboard'),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Widget
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [EdusphereTheme.primary, EdusphereTheme.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: EdusphereTheme.primary.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Welcome Back, John!',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Grade 10-A • Academic Year 2026',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                    const Divider(color: Colors.white24, height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Class Teacher: Ms. Sarah Miller',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Active Student',
                            style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Stats Row
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      title: 'Attendance',
                      value: '92.5%',
                      icon: Icons.calendar_today_outlined,
                      color: Colors.teal,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildStatCard(
                      title: 'Average Grade',
                      value: 'A (3.82)',
                      icon: Icons.emoji_events_outlined,
                      color: Colors.amber,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Navigation Header
              const Text(
                'Quick Navigation',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: EdusphereTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 12),

              // Features Grid
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 0.95,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                children: [
                  _buildMenuCard(
                    context: context,
                    title: 'My Classes',
                    icon: Icons.class_outlined,
                    color: Colors.blue,
                    route: '/classes',
                  ),
                  _buildMenuCard(
                    context: context,
                    title: 'Assignments',
                    icon: Icons.assignment_outlined,
                    color: Colors.purple,
                    route: '/assignments',
                  ),
                  _buildMenuCard(
                    context: context,
                    title: 'Attendance',
                    icon: Icons.calendar_month_outlined,
                    color: Colors.teal,
                    route: '/attendance',
                  ),
                  _buildMenuCard(
                    context: context,
                    title: 'Fees & Billing',
                    icon: Icons.account_balance_wallet_outlined,
                    color: Colors.red,
                    route: '/fees',
                  ),
                  _buildMenuCard(
                    context: context,
                    title: 'Timetable',
                    icon: Icons.schedule_outlined,
                    color: Colors.orange,
                    route: '/timetable',
                  ),
                  _buildMenuCard(
                    context: context,
                    title: 'Academic Results',
                    icon: Icons.assessment_outlined,
                    color: Colors.indigo,
                    route: '/results',
                  ),
                  _buildMenuCard(
                    context: context,
                    title: 'Transport Details',
                    icon: Icons.directions_bus_outlined,
                    color: Colors.cyan,
                    route: '/transport',
                  ),
                  _buildMenuCard(
                    context: context,
                    title: 'Notices Board',
                    icon: Icons.notifications_none_outlined,
                    color: Colors.deepOrange,
                    route: '/notices',
                  ),
                  _buildMenuCard(
                    context: context,
                    title: 'AI Tutor Chat',
                    icon: Icons.psychology_outlined,
                    color: Colors.green,
                    route: '/ai_tutor',
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Upcoming Event Card
              const Text(
                'Recent Notice',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: EdusphereTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 1,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.amber.withOpacity(0.1),
                    child: const Icon(Icons.info_outline, color: Colors.amber),
                  ),
                  title: const Text(
                    'Annual Science Fair 2026 Registration',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text('Deadline: June 15th • Details in Notices'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                  onTap: () => Navigator.pushReplacementNamed(context, '/notices'),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
