import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Customer tracking screen for order progress updates.
class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tracking'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SectionCard(child: Text('Track your current orders and view estimated delivery times.')),
            SizedBox(height: 16),
            ListTile(title: Text('Order #1002'), subtitle: Text('In Transit • ETA 5h')), 
            ListTile(title: Text('Order #1003'), subtitle: Text('Awaiting pickup')), 
          ],
        ),
      ),
    );
  }
}
