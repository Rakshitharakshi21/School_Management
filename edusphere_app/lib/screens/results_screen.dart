import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  Widget _buildResultRow({
    required String subject,
    required String marks,
    required String grade,
    required Color gradeColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 3,
            child: Text(
              subject,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: EdusphereTheme.textPrimary),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              marks,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: EdusphereTheme.textSecondary),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              grade,
              textAlign: TextAlign.end,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: gradeColor),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SpecOverlay(
      imageName: 'edusphere_student_results.png',
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Academic Results', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        drawer: const DrawerMenu(currentRoute: '/results'),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // CGPA card
            Card(
              elevation: 2,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [EdusphereTheme.primary, Colors.deepPurpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  children: [
                    Text(
                      'Cumulative GPA',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '3.82 / 4.0',
                      style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Rank: 4th in Class • Percentile: 95.8%',
                      style: TextStyle(color: Color(0xE6FFFFFF), fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Term Selector Mock
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Semester 1 Grades',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.tune, size: 16),
                  label: const Text('Change Term'),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Grades List Card
            Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Header Row
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            'SUBJECT',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'SCORE',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            'GRADE',
                            textAlign: TextAlign.end,
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    _buildResultRow(
                      subject: 'Advanced Mathematics',
                      marks: '95 / 100',
                      grade: 'A+',
                      gradeColor: Colors.green,
                    ),
                    const Divider(),
                    _buildResultRow(
                      subject: 'Physics: Electromagnetism',
                      marks: '91 / 100',
                      grade: 'A',
                      gradeColor: Colors.green,
                    ),
                    const Divider(),
                    _buildResultRow(
                      subject: 'English Literature',
                      marks: '88 / 100',
                      grade: 'B+',
                      gradeColor: Colors.blue,
                    ),
                    const Divider(),
                    _buildResultRow(
                      subject: 'Computer Science: Python',
                      marks: '98 / 100',
                      grade: 'A+',
                      gradeColor: Colors.green,
                    ),
                    const Divider(),
                    _buildResultRow(
                      subject: 'World History',
                      marks: '84 / 100',
                      grade: 'B',
                      gradeColor: Colors.amber,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
