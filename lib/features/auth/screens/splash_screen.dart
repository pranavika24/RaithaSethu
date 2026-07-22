import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../widgets/primary_button.dart';
import '../../../core/colors/app_colors.dart';

/// Splash screen that leads into onboarding or login.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.agriculture, size: 96, color: Colors.white),
              const SizedBox(height: 24),
              const Text('Raitha Sethu', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              const Text('Grow with trust, trade with confidence.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 32),
              PrimaryButton(
                text: 'Get Started',
                onPressed: () => context.go('/onboarding'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
