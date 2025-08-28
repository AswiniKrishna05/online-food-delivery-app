import 'dart:async';
import '../models/user_model.dart';

class MockAuthService {
  static UserModel? _currentUser;
  static final StreamController<UserModel?> _authStateController = 
      StreamController<UserModel?>.broadcast();

  static Stream<UserModel?> get authStateChanges => _authStateController.stream;

  static UserModel? get currentUser => _currentUser;

  static Future<UserModel?> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
    String? phone,
    String? address,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Create a mock user
    _currentUser = UserModel(
      id: 'mock_user_${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      name: name,
      phone: phone,
      address: address,
      profileImage: null,
      createdAt: DateTime.now(),
    );
    
    _authStateController.add(_currentUser);
    return _currentUser;
  }

  static Future<UserModel?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Create a mock user for sign in
    _currentUser = UserModel(
      id: 'mock_user_${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      name: 'Mock User',
      phone: null,
      address: null,
      profileImage: null,
      createdAt: DateTime.now(),
    );
    
    _authStateController.add(_currentUser);
    return _currentUser;
  }

  static Future<UserModel?> signInWithGoogle() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Create a mock user for Google sign in
    _currentUser = UserModel(
      id: 'google_user_${DateTime.now().millisecondsSinceEpoch}',
      email: 'mock@gmail.com',
      name: 'Google User',
      phone: null,
      address: null,
      profileImage: null,
      createdAt: DateTime.now(),
    );
    
    _authStateController.add(_currentUser);
    return _currentUser;
  }

  static Future<void> signOut() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    _currentUser = null;
    _authStateController.add(null);
  }

  static Future<void> updateUserProfile({
    String? name,
    String? phone,
    String? address,
    String? profileImage,
  }) async {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        name: name ?? _currentUser!.name,
        phone: phone ?? _currentUser!.phone,
        address: address ?? _currentUser!.address,
        profileImage: profileImage ?? _currentUser!.profileImage,
      );
      _authStateController.add(_currentUser);
    }
  }

  static Future<UserModel?> getUserById(String userId) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Return the current user if it matches the ID
    if (_currentUser?.id == userId) {
      return _currentUser;
    }
    return null;
  }

  static void dispose() {
    _authStateController.close();
  }
}
