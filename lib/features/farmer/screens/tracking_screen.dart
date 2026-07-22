import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Delivery tracking screen for farmers.
class FarmerTrackingScreen extends StatelessWidget {
  const FarmerTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tracking'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SectionCard(child: Text('View order pickup, transit progress, and delivery confirmation.')),
            SizedBox(height: 16),
            ListTile(title: Text('Order #1001'), subtitle: Text('Dispatched'), trailing: Text('2h ago')),
            ListTile(title: Text('Order #1002'), subtitle: Text('In Transit'), trailing: Text('ETA 6h')),
          ],
        ),
      ),
    );
  }
}
