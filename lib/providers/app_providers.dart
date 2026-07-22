import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Global providers used across the application.
final appRouterProvider = Provider.family<GoRouter, bool>((ref, isAdmin) {
  throw UnimplementedError('Router must be provided by app_routes.dart');
});
