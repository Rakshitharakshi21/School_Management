import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class ParentDashboard extends StatelessWidget {
  const ParentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SpecOverlay(
      imageName: 'edusphere_parent_dashboard.png',
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Parent Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        drawer: const DrawerMenu(currentRoute: '/parent_dashboard'),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Parent Profile info
            Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 28,
                      backgroundColor: EdusphereTheme.primary,
                      child: Text('RD', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Mr. Robert Doe',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Parent of: John Doe (Class X-A)',
                          style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Child Performance Summary
            const Text(
              'John\'s Academic Summary',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.school, color: Colors.teal),
                      title: const Text('Overall Grade Point Average (GPA)'),
                      trailing: const Text('3.82 / 4.0', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      onTap: () => Navigator.pushReplacementNamed(context, '/results'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.calendar_month, color: Colors.blueAccent),
                      title: const Text('Class Attendance Rating'),
                      trailing: const Text('92.5%', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      onTap: () => Navigator.pushReplacementNamed(context, '/attendance'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.receipt_long, color: Colors.red),
                      title: const Text('Pending Term Fee Balance'),
                      trailing: const Text('\$1,250.00', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
                      onTap: () => Navigator.pushReplacementNamed(context, '/fees'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Parent Actions
            const Text(
              'Parent Actions & Meetings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 1,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.forum_outlined, color: EdusphereTheme.primary),
                    title: const Text('Chat with Class Advisor (Ms. Miller)'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.connect_without_contact_outlined, color: EdusphereTheme.primary),
                    title: const Text('Request Parent-Teacher Association (PTA) Meeting'),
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
