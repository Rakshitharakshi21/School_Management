import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class TimetableScreen extends StatelessWidget {
  const TimetableScreen({super.key});

  Widget _buildTimeSlot({
    required String time,
    required String subject,
    required String teacher,
    required String room,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: EdusphereTheme.border),
      ),
      child: Row(
        children: [
          // Time Column
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                time.split(' - ')[0],
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: EdusphereTheme.primary),
              ),
              const SizedBox(height: 4),
              Text(
                time.split(' - ')[1],
                style: const TextStyle(fontSize: 11, color: EdusphereTheme.textSecondary),
              ),
            ],
          ),
          const SizedBox(width: 16),
          // Vertical Accent Line
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 16),
          // Course Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: EdusphereTheme.textPrimary),
                ),
                const SizedBox(height: 4),
                Text(
                  '$teacher • $room',
                  style: const TextStyle(fontSize: 12, color: EdusphereTheme.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SpecOverlay(
      imageName: 'edusphere_student_timetable.png',
      child: DefaultTabController(
        length: 5,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('School Timetable', style: TextStyle(fontWeight: FontWeight.bold)),
            bottom: const TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicatorColor: EdusphereTheme.primary,
              labelColor: EdusphereTheme.primary,
              unselectedLabelColor: EdusphereTheme.textSecondary,
              tabs: [
                Tab(text: 'Mon'),
                Tab(text: 'Tue'),
                Tab(text: 'Wed'),
                Tab(text: 'Thu'),
                Tab(text: 'Fri'),
              ],
            ),
          ),
          drawer: const DrawerMenu(currentRoute: '/timetable'),
          body: TabBarView(
            children: [
              // Monday slots
              ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  _buildTimeSlot(
                    time: '08:30 AM - 09:45 AM',
                    subject: 'Advanced Mathematics',
                    teacher: 'Prof. Richard Feynman',
                    room: 'Room 302',
                    color: Colors.blue,
                  ),
                  _buildTimeSlot(
                    time: '10:00 AM - 11:15 AM',
                    subject: 'Physics: Electromagnetism',
                    teacher: 'Dr. Albert Einstein',
                    room: 'Physics Lab 1',
                    color: Colors.red,
                  ),
                  _buildTimeSlot(
                    time: '11:30 AM - 12:45 PM',
                    subject: 'English Literature',
                    teacher: 'Ms. Jane Austen',
                    room: 'Room 204',
                    color: Colors.green,
                  ),
                  _buildTimeSlot(
                    time: '01:30 PM - 02:45 PM',
                    subject: 'Computer Science: Python',
                    teacher: 'Prof. Alan Turing',
                    room: 'Computer Lab 3',
                    color: Colors.purple,
                  ),
                ],
              ),
              // Tuesday slots
              ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  _buildTimeSlot(
                    time: '08:30 AM - 09:45 AM',
                    subject: 'Chemistry Practical',
                    teacher: 'Dr. Marie Curie',
                    room: 'Chemistry Lab 2',
                    color: Colors.teal,
                  ),
                  _buildTimeSlot(
                    time: '10:00 AM - 11:15 AM',
                    subject: 'World History',
                    teacher: 'Dr. Herodotus',
                    room: 'Room 101',
                    color: Colors.amber,
                  ),
                  _buildTimeSlot(
                    time: '11:30 AM - 12:45 PM',
                    subject: 'Advanced Mathematics',
                    teacher: 'Prof. Richard Feynman',
                    room: 'Room 302',
                    color: Colors.blue,
                  ),
                ],
              ),
              // Wednesday slots (similar)
              ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  _buildTimeSlot(
                    time: '08:30 AM - 09:45 AM',
                    subject: 'Physics: Electromagnetism',
                    teacher: 'Dr. Albert Einstein',
                    room: 'Physics Lab 1',
                    color: Colors.red,
                  ),
                  _buildTimeSlot(
                    time: '10:00 AM - 11:15 AM',
                    subject: 'Computer Science: Data Structures',
                    teacher: 'Prof. Alan Turing',
                    room: 'Computer Lab 3',
                    color: Colors.purple,
                  ),
                ],
              ),
              // Thursday slots (similar)
              ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  _buildTimeSlot(
                    time: '08:30 AM - 09:45 AM',
                    subject: 'English Literature',
                    teacher: 'Ms. Jane Austen',
                    room: 'Room 204',
                    color: Colors.green,
                  ),
                  _buildTimeSlot(
                    time: '10:00 AM - 11:15 AM',
                    subject: 'World History',
                    teacher: 'Dr. Herodotus',
                    room: 'Room 101',
                    color: Colors.amber,
                  ),
                ],
              ),
              // Friday slots (similar)
              ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  _buildTimeSlot(
                    time: '08:30 AM - 09:45 AM',
                    subject: 'Chemistry Practical',
                    teacher: 'Dr. Marie Curie',
                    room: 'Chemistry Lab 2',
                    color: Colors.teal,
                  ),
                  _buildTimeSlot(
                    time: '10:00 AM - 11:15 AM',
                    subject: 'Advanced Mathematics',
                    teacher: 'Prof. Richard Feynman',
                    room: 'Room 302',
                    color: Colors.blue,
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
