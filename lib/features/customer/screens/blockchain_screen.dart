import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/marketplace_provider.dart';
import '../../../widgets/section_card.dart';

/// Blockchain status and confirmation screen.
class BlockchainScreen extends ConsumerWidget {
  const BlockchainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final blockchainAsync = ref.watch(blockchainProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Blockchain Verification'), backgroundColor: AppColors.primary),
      body: blockchainAsync.when(
        data: (transactions) => Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              const SectionCard(child: Text('Transaction hash, block, and verification status for order tracking.')),
              const SizedBox(height: 16),
              ...transactions.map((tx) => Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(tx['description'] as String),
                  subtitle: Text('${tx['blockId']} • ${tx['timestamp']}'),
                  trailing: Text(tx['verified'] as bool ? 'Verified' : 'Pending'),
                ),
              )),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Unable to load blockchain data: $error')),
      ),
    );
  }
}
