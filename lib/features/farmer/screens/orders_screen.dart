import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/marketplace_provider.dart';
import '../../../widgets/section_card.dart';

/// Order management screen for farmers.
class FarmerOrdersScreen extends ConsumerWidget {
  const FarmerOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(ordersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Orders'), backgroundColor: AppColors.primary),
      body: ordersAsync.when(
        data: (orders) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SectionCard(child: Text('Review orders, confirm deliveries, and monitor order status.')),
            const SizedBox(height: 16),
            ...orders.map((order) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Text('Order ${order['id']}'),
                subtitle: Text('Payment: ${order['paymentStatus']} • Delivery: ${order['deliveryStatus']}'),
                trailing: Text(order['status'] as String),
              ),
            )),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Unable to load orders: $error')),
      ),
    );
  }
}
