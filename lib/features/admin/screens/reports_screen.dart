import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Admin reports screen.
class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reports'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Generate business reports and export marketplace metrics.')),
          SizedBox(height: 16),
          ListTile(title: Text('Revenue Trend'), subtitle: Text('Up 18%')), 
          ListTile(title: Text('Escrow Efficiency'), subtitle: Text('94% released')), 
        ],
      ),
    );
  }
}
