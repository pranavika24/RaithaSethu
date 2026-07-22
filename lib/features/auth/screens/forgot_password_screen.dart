import 'package:flutter/material.dart';
import '../../../widgets/primary_button.dart';
import '../../../core/colors/app_colors.dart';

/// Forgot password placeholder flow.
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forgot Password'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Enter your email to receive a reset link.', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            TextFormField(decoration: const InputDecoration(labelText: 'Email address')),
            const SizedBox(height: 16),
            PrimaryButton(text: 'Send Reset Link', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
