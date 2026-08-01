import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/marketplace_provider.dart';
import '../../../widgets/section_card.dart';

/// Marketplace screen for customers to browse crops.
class MarketplaceScreen extends ConsumerWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final marketplaceAsync = ref.watch(marketplaceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Marketplace'), backgroundColor: AppColors.primary),
      body: marketplaceAsync.when(
        data: (crops) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SectionCard(child: Text('Browse verified crops from farmers with live auction and escrow options.')),
            const SizedBox(height: 12),
            ...crops.map((crop) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const Icon(Icons.eco),
                title: Text(crop.name),
                subtitle: Text('₹${crop.pricePerKg.toStringAsFixed(2)} / kg • ${crop.variety}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                onTap: () => context.go('/customer/crop-details'),
              ),
            )),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Unable to load marketplace: $error')),
      ),
    );
  }
}
