import 'package:shared_preferences/shared_preferences.dart';
import '../datasources/api_service.dart';
import '../../models/user.dart';

/// Authentication repository implementing clean architecture data access.
class AuthRepository {
  final ApiService apiService;

  AuthRepository({required this.apiService});

  Future<User> login(String email, String password) async {
    final response = await apiService.login(email, password);
    final userData = response['user'] as Map<String, dynamic>;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('access_token', response['accessToken'] as String);
    await prefs.setString('user_role', response['role'] as String);
    return User.fromJson(userData);
  }

  Future<User?> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    if (token == null || token.isEmpty) {
      return null;
    }
    final response = await apiService.getProfile(token);
    final userData = response['user'] as Map<String, dynamic>;
    return User.fromJson(userData);
  }
}
