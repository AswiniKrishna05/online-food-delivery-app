import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  static Future<void> initializeFirebase() async {
    try {
      // For development, we'll use a simple initialization
      // In production, you should use DefaultFirebaseOptions.currentPlatform
      await Firebase.initializeApp();
      debugPrint('Firebase initialized successfully');
    } catch (e) {
      debugPrint('Error initializing Firebase: $e');
      // For development purposes, we'll continue without Firebase
      debugPrint('Continuing without Firebase for development...');
    }
  }
}
