import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class NoticesScreen extends StatelessWidget {
  const NoticesScreen({super.key});

  Widget _buildNoticeCard({
    required BuildContext context,
    required String title,
    required String date,
    required String category,
    required Color catColor,
    required String body,
  }) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 16),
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
                    color: catColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    category.toUpperCase(),
                    style: TextStyle(
                      color: catColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  date,
                  style: const TextStyle(fontSize: 12, color: EdusphereTheme.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: EdusphereTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, color: EdusphereTheme.textSecondary, height: 1.4),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(title),
                      content: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Date: $date • Category: $category', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                            const SizedBox(height: 16),
                            Text(body, style: const TextStyle(fontSize: 14, height: 1.5)),
                          ],
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text('Read Full Announcement'),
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
      imageName: 'edusphere_student_notices.png',
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Notices & Board', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        drawer: const DrawerMenu(currentRoute: '/notices'),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildNoticeCard(
              context: context,
              title: 'Annual Science Fair 2026 Registration Open',
              date: 'June 08, 2026',
              category: 'Event',
              catColor: Colors.teal,
              body: 'The registration portal for the Edusphere Annual Science Fair 2026 is officially open. Students from classes VIII to XII can submit their project synopses. This year\'s theme is "Sustainable Engineering Solutions for Climate Change". Projects must be submitted in teams of max 3 members. The deadline for registration is June 15th, 2026. Top projects will win cash awards and certificates.',
            ),
            _buildNoticeCard(
              context: context,
              title: 'School Timings Revision During Summer Heat Wave',
              date: 'June 05, 2026',
              category: 'Urgent',
              catColor: Colors.red,
              body: 'Pursuant to state government directives regarding extreme heat waves, the school timings have been temporarily adjusted. Starting tomorrow, classes will commence at 07:30 AM and end at 01:00 PM. Bus schedules will run exactly 30 minutes earlier. Afternoon remedial classes stand suspended until further notice. Parents are requested to ensure students bring water bottles and wear summer hats.',
            ),
            _buildNoticeCard(
              context: context,
              title: 'Summer Vacation & Holiday Assignments Schedule',
              date: 'June 02, 2026',
              category: 'Holiday',
              catColor: Colors.blue,
              body: 'Summer vacations will commence from June 24th, 2026 and the school will reopen on August 04th, 2026. Holiday homework and project specifications have been updated on the Student Assignment page. Students are advised to complete their readings and assignments before the reopening date.',
            ),
          ],
        ),
      ),
    );
  }
}
