import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/datasources/api_service.dart';
import '../data/repositories/auth_repository.dart';
import '../models/user.dart';

/// Provider for the authentication repository.
final apiServiceProvider = Provider<ApiService>((ref) => ApiService(baseUrl: 'http://127.0.0.1:5000'));
final authRepositoryProvider = Provider<AuthRepository>((ref) => AuthRepository(apiService: ref.watch(apiServiceProvider)));
final authStateProvider = StateProvider<User?>((ref) => null);

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) => throw UnimplementedError());

final sessionProvider = FutureProvider<User?>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('access_token');
  if (token == null || token.isEmpty) {
    return null;
  }
  final repository = ref.watch(authRepositoryProvider);
  return repository.loadSession();
});

/// Login helper provider used by auth screens.
final loginProvider = FutureProvider.family<User, Map<String, String>>((ref, credentials) async {
  final repository = ref.watch(authRepositoryProvider);
  return repository.login(credentials['email']!, credentials['password']!);
});
