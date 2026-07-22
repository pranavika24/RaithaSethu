import '../datasources/api_service.dart';
import '../../models/user.dart';

/// Authentication repository implementing clean architecture data access.
class AuthRepository {
  final ApiService apiService;

  AuthRepository({required this.apiService});

  Future<User> login(String email, String password) async {
    final response = await apiService.login(email, password);
    final userData = response['user'] as Map<String, dynamic>;
    return User.fromJson(userData);
  }
}
