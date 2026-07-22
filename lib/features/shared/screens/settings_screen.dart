import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Shared settings screen for both farmer and customer modules.
class SharedSettingsScreen extends StatelessWidget {
  const SharedSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Manage app settings for both consumer and farmer experiences.')),
          SizedBox(height: 16),
          ListTile(title: Text('Language'), subtitle: Text('English')),
          ListTile(title: Text('Notifications'), subtitle: Text('Enabled')),
        ],
      ),
    );
  }
}
