import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/marketplace_provider.dart';
import '../../../widgets/section_card.dart';

/// Live auction screen for farmers to monitor ongoing bids.
class LiveAuctionScreen extends ConsumerWidget {
  const LiveAuctionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auctionsAsync = ref.watch(auctionsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Live Auction'), backgroundColor: AppColors.primary),
      body: auctionsAsync.when(
        data: (auctions) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SectionCard(child: Text('Observe bids across your listed crops in real time.')),
            const SizedBox(height: 12),
            ...auctions.map((auction) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Text(auction['crop'] as String),
                subtitle: Text('Highest bid: ₹${auction['highestBid']} • ${auction['highestBidder']}'),
                trailing: Text(auction['timeLeft'] as String),
              ),
            )),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Unable to load auctions: $error')),
      ),
    );
  }
}
