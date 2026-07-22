import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Marketplace screen for customers to browse crops.
class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Marketplace'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionCard(child: Text('Browse verified crops from farmers with live auction and escrow options.')),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.eco),
              title: const Text('Organic Tomatoes'),
              subtitle: const Text('₹84.50 / kg • Roma variety'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
