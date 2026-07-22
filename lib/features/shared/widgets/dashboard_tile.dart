import 'package:flutter/material.dart';
import '../../../core/colors/app_colors.dart';

/// Dashboard tile used for quick feature cards.
class DashboardTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final String value;

  const DashboardTile({super.key, required this.title, required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: AppColors.secondary.withOpacity(0.16), child: Icon(icon, color: AppColors.secondary)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
      ),
    );
  }
}
