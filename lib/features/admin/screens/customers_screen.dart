import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Admin customer management screen.
class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customers'), backgroundColor: AppColors.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(child: Text('Review customers, dispute history, and activity patterns.')),
          SizedBox(height: 16),
          ListTile(title: Text('Arun Kumar'), subtitle: Text('5 orders placed')), 
          ListTile(title: Text('Meena Devi'), subtitle: Text('1 dispute resolved')), 
        ],
      ),
    );
  }
}
