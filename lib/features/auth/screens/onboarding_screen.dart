import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../widgets/section_card.dart';
import '../../../widgets/primary_button.dart';
import '../../../core/colors/app_colors.dart';

/// Onboarding flow for new users.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: AppColors.primary, title: const Text('Welcome to Raitha Sethu')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionCard(
              child: Column(
                children: const [
                  Icon(Icons.chat_bubble_outline, size: 72, color: AppColors.primary),
                  SizedBox(height: 16),
                  Text('AI-driven crop advisory, escrow payment safety, and transparent blockchain tracking.'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SectionCard(
              child: Column(
                children: const [
                  Icon(Icons.security, size: 72, color: AppColors.secondary),
                  SizedBox(height: 16),
                  Text('Secure login, farmer and customer modules, plus a separate admin web dashboard.'),
                ],
              ),
            ),
            const Spacer(),
            PrimaryButton(text: 'Continue to Login', onPressed: () => context.go('/login')),
          ],
        ),
      ),
    );
  }
}
