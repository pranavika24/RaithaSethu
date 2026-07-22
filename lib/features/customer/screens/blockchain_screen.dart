import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Blockchain status and confirmation screen.
class BlockchainScreen extends StatelessWidget {
  const BlockchainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Blockchain Verification'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SectionCard(child: Text('Transaction hash, timestamp, and verification status for order tracking.')),
            SizedBox(height: 16),
            ListTile(title: Text('Hash'), subtitle: Text('0000abcdeffedcba0000')),
            ListTile(title: Text('Verified'), trailing: Text('Yes')),
            ListTile(title: Text('Timestamp'), subtitle: Text('2026-07-21 12:30:00 UTC')),
          ],
        ),
      ),
    );
  }
}
