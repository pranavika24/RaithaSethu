import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Admin escrow monitoring and dispute screen.
class EscrowScreen extends StatelessWidget {
  const EscrowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escrow'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Monitor escrow holds, releases, refunds, and active disputes.')),
          SizedBox(height: 16),
          ListTile(title: Text('Order #1001'), subtitle: Text('Held')), 
          ListTile(title: Text('Dispute #D12'), subtitle: Text('Under review')), 
        ],
      ),
    );
  }
}
