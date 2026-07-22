import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/datasources/api_service.dart';
import '../data/repositories/auth_repository.dart';
import '../models/user.dart';

/// Provider for the authentication repository.
final apiServiceProvider = Provider<ApiService>((ref) => ApiService(baseUrl: 'https://api.raithasethu.dev'));
final authRepositoryProvider = Provider<AuthRepository>((ref) => AuthRepository(apiService: ref.watch(apiServiceProvider)));
final authStateProvider = StateProvider<User?>((ref) => null);

/// Login helper provider used by auth screens.
final loginProvider = FutureProvider.family<User, Map<String, String>>((ref, credentials) async {
  final repository = ref.watch(authRepositoryProvider);
  return repository.login(credentials['email']!, credentials['password']!);
});
