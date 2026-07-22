/// Core user entity used by authentication and profile modules.
class User {
  final String id;
  final String name;
  final String email;
  final String role;
  final String avatarUrl;

  User({required this.id, required this.name, required this.email, required this.role, required this.avatarUrl});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      avatarUrl: json['avatarUrl'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'avatarUrl': avatarUrl,
    };
  }
}
