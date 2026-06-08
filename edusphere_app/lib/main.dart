import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/splash_screen.dart';
import 'screens/get_start_screen.dart';
import 'screens/login_screen.dart';
import 'screens/student_dashboard.dart';
import 'screens/classes_screen.dart';
import 'screens/assignments_screen.dart';
import 'screens/attendance_screen.dart';
import 'screens/fees_screen.dart';
import 'screens/timetable_screen.dart';
import 'screens/results_screen.dart';
import 'screens/notices_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/transport_screen.dart';
import 'screens/ai_tutor_screen.dart';
import 'screens/change_password_screen.dart';
import 'screens/teacher_dashboard.dart';
import 'screens/parent_dashboard.dart';
import 'screens/course_details_screen.dart';

void main() {
  runApp(const EdusphereApp());
}

class EdusphereApp extends StatelessWidget {
  const EdusphereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Edusphere Mobile',
      debugShowCheckedModeBanner: false,
      theme: EdusphereTheme.lightTheme,
      darkTheme: EdusphereTheme.darkTheme,
      themeMode: ThemeMode.light, // Default light theme, dynamically responsive
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const EdusphereSplashScreen(),
        '/get_start': (context) => const GetStartScreen(),
        '/login': (context) => const LoginScreen(),
        '/student_dashboard': (context) => const StudentDashboard(),
        '/classes': (context) => const ClassesScreen(),
        '/assignments': (context) => const AssignmentsScreen(),
        '/attendance': (context) => const AttendanceScreen(),
        '/fees': (context) => const FeesScreen(),
        '/timetable': (context) => const TimetableScreen(),
        '/results': (context) => const ResultsScreen(),
        '/notices': (context) => const NoticesScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/transport': (context) => const TransportScreen(),
        '/ai_tutor': (context) => const AITutorScreen(),
        '/change_password': (context) => const ChangePasswordScreen(),
        '/teacher_dashboard': (context) => const TeacherDashboard(),
        '/parent_dashboard': (context) => const ParentDashboard(),
        '/course_details': (context) => CourseDetailsScreen(),
      },
    );
  }
}
