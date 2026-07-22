import 'package:flutter/material.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Screen for farmers to upload crops and manage inventory.
class UploadCropScreen extends StatelessWidget {
  const UploadCropScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Crop'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const SectionCard(child: Text('Add new crop listings with price, quantity and harvest details.')),
            const SizedBox(height: 16),
            TextFormField(decoration: const InputDecoration(labelText: 'Crop name')),
            const SizedBox(height: 12),
            TextFormField(decoration: const InputDecoration(labelText: 'Variety')),
            const SizedBox(height: 12),
            TextFormField(decoration: const InputDecoration(labelText: 'Price per kg')),
            const SizedBox(height: 12),
            TextFormField(decoration: const InputDecoration(labelText: 'Quantity available')),
            const SizedBox(height: 16),
            PrimaryButton(text: 'Upload Crop', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
