import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class AssignmentsScreen extends StatelessWidget {
  const AssignmentsScreen({super.key});

  Widget _buildAssignmentItem({
    required String subject,
    required String title,
    required String dueDate,
    required String points,
    required String status,
    required Color statusColor,
    bool showButton = false,
  }) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: EdusphereTheme.primary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    subject,
                    style: const TextStyle(
                      color: EdusphereTheme.primary,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  points,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.calendar_month, size: 14, color: EdusphereTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text(
                      'Due: $dueDate',
                      style: const TextStyle(fontSize: 12, color: EdusphereTheme.textSecondary),
                    ),
                  ],
                ),
                Text(
                  status,
                  style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
            if (showButton) ...[
              const Divider(height: 24),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: EdusphereTheme.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.upload_file, size: 16),
                  label: const Text('Submit Assignment', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SpecOverlay(
      imageName: 'edusphere_student_assignments.png',
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Assignments', style: TextStyle(fontWeight: FontWeight.bold)),
            bottom: const TabBar(
              indicatorColor: EdusphereTheme.primary,
              labelColor: EdusphereTheme.primary,
              unselectedLabelColor: EdusphereTheme.textSecondary,
              tabs: [
                Tab(text: 'Pending'),
                Tab(text: 'Submitted'),
              ],
            ),
          ),
          drawer: const DrawerMenu(currentRoute: '/assignments'),
          body: TabBarView(
            children: [
              // Pending
              ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  _buildAssignmentItem(
                    subject: 'Physics',
                    title: 'Electromagnetic Induction Lab Report',
                    dueDate: 'June 12, 2026',
                    points: '100 Pts',
                    status: '3 Days Left',
                    statusColor: Colors.orange,
                    showButton: true,
                  ),
                  _buildAssignmentItem(
                    subject: 'Mathematics',
                    title: 'Calculus: Derivatives & Integration Worksheet',
                    dueDate: 'June 15, 2026',
                    points: '50 Pts',
                    status: '6 Days Left',
                    statusColor: Colors.teal,
                    showButton: true,
                  ),
                  _buildAssignmentItem(
                    subject: 'Computer Science',
                    title: 'Data Structures: Binary Trees in Python',
                    dueDate: 'June 20, 2026',
                    points: '80 Pts',
                    status: '11 Days Left',
                    statusColor: Colors.teal,
                    showButton: true,
                  ),
                ],
              ),
              // Submitted
              ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  _buildAssignmentItem(
                    subject: 'English Lit',
                    title: 'Critical Essay on Shakespeare\'s Hamlet',
                    dueDate: 'Submitted on June 4',
                    points: 'Grade: A+ (98/100)',
                    status: 'Graded',
                    statusColor: Colors.green,
                  ),
                  _buildAssignmentItem(
                    subject: 'Chemistry',
                    title: 'Chemical Bonding and Molecular Geometry',
                    dueDate: 'Submitted on May 30',
                    points: 'Grade: A (92/100)',
                    status: 'Graded',
                    statusColor: Colors.green,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
