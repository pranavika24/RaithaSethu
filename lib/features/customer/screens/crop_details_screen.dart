import 'package:flutter/material.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Detailed crop listing screen for bidding and escrow payment.
class CropDetailsScreen extends StatelessWidget {
  const CropDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crop Details'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionCard(child: Text('Organic Tomatoes • Roma
Seller: Priya Farmowner
Current bid: ₹84.50 / kg')), 
            const SizedBox(height: 16),
            PrimaryButton(text: 'Place Bid', onPressed: () {}),
            const SizedBox(height: 12),
            PrimaryButton(text: 'Secure with Escrow', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
