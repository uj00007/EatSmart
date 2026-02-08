/// Simple authentication service to handle login/logout
class AuthService {
  static final AuthService _instance = AuthService._internal();

  bool _isAuthenticated = false;
  String? _currentUser;

  factory AuthService() {
    return _instance;
  }

  AuthService._internal();

  bool get isAuthenticated => _isAuthenticated;
  String? get currentUser => _currentUser;

  /// Simulate login with email and password
  /// Returns true if successful, false otherwise
  Future<bool> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 1500));

    // Basic validation
    if (email.isEmpty || password.isEmpty) {
      return false;
    }

    // Simple mock validation
    if (email.contains('@') && password.length >= 6) {
      _isAuthenticated = true;
      _currentUser = email;
      return true;
    }

    return false;
  }

  /// Logout the current user
  Future<void> logout() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    _isAuthenticated = false;
    _currentUser = null;
  }

  /// Reset authentication state (for testing)
  void reset() {
    _isAuthenticated = false;
    _currentUser = null;
  }
}
