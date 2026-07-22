import 'package:flutter/material.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Signup UI for farmers and customers.
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionCard(
              child: Column(
                children: const [
                  Text('Create an account', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  SizedBox(height: 16),
                ],
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(decoration: const InputDecoration(labelText: 'Full Name')),
            const SizedBox(height: 12),
            TextFormField(decoration: const InputDecoration(labelText: 'Email address')),
            const SizedBox(height: 12),
            TextFormField(obscureText: true, decoration: const InputDecoration(labelText: 'Password')),
            const SizedBox(height: 16),
            PrimaryButton(text: 'Create Account', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
