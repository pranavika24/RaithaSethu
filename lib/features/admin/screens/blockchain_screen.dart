import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Admin blockchain history and verification screen.
class AdminBlockchainScreen extends StatelessWidget {
  const AdminBlockchainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Blockchain'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Audit blockchain transactions and verify hash history.')),
          SizedBox(height: 16),
          ListTile(title: Text('Txn abc123'), subtitle: Text('Verified')), 
          ListTile(title: Text('Txn def456'), subtitle: Text('Pending verification')), 
        ],
      ),
    );
  }
}
