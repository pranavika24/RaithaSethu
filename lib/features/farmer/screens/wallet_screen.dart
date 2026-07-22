import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Wallet screen for farmers to view earnings and payouts.
class FarmerWalletScreen extends StatelessWidget {
  const FarmerWalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wallet'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SectionCard(child: Text('Track your balance, payout requests, and transaction history.')),
            SizedBox(height: 16),
            ListTile(title: Text('Available Balance'), trailing: Text('₹4,820')),
            ListTile(title: Text('Pending Payout'), trailing: Text('₹1,200')),
          ],
        ),
      ),
    );
  }
}
