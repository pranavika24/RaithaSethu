import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// AI chat screen for farmers to access assistant recommendations.
class FarmerAiChatScreen extends StatelessWidget {
  const FarmerAiChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Chat'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SectionCard(child: Text('Chinese-style conversational AI assistant for crop recommendations and market guidance.')),
            SizedBox(height: 16),
            ListTile(title: Text('You'), subtitle: Text('What is the best fertilizer for my tomatoes?')),
            ListTile(title: Text('Raitha AI'), subtitle: Text('Use organic nitrogen-rich fertilizer and maintain soil pH between 6.0 and 6.5.')),
          ],
        ),
      ),
    );
  }
}
