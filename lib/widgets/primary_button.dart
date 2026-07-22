import 'package:flutter/material.dart';
import '../core/colors/app_colors.dart';

/// A reusable primary action button used across screens.
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool enabled;

  const PrimaryButton({super.key, required this.text, required this.onPressed, this.enabled = true});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: enabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        backgroundColor: AppColors.primary,
      ),
      child: Text(text),
    );
  }
}
