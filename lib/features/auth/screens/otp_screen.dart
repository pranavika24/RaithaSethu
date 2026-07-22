import 'package:flutter/material.dart';
import '../../../widgets/primary_button.dart';
import '../../../core/colors/app_colors.dart';

/// OTP verification UI to complete authentication flows.
class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OTP Verification'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Enter the OTP sent to your registered email or phone number.'),
            const SizedBox(height: 16),
            TextFormField(decoration: const InputDecoration(labelText: '6-digit code')),
            const SizedBox(height: 24),
            PrimaryButton(text: 'Verify OTP', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
