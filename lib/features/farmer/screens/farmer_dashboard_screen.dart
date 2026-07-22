import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../shared/widgets/dashboard_tile.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Farmer dashboard showing upload, AI, live auctions, and wallet summary.
class FarmerDashboardScreen extends StatelessWidget {
  const FarmerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Farmer Dashboard'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionCard(child: Text('Welcome Farmer, manage your crops, auctions, and wallet here.')),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => context.go('/farmer/upload'),
            child: const DashboardTile(title: 'Upload Crop', icon: Icons.file_upload, value: 'Ready'),
          ),
          GestureDetector(
            onTap: () => context.go('/farmer/ai'),
            child: const DashboardTile(title: 'AI Analysis', icon: Icons.insights, value: '5 reports'),
          ),
          GestureDetector(
            onTap: () => context.go('/farmer/auction'),
            child: const DashboardTile(title: 'Live Auction', icon: Icons.gavel, value: '2 active'),
          ),
          GestureDetector(
            onTap: () => context.go('/farmer/wallet'),
            child: const DashboardTile(title: 'Wallet Balance', icon: Icons.account_balance_wallet, value: '₹ 4,820'),
          ),
        ],
      ),
    );
  }
}
