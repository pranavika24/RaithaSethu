import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/auth_provider.dart';
import '../../../widgets/section_card.dart';

/// Customer dashboard with marketplace summary, tracking, and wallet.
class CustomerDashboardScreen extends ConsumerWidget {
  const CustomerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Customer Dashboard'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hello ${user?.name ?? 'Customer'}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Browse crops, place bids, and follow every transaction safely.'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ListTile(leading: const Icon(Icons.storefront), title: const Text('Marketplace'), subtitle: const Text('Find verified farm produce'), onTap: () => context.go('/customer/marketplace')),
          ListTile(leading: const Icon(Icons.search), title: const Text('Search'), subtitle: const Text('Filter by crop, quality, and price'), onTap: () => context.go('/customer/search')),
          ListTile(leading: const Icon(Icons.lock), title: const Text('Escrow Payment'), subtitle: const Text('Secure payment release'), onTap: () => context.go('/customer/escrow')),
          ListTile(leading: const Icon(Icons.verified), title: const Text('Blockchain'), subtitle: const Text('Transparent transaction history'), onTap: () => context.go('/customer/blockchain')),
        ],
      ),
    );
  }
}
