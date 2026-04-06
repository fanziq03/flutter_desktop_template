// Placeholder for auth-specific data models
// Example: UserModel, AuthToken, etc.

class UserModel {
  final String id;
  final String email;
  final String name;
  final String? avatarUrl;

  const UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.avatarUrl,
  });
}
