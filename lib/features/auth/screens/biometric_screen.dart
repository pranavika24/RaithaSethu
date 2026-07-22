import 'package:flutter/material.dart';
import '../../../widgets/primary_button.dart';
import '../../../core/colors/app_colors.dart';

/// Biometric login placeholder screen.
class BiometricScreen extends StatelessWidget {
  const BiometricScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Biometric Login'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.fingerprint, size: 86, color: AppColors.primary),
            const SizedBox(height: 24),
            const Text('Use fingerprint or face unlock to sign in securely.', textAlign: TextAlign.center),
            const SizedBox(height: 32),
            PrimaryButton(text: 'Continue with Biometrics', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
