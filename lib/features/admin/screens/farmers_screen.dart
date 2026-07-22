import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Admin view for managing farmers.
class FarmersScreen extends StatelessWidget {
  const FarmersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Farmers'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Review farmer accounts, approvals, and performance metrics.')),
          SizedBox(height: 16),
          ListTile(title: Text('Priya Farmowner'), subtitle: Text('Verified • 24 listings')), 
          ListTile(title: Text('Arun Farm'), subtitle: Text('Pending verification')), 
        ],
      ),
    );
  }
}
