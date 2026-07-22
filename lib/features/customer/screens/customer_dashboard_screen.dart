import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Customer dashboard with marketplace summary, tracking, and wallet.
class CustomerDashboardScreen extends StatelessWidget {
  const CustomerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customer Dashboard'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionCard(child: Text('Explore crops, participate in auctions, verify deliveries, and track blockchain confirmations.')),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.storefront),
            title: const Text('Marketplace'),
            subtitle: const Text('Find verified farm produce'),
            onTap: () => context.go('/customer/marketplace'),
          ),
          ListTile(
            leading: const Icon(Icons.search),
            title: const Text('Search'),
            subtitle: const Text('Filter by crop, quality, and price'),
            onTap: () => context.go('/customer/search'),
          ),
          ListTile(
            leading: const Icon(Icons.lock),
            title: const Text('Escrow Payment'),
            subtitle: const Text('Secure payment release'),
            onTap: () => context.go('/customer/escrow'),
          ),
          ListTile(
            leading: const Icon(Icons.verified),
            title: const Text('Blockchain'),
            subtitle: const Text('Transparent transaction history'),
            onTap: () => context.go('/customer/blockchain'),
          ),
        ],
      ),
    );
  }
}
