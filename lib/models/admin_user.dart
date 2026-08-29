/// Admin/Technician user model
class AdminUser {
  final String id;
  final String email;
  final String password; // In real app, never store plain passwords
  final String fullName;
  final String role;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? lastLogin;

  AdminUser({
    required this.id,
    required this.email,
    required this.password,
    required this.fullName,
    required this.role,
    this.isActive = true,
    required this.createdAt,
    this.lastLogin,
  });

  /// Create a copy of this AdminUser with some fields replaced
  AdminUser copyWith({
    String? id,
    String? email,
    String? password,
    String? fullName,
    String? role,
    bool? isActive,
    DateTime? createdAt,
    DateTime? lastLogin,
  }) {
    return AdminUser(
      id: id ?? this.id,
      email: email ?? this.email,
      password: password ?? this.password,
      fullName: fullName ?? this.fullName,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
    );
  }

  @override
  String toString() => 'AdminUser(id: $id, email: $email, fullName: $fullName)';
}
