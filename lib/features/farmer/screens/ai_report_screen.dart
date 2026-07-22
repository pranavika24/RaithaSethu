import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// AI analysis and report screen for farmer crop insights.
class AiReportScreen extends StatelessWidget {
  const AiReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Analysis'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SectionCard(child: Text('AI predicts crop health, disease risk, and yield estimates.')),
            SizedBox(height: 12),
            ListTile(title: Text('Recommendation'), subtitle: Text('Use organic fertilizer and irrigate in the morning.')),
            ListTile(title: Text('Quality Score'), subtitle: Text('87%')),
            ListTile(title: Text('Yield Estimate'), subtitle: Text('320 kg')),          
          ],
        ),
      ),
    );
  }
}
