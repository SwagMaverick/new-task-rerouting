import 'package:auto_route_nested_demo/models/user.dart';

/// Service for managing authentication state
class AuthService {
 static final AuthService _instance = AuthService._internal();

 factory AuthService() {
 return _instance;
 }

 AuthService._internal();

 User? _currentUser;
 bool _isAuthenticated = false;

 // Getters
 User? get currentUser => _currentUser;
 bool get isAuthenticated => _isAuthenticated;

 /// Simulate login - in a real app, this would call a backend API
 Future<bool> login(String email, String password) async {
 // Simulate network delay
 await Future.delayed(const Duration(seconds: 1));

 // Simple validation for demo
 if (email.isNotEmpty && password.isNotEmpty) {
 _currentUser = User(
 id: '1',
 email: email,
 name: email.split('@')[0],
 );
 _isAuthenticated = true;
 return true;
 }
 return false;
 }

 /// Simulate registration
 Future<bool> register(String email, String password, String name) async {
 // Simulate network delay
 await Future.delayed(const Duration(seconds: 1));

 if (email.isNotEmpty && password.isNotEmpty && name.isNotEmpty) {
 _currentUser = User(
 id: '1',
 email: email,
 name: name,
 );
 _isAuthenticated = true;
 return true;
 }
 return false;
 }

 /// Update user profile
 Future<bool> updateProfile(String name, String bio) async {
 if (_currentUser == null) return false;

 await Future.delayed(const Duration(seconds: 1));

 _currentUser = _currentUser!.copyWith(
 name: name,
 bio: bio,
 );
 return true;
 }

 /// Logout
 Future<void> logout() async {
 await Future.delayed(const Duration(milliseconds: 500));
 _currentUser = null;
 _isAuthenticated = false;
 }
}