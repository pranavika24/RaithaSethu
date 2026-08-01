import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../shared/widgets/dashboard_tile.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/auth_provider.dart';
import '../../../widgets/section_card.dart';

/// Farmer dashboard showing upload, AI, live auctions, and wallet summary.
class FarmerDashboardScreen extends ConsumerWidget {
  const FarmerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Farmer Dashboard'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome ${user?.name ?? 'Farmer'}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Manage crops, auctions, and wallet activity from one place.'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(onTap: () => context.go('/farmer/upload'), child: const DashboardTile(title: 'Upload Crop', icon: Icons.file_upload, value: 'Ready')),
          GestureDetector(onTap: () => context.go('/farmer/ai'), child: const DashboardTile(title: 'AI Analysis', icon: Icons.insights, value: 'Live reports')),
          GestureDetector(onTap: () => context.go('/farmer/auction'), child: const DashboardTile(title: 'Live Auction', icon: Icons.gavel, value: '2 active')),
          GestureDetector(onTap: () => context.go('/farmer/wallet'), child: const DashboardTile(title: 'Wallet Balance', icon: Icons.account_balance_wallet, value: '₹ 4,820')),
        ],
      ),
    );
  }
}
