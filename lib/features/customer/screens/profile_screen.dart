import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Customer profile screen for personal and delivery settings.
class CustomerProfileScreen extends StatelessWidget {
  const CustomerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customer Profile'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SectionCard(child: Text('Manage customer profile, delivery addresses, and payment preferences.')),
            SizedBox(height: 16),
            ListTile(title: Text('Name'), subtitle: Text('Arun Kumar')),
            ListTile(title: Text('Email'), subtitle: Text('arun@example.com')),
            ListTile(title: Text('Delivery Address'), subtitle: Text('Trichy, Tamil Nadu')),
          ],
        ),
      ),
    );
  }
}
