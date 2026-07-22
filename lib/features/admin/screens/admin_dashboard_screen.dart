import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Admin web dashboard screen accessible only via admin entrypoint.
class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionCard(child: Text('Admin analytics, farmer and customer management, escrow review, and blockchain monitoring.')),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _AdminCard(title: 'Analytics', route: '/admin/analytics'),
                _AdminCard(title: 'Farmers', route: '/admin/farmers'),
                _AdminCard(title: 'Customers', route: '/admin/customers'),
                _AdminCard(title: 'Auctions', route: '/admin/auctions'),
                _AdminCard(title: 'Orders', route: '/admin/orders'),
                _AdminCard(title: 'Escrow', route: '/admin/escrow'),
                _AdminCard(title: 'Blockchain', route: '/admin/blockchain'),
                _AdminCard(title: 'Reports', route: '/admin/reports'),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _AdminCard extends StatelessWidget {
  final String title;
  final String route;

  const _AdminCard({required this.title, required this.route});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go(route),
      child: Container(
        width: 220,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
