import 'package:flutter/material.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Bid placement screen for marketplace auctions.
class BidScreen extends StatelessWidget {
  const BidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Place a Bid'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionCard(child: Text('Enter your bid amount and confirm participation in the auction.')),
            const SizedBox(height: 16),
            TextFormField(decoration: const InputDecoration(labelText: 'Bid amount (₹)')),
            const SizedBox(height: 16),
            PrimaryButton(text: 'Submit Bid', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
