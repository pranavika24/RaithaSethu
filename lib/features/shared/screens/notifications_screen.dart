import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Notifications center for all user alerts.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Receive notifications for new bids, security events, and delivery updates.')),
          SizedBox(height: 16),
          ListTile(title: Text('New bid received'), subtitle: Text('Your tomato auction has a new INR 85 bid.')),
          ListTile(title: Text('Escrow release'), subtitle: Text('Payment released for order #1001.')),
        ],
      ),
    );
  }
}
