import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Order management screen for farmers.
class FarmerOrdersScreen extends StatelessWidget {
  const FarmerOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Review orders, confirm deliveries, and monitor order status.')),
          SizedBox(height: 16),
          ListTile(title: Text('Order #1001'), subtitle: Text('Tomatoes • ₹3,400'), trailing: Text('Pending')),
          ListTile(title: Text('Order #1002'), subtitle: Text('Chillies • ₹1,200'), trailing: Text('In Transit')),
        ],
      ),
    );
  }
}
