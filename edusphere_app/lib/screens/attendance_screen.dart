import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  Widget _buildBreakdownCard({required String label, required String count, required Color color}) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            Text(
              count,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: EdusphereTheme.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttendanceLogTile({required String date, required String status, required Color color}) {
    return ListTile(
      title: Text(date, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: const Text('School Hours: 08:00 AM - 02:30 PM'),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          status,
          style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SpecOverlay(
      imageName: 'edusphere_student_attendance.png',
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Attendance', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        drawer: const DrawerMenu(currentRoute: '/attendance'),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Summary Ring Card
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    children: [
                      // Circular Indicator
                      SizedBox(
                        width: 100,
                        height: 100,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            const CircularProgressIndicator(
                              value: 0.925,
                              strokeWidth: 10,
                              backgroundColor: EdusphereTheme.border,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.teal),
                            ),
                            Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    '92.5%',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: EdusphereTheme.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    'Overall',
                                    style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),
                      // Breakdown details
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Attendance Rating',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Excellent! You meet the minimum threshold of 85.0% required for examination eligibility.',
                              style: TextStyle(fontSize: 13, color: EdusphereTheme.textSecondary),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Count stats
              Row(
                children: [
                  Expanded(child: _buildBreakdownCard(label: 'Present', count: '148 Days', color: Colors.teal)),
                  const SizedBox(width: 8),
                  Expanded(child: _buildBreakdownCard(label: 'Absent', count: '8 Days', color: Colors.red)),
                  const SizedBox(width: 8),
                  Expanded(child: _buildBreakdownCard(label: 'On Leave', count: '4 Days', color: Colors.blue)),
                ],
              ),
              const SizedBox(height: 24),

              // Log details
              const Text(
                'Recent Logs',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 1,
                child: ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _buildAttendanceLogTile(date: 'June 08, 2026', status: 'Present', color: Colors.teal),
                    const Divider(height: 1),
                    _buildAttendanceLogTile(date: 'June 05, 2026', status: 'Present', color: Colors.teal),
                    const Divider(height: 1),
                    _buildAttendanceLogTile(date: 'June 04, 2026', status: 'On Leave', color: Colors.blue),
                    const Divider(height: 1),
                    _buildAttendanceLogTile(date: 'June 03, 2026', status: 'Absent', color: Colors.red),
                    const Divider(height: 1),
                    _buildAttendanceLogTile(date: 'June 02, 2026', status: 'Present', color: Colors.teal),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
