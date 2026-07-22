import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Farmer profile management screen.
class FarmerProfileScreen extends StatelessWidget {
  const FarmerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Farmer Profile'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SectionCard(child: Text('Manage farmer profile details, bank account, and verification documents.')),
            SizedBox(height: 16),
            ListTile(title: Text('Name'), subtitle: Text('Priya Farmowner')),
            ListTile(title: Text('Email'), subtitle: Text('priya@example.com')),
            ListTile(title: Text('Farm Location'), subtitle: Text('Tiruchirapalli, Tamil Nadu')),
          ],
        ),
      ),
    );
  }
}
