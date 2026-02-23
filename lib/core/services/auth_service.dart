import 'package:firebase_auth/firebase_auth.dart';
import '../api/api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // Sign in
  Future<UserCredential?> signInWithEmailAndPassword(String email, String password) async {
    try {
      return await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'An unknown error occurred during sign in.');
    }
  }

  // Register
  Future<UserCredential?> registerWithEmailAndPassword(String email, String password) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Sync with backend (/user/create or similar logic as required in future iterations)
      if (credential.user != null) {
        try {
           final token = await credential.user!.getIdToken();
           await apiClient.post('/user/create', data: {
             'email': credential.user!.email,
             'uid': credential.user!.uid,
           }, options: Options(headers: {'Authorization': 'Bearer $token'}));
        } catch (e) {
            // Optional fallback error handling for backend sync fail
            debugPrint("Backend sync failed: $e");
        }
      }

      return credential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'An unknown error occurred during registration.');
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  // Current User
  User? get currentUser => _firebaseAuth.currentUser;
}

final authService = AuthService();
