import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Customer settings screen for account and notification preferences.
class CustomerSettingsScreen extends StatelessWidget {
  const CustomerSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Manage account settings, notification preferences, and security options.')),
          SizedBox(height: 16),
          ListTile(title: Text('Notifications'), subtitle: Text('Enabled')),
          ListTile(title: Text('Payment methods'), subtitle: Text('Saved cards, UPI')),
        ],
      ),
    );
  }
}
