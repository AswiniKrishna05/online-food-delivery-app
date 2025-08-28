import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/mock_auth_service.dart';
import '../services/order_service.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  AuthProvider() {
    _initializeAuth();
  }

  void _initializeAuth() {
    _user = MockAuthService.currentUser;
    print('AuthProvider: Initialized with user: ${_user?.id}');
    MockAuthService.authStateChanges.listen((user) {
      print('AuthProvider: Auth state changed to user: ${user?.id}');
      _user = user;
      notifyListeners();
    });
  }

  Future<bool> signUp({
    required String email,
    required String password,
    required String name,
    String? phone,
    String? address,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final user = await MockAuthService.signUpWithEmailAndPassword(
        email: email,
        password: password,
        name: name,
        phone: phone,
        address: address,
      );

      if (user != null) {
        _user = user;
        print('AuthProvider: Sign up successful for user: ${user.id}');
        _setLoading(false);
        return true;
      } else {
        _setError('Failed to create account');
        return false;
      }
    } catch (e) {
      _setError('Error creating account: $e');
      return false;
    }
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final user = await MockAuthService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (user != null) {
        _user = user;
        print('AuthProvider: Sign in successful for user: ${user.id}');
        _setLoading(false);
        return true;
      } else {
        _setError('Invalid email or password');
        return false;
      }
    } catch (e) {
      _setError('Error signing in: $e');
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    _setLoading(true);
    _clearError();

    try {
      final user = await MockAuthService.signInWithGoogle();

      if (user != null) {
        _user = user;
        print('AuthProvider: Google sign in successful for user: ${user.id}');
        _setLoading(false);
        return true;
      } else {
        _setError('Failed to sign in with Google');
        return false;
      }
    } catch (e) {
      _setError('Error signing in with Google: $e');
      return false;
    }
  }

  Future<void> signOut() async {
    _setLoading(true);
    _clearError();

    try {
      // Clear user orders before signing out
      if (_user != null) {
        print('AuthProvider: Clearing orders for user: ${_user!.id}');
        OrderService.clearUserOrders(_user!.id);
      }
      
      await MockAuthService.signOut();
      _user = null;
      print('AuthProvider: Sign out successful');
      _setLoading(false);
    } catch (e) {
      _setError('Error signing out: $e');
    }
  }

  Future<void> updateProfile({
    String? name,
    String? phone,
    String? address,
    String? profileImage,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      await MockAuthService.updateUserProfile(
        name: name,
        phone: phone,
        address: address,
        profileImage: profileImage,
      );
      _setLoading(false);
    } catch (e) {
      _setError('Error updating profile: $e');
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    _isLoading = false;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    MockAuthService.dispose();
    super.dispose();
  }
}
