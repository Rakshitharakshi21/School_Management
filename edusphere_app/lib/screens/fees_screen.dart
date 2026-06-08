import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class FeesScreen extends StatelessWidget {
  const FeesScreen({super.key});

  Widget _buildTransactionTile({
    required String title,
    required String date,
    required String amount,
    required String status,
    required Color statusColor,
  }) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(date),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            amount,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 2),
          Text(
            status,
            style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      leading: CircleAvatar(
        backgroundColor: Colors.grey.withOpacity(0.1),
        child: const Icon(Icons.receipt_long, color: EdusphereTheme.textSecondary),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SpecOverlay(
      imageName: 'edusphere_student_fees.png',
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Fees & Billing', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        drawer: const DrawerMenu(currentRoute: '/fees'),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Outstanding Invoice Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFEF4444), Color(0xFFB91C1C)], // Red Warning Gradient
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.withOpacity(0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Outstanding Balance',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '\$1,250.00',
                    style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  const Row(
                    children: [
                      Icon(Icons.calendar_month, color: Colors.white70, size: 16),
                      SizedBox(width: 6),
                      Text(
                        'Due Date: June 25, 2026',
                        style: TextStyle(color: Color(0xE6FFFFFF), fontSize: 13),
                      ),
                    ],
                  ),
                  const Divider(color: Colors.white30, height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFFB91C1C),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        // Payment gateway integration mockup
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Redirecting to Payment Gateway...')),
                        );
                      },
                      child: const Text(
                        'Pay Outstanding Fees',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Payments History Section
            const Text(
              'Payment History',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: EdusphereTheme.textPrimary),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 1,
              child: Column(
                children: [
                  _buildTransactionTile(
                    title: 'Tuition Fee - Q1',
                    date: 'Paid on April 05, 2026',
                    amount: '\$2,500.00',
                    status: 'Paid',
                    statusColor: Colors.green,
                  ),
                  const Divider(height: 1),
                  _buildTransactionTile(
                    title: 'Transport Fee - Q1',
                    date: 'Paid on April 05, 2026',
                    amount: '\$450.00',
                    status: 'Paid',
                    statusColor: Colors.green,
                  ),
                  const Divider(height: 1),
                  _buildTransactionTile(
                    title: 'Science Lab Deposit',
                    date: 'Paid on March 12, 2026',
                    amount: '\$150.00',
                    status: 'Paid',
                    statusColor: Colors.green,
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
