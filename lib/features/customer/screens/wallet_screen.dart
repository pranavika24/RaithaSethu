import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Customer wallet screen for payment tracking.
class CustomerWalletScreen extends StatelessWidget {
  const CustomerWalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wallet'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SectionCard(child: Text('View your escrow balance, past payments, and invoice history.')),
            SizedBox(height: 16),
            ListTile(title: Text('Escrow balance'), trailing: Text('₹1,500')), 
            ListTile(title: Text('Available funds'), trailing: Text('₹3,250')),
          ],
        ),
      ),
    );
  }
}
