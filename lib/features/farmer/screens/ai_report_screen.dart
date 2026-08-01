import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/marketplace_provider.dart';
import '../../../widgets/section_card.dart';

/// AI analysis and report screen for farmer crop insights.
class AiReportScreen extends ConsumerWidget {
  const AiReportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final marketplaceAsync = ref.watch(marketplaceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('AI Analysis'), backgroundColor: AppColors.primary),
      body: marketplaceAsync.when(
        data: (crops) {
          final crop = crops.isNotEmpty ? crops.first : null;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionCard(child: Text('AI predicts crop health, disease risk, and yield estimates.')),
                const SizedBox(height: 12),
                ListTile(title: const Text('Recommendation'), subtitle: Text(crop != null ? 'Premium listing recommended for ${crop.name}.' : 'No crop available yet.')),
                ListTile(title: const Text('Quality Score'), subtitle: Text(crop != null ? '87%' : 'Pending')),
                ListTile(title: const Text('Yield Estimate'), subtitle: Text(crop != null ? '320 kg' : 'Pending')),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Unable to load AI report: $error')),
      ),
    );
  }
}
