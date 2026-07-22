import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Admin order management screen.
class AdminOrdersScreen extends StatelessWidget {
  const AdminOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Review order statuses, dispute flags, and transaction volume.')),
          SizedBox(height: 16),
          ListTile(title: Text('Order #1001'), subtitle: Text('Escrow held')), 
          ListTile(title: Text('Order #1002'), subtitle: Text('Completed')), 
        ],
      ),
    );
  }
}
