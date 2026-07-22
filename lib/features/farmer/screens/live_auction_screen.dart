import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Live auction screen for farmers to monitor ongoing bids.
class LiveAuctionScreen extends StatelessWidget {
  const LiveAuctionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Auction'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Observe bids across your listed crops in real time.')),
          SizedBox(height: 12),
          ListTile(title: Text('Tomatoes'), subtitle: Text('Current bid: ₹82.00'), trailing: Text('2h left')),
          ListTile(title: Text('Green Chillies'), subtitle: Text('Current bid: ₹48.50'), trailing: Text('1h left')),
        ],
      ),
    );
  }
}
