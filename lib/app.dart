import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_routes.dart';

/// Root application widget. Supports mobile and admin dashboard with a shared theme.
class RaithaSethuApp extends ConsumerWidget {
  final bool isAdmin;

  const RaithaSethuApp({super.key, this.isAdmin = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider(isAdmin));

    return MaterialApp.router(
      title: 'Raitha Sethu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: router,
      localizationsDelegates: const [
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: const [Locale('en', 'US')],
    );
  }
}
