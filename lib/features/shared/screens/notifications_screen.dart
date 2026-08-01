import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/marketplace_provider.dart';
import '../../../widgets/section_card.dart';

/// Notifications center for all user alerts.
class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationsAsync = ref.watch(notificationsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications'), backgroundColor: AppColors.primary),
      body: notificationsAsync.when(
        data: (notifications) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SectionCard(child: Text('Receive notifications for new bids, security events, and delivery updates.')),
            const SizedBox(height: 16),
            ...notifications.map((notification) => ListTile(
              title: Text(notification['message'] as String),
              subtitle: Text(notification['type'] as String),
              trailing: notification['read'] as bool ? const Icon(Icons.check_circle_outline) : const Icon(Icons.notifications_active),
            )),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Unable to load notifications: $error')),
      ),
    );
  }
}
