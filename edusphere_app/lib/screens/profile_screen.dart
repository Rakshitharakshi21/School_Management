import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget _buildDetailRow({required String label, required String value, required IconData icon}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        children: [
          Icon(icon, color: EdusphereTheme.primary, size: 20),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: EdusphereTheme.textSecondary),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: EdusphereTheme.textPrimary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SpecOverlay(
      imageName: 'edusphere_student_profile.png',
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        drawer: const DrawerMenu(currentRoute: '/profile'),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Student Profile Header
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 48,
                      backgroundColor: EdusphereTheme.primary,
                      child: Text(
                        'JD',
                        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'John Doe',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Roll Number: 2026042 • Class X-A',
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Session: 2025-2026 (Active)',
                        style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Detailed Info Cards
            const Text(
              'Personal Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildDetailRow(label: 'Date of Birth', value: 'September 14, 2010', icon: Icons.cake_outlined),
                    const Divider(),
                    _buildDetailRow(label: 'Gender', value: 'Male', icon: Icons.face_outlined),
                    const Divider(),
                    _buildDetailRow(label: 'Blood Group', value: 'O-Positive (O+)', icon: Icons.bloodtype_outlined),
                    const Divider(),
                    _buildDetailRow(label: 'Emergency Contact', value: '+1 (555) 019-2834', icon: Icons.phone_outlined),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            const Text(
              'Parent & Guardian Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildDetailRow(label: 'Father\'s Name', value: 'Robert Doe', icon: Icons.person_outline),
                    const Divider(),
                    _buildDetailRow(label: 'Mother\'s Name', value: 'Mary Doe', icon: Icons.person_outline),
                    const Divider(),
                    _buildDetailRow(label: 'Residential Address', value: '42 Baker Street, London, NW1', icon: Icons.home_outlined),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
