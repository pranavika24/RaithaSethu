import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Admin analytics screen.
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analytics'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('High-level metrics and marketplace KPIs for the admin dashboard.')),
          SizedBox(height: 16),
          ListTile(title: Text('Monthly GMV'), subtitle: Text('₹1.2M')),
          ListTile(title: Text('Active Disputes'), subtitle: Text('8')),
        ],
      ),
    );
  }
}
