import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class TeacherDashboard extends StatelessWidget {
  const TeacherDashboard({super.key});

  Widget _buildStatCard({required String title, required String count, required IconData icon, required Color color}) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  count,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: EdusphereTheme.textSecondary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SpecOverlay(
      imageName: 'edusphere_teacher_dashboard.png',
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Teacher Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        drawer: const DrawerMenu(currentRoute: '/teacher_dashboard'),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Teacher Profile Welcome
            Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 28,
                      backgroundColor: EdusphereTheme.primary,
                      child: Text('SM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Ms. Sarah Miller',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Class Advisor: X-A • Department of Physics',
                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Class Stats Grid
            _buildStatCard(title: 'Total Students in X-A', count: '32 Students', icon: Icons.people_outline, color: Colors.blue),
            const SizedBox(height: 8),
            _buildStatCard(title: 'Class Average GPA', count: '3.64 / 4.0', icon: Icons.school_outlined, color: Colors.teal),
            const SizedBox(height: 8),
            _buildStatCard(title: 'Today\'s Attendance Rate', count: '94.8%', icon: Icons.checklist_outlined, color: Colors.amber),
            const SizedBox(height: 24),

            // Action Quicklinks
            const Text(
              'Teacher Actions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 1,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.note_add_outlined, color: EdusphereTheme.primary),
                    title: const Text('Post New Announcement / Notice'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.grading, color: EdusphereTheme.primary),
                    title: const Text('Grade Student Assignments'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.how_to_reg_outlined, color: EdusphereTheme.primary),
                    title: const Text('Take Attendance (Roll Call)'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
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
