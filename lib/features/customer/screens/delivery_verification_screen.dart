import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Delivery verification screen for customers.
class DeliveryVerificationScreen extends StatelessWidget {
  const DeliveryVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Delivery Verification'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SectionCard(child: Text('Verify the delivery condition and release escrow after acceptance.')),
            SizedBox(height: 16),
            ListTile(title: Text('Order #1001'), subtitle: Text('Delivered on time, quality verified.')),
            SizedBox(height: 16),
            Text('Tap verify to release payment to the farmer.'),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary), child: const Text('Confirm Delivery')),
      ),
    );
  }
}
