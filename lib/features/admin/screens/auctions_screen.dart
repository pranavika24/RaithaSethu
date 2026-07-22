import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Admin auction monitoring screen.
class AuctionsScreen extends StatelessWidget {
  const AuctionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Auctions'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Monitor live auctions, bids, and settlement performance.')),
          SizedBox(height: 16),
          ListTile(title: Text('Tomatoes auction'), subtitle: Text('Current bid ₹88.00')), 
          ListTile(title: Text('Chillies auction'), subtitle: Text('Current bid ₹49.50')), 
        ],
      ),
    );
  }
}
