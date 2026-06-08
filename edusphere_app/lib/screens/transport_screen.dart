import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class TransportScreen extends StatelessWidget {
  const TransportScreen({super.key});

  Widget _buildDetailRow({required String label, required String value, required IconData icon}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent, size: 18),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: EdusphereTheme.textSecondary),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: EdusphereTheme.textPrimary),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SpecOverlay(
      imageName: 'edusphere_student_transport.png',
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Transport Details', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        drawer: const DrawerMenu(currentRoute: '/transport'),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Bus Details Card
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Route 12 - Morning Bus',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Active',
                            style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    _buildDetailRow(label: 'Bus Number', value: 'LN-26-B-8457', icon: Icons.directions_bus),
                    _buildDetailRow(label: 'Driver Name', value: 'Mr. David Miller', icon: Icons.person_outline),
                    _buildDetailRow(label: 'Driver Contact', value: '+1 (555) 012-3456', icon: Icons.phone_android),
                    _buildDetailRow(label: 'Pickup Point', value: 'Green Valley Apartments Gate 2', icon: Icons.location_on_outlined),
                    _buildDetailRow(label: 'Pickup Time', value: '07:45 AM', icon: Icons.access_time),
                    _buildDetailRow(label: 'Drop-off Time', value: '03:15 PM', icon: Icons.access_time),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Live Map Tracking Area Mockup
            const Text(
              'Live Route Tracker',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
            ),
            const SizedBox(height: 12),
            Container(
              height: 260,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.blueAccent.withOpacity(0.2)),
              ),
              child: Stack(
                children: [
                  // Map mockup graphics using icons and alignments
                  Center(
                    child: Opacity(
                      opacity: 0.15,
                      child: Icon(Icons.map, size: 200, color: Colors.blue[900]),
                    ),
                  ),
                  // Mock routes and bus
                  Positioned(
                    top: 60,
                    left: 60,
                    right: 80,
                    child: Container(
                      height: 4,
                      color: Colors.grey[400],
                    ),
                  ),
                  Positioned(
                    top: 60,
                    bottom: 60,
                    right: 80,
                    child: Container(
                      width: 4,
                      color: Colors.grey[400],
                    ),
                  ),
                  // School Pin
                  const Positioned(
                    bottom: 40,
                    right: 60,
                    child: Column(
                      children: [
                        Icon(Icons.school, color: EdusphereTheme.primary, size: 28),
                        Text('Edusphere High', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  // Pickup Pin
                  const Positioned(
                    top: 40,
                    left: 40,
                    child: Column(
                      children: [
                        Icon(Icons.home, color: Colors.green, size: 28),
                        Text('Your Home', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  // Bus Tracker
                  Positioned(
                    top: 48,
                    right: 140,
                    child: Column(
                      children: [
                        Icon(Icons.directions_bus, color: Colors.orange, size: 32),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.85),
                            borderRadius: BorderRadius.all(Radius.circular(6)),
                          ),
                          child: Text(
                            '2 mins away',
                            style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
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
