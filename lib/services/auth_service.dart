import 'package:capstone_proj/models/admin_user.dart';
import 'package:capstone_proj/data/sample_data.dart';

/// Authentication service for managing admin login
class AuthService {
  static final AuthService _instance = AuthService._internal();

  AdminUser? _currentUser;
  bool _isLoggedIn = false;

  factory AuthService() {
    return _instance;
  }

  AuthService._internal();

  /// Get current logged-in user
  AdminUser? get currentUser => _currentUser;

  /// Check if user is logged in
  bool get isLoggedIn => _isLoggedIn;

  /// Login with email and password
  /// Returns true if login is successful, false otherwise
  Future<bool> login(String email, String password) async {
    // Simulate API call delay
    await Future.delayed(const Duration(milliseconds: 800));

    // Find user from sample data
    final user = SampleData.adminUsers.firstWhere(
      (user) => user.email == email && user.password == password,
      orElse: () => AdminUser(
        id: '',
        email: '',
        password: '',
        fullName: '',
        role: '',
        createdAt: DateTime.now(),
      ),
    );

    if (user.id.isEmpty) {
      return false; // Invalid credentials
    }

    // Update last login
    _currentUser = user.copyWith(lastLogin: DateTime.now());
    _isLoggedIn = true;
    return true;
  }

  /// Logout current user
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
    _isLoggedIn = false;
  }

  /// Get user full name for greeting
  String getGreeting() {
    if (!_isLoggedIn || _currentUser == null) {
      return 'Welcome';
    }

    final hour = DateTime.now().hour;
    String timeGreeting;

    if (hour < 12) {
      timeGreeting = 'Good Morning';
    } else if (hour < 18) {
      timeGreeting = 'Good Afternoon';
    } else {
      timeGreeting = 'Good Evening';
    }

    return '$timeGreeting, ${_currentUser!.fullName}!';
  }
}
