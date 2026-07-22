import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// AI chat placeholder for customer support and crop advice.
class CustomerAiChatScreen extends StatelessWidget {
  const CustomerAiChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Chat'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SectionCard(child: Text('Ask Raitha AI about product quality, payment disputes, and delivery support.')),
            SizedBox(height: 16),
            ListTile(title: Text('You'), subtitle: Text('How do I confirm delivery verification?')),
            ListTile(title: Text('Raitha AI'), subtitle: Text('Review the product, then confirm to release escrow funds to the farmer.')),
          ],
        ),
      ),
    );
  }
}
