import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../widgets/primary_button.dart';
import '../../../core/colors/app_colors.dart';

/// Escrow payment placeholder screen for secure order workflows.
class EscrowPaymentScreen extends StatelessWidget {
  const EscrowPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escrow Payment'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionCard(child: Text('Hold payment in escrow until the delivery is verified.')),
            const SizedBox(height: 16),
            const ListTile(title: Text('Amount'), trailing: Text('₹4,250')), 
            const ListTile(title: Text('Status'), trailing: Text('Held')), 
            const SizedBox(height: 16),
            PrimaryButton(text: 'Release Payment', onPressed: () {}),
            const SizedBox(height: 12),
            TextButton(onPressed: () {}, child: const Text('Request Refund')),
          ],
        ),
      ),
    );
  }
}
