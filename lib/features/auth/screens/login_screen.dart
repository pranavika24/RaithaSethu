import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_card.dart';
import '../../../core/colors/app_colors.dart';

/// Shared login UI for farmers and customers.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Welcome back', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  TextFormField(decoration: const InputDecoration(labelText: 'Email')),
                  const SizedBox(height: 12),
                  TextFormField(obscureText: true, decoration: const InputDecoration(labelText: 'Password')),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Checkbox(value: true, onChanged: (_) {}),
                      const Text('Remember me'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            PrimaryButton(text: 'Farmer Login', onPressed: () => context.go('/farmer')),
            const SizedBox(height: 12),
            PrimaryButton(text: 'Customer Login', onPressed: () => context.go('/customer')),
            const SizedBox(height: 12),
            TextButton(onPressed: () => context.go('/forgot-password'), child: const Text('Forgot password?')),
            const SizedBox(height: 8),
            TextButton(onPressed: () => context.go('/signup'), child: const Text('Create an account')),
            const SizedBox(height: 8),
            TextButton(onPressed: () => context.go('/biometric'), child: const Text('Use Biometric Login')),
          ],
        ),
      ),
    );
  }
}
