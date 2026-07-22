import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Filter screen for marketplace search results.
class FiltersScreen extends StatelessWidget {
  const FiltersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Filters'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: const [
            SectionCard(child: Text('Apply filters by crop type, price range, rating, and delivery preference.')),
            SizedBox(height: 12),
            ListTile(title: Text('Crop Type'), subtitle: Text('All')),
            ListTile(title: Text('Price Range'), subtitle: Text('₹50 - ₹300')),
            ListTile(title: Text('Distance'), subtitle: Text('Within 50 km')),
          ],
        ),
      ),
    );
  }
}
