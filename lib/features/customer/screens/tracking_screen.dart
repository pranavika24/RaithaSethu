import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/marketplace_provider.dart';

class TrackingScreen extends ConsumerWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(ordersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Track Order'), backgroundColor: AppColors.primary),
      body: ordersAsync.when(
        data: (orders) {
          final order = orders.isNotEmpty ? orders.first : null;
          final currentStep = order != null && order['deliveryStatus'] == 'delivered' ? 4 : 2;

          return Stepper(
            currentStep: currentStep,
            controlsBuilder: (context, details) => const SizedBox.shrink(),
            steps: [
              Step(title: const Text('Order Received'), content: const Text('Your order has been placed.'), isActive: true),
              Step(title: const Text('Payment Secured'), content: const Text('Escrow payment has been secured.'), isActive: true),
              Step(title: const Text('Farmer Accepted'), content: const Text('The farmer accepted your order.'), isActive: true),
              Step(title: const Text('Shipment'), content: const Text('Your order is being shipped.'), isActive: currentStep >= 3),
              Step(title: const Text('Delivered'), content: const Text('Your order has been delivered.'), isActive: currentStep >= 4),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Unable to load tracking: $error')),
      ),
    );
  }
}