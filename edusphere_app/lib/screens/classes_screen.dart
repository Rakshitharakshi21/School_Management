import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class ClassesScreen extends StatelessWidget {
  const ClassesScreen({super.key});

  Widget _buildClassCard({
    required String subject,
    required String teacher,
    required String time,
    required String room,
    required String status,
    required Color statusColor,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              decoration: BoxDecoration(
                color: EdusphereTheme.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.school_outlined, color: EdusphereTheme.primary, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        subject,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: EdusphereTheme.textPrimary,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          status,
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Teacher: $teacher',
                    style: const TextStyle(fontSize: 13, color: EdusphereTheme.textSecondary),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.access_time, size: 14, color: EdusphereTheme.textSecondary),
                      const SizedBox(width: 4),
                      Text(
                        time,
                        style: const TextStyle(fontSize: 12, color: EdusphereTheme.textSecondary),
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.location_on_outlined, size: 14, color: EdusphereTheme.textSecondary),
                      const SizedBox(width: 4),
                      Text(
                        room,
                        style: const TextStyle(fontSize: 12, color: EdusphereTheme.textSecondary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SpecOverlay(
      imageName: 'edusphere_my_classes.png',
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Classes', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        drawer: const DrawerMenu(currentRoute: '/classes'),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            const Text(
              "Today's Schedule",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
            ),
            const SizedBox(height: 16),
            _buildClassCard(
              subject: 'Advanced Mathematics',
              teacher: 'Prof. Richard Feynman',
              time: '08:30 AM - 09:45 AM',
              room: 'Room 302',
              status: 'Completed',
              statusColor: Colors.grey,
            ),
            _buildClassCard(
              subject: 'Physics: Electromagnetism',
              teacher: 'Dr. Albert Einstein',
              time: '10:00 AM - 11:15 AM',
              room: 'Physics Lab 1',
              status: 'Live Now',
              statusColor: Colors.red,
            ),
            _buildClassCard(
              subject: 'English Literature',
              teacher: 'Ms. Jane Austen',
              time: '11:30 AM - 12:45 PM',
              room: 'Room 204',
              status: 'Upcoming',
              statusColor: Colors.blue,
            ),
            _buildClassCard(
              subject: 'Computer Science: Python',
              teacher: 'Prof. Alan Turing',
              time: '01:30 PM - 02:45 PM',
              room: 'Computer Lab 3',
              status: 'Upcoming',
              statusColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}
