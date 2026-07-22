import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Admin settings screen for dashboard configuration.
class AdminSettingsScreen extends StatelessWidget {
  const AdminSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Configure admin users, notification channels, and system settings.')),
          SizedBox(height: 16),
          ListTile(title: Text('User access'), subtitle: Text('2 admins')), 
          ListTile(title: Text('System mode'), subtitle: Text('Production')), 
        ],
      ),
    );
  }
}
