import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../api/api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  AuthService() {
    // Initialize GoogleSignIn. Mandatory in version 7.2.0+
    _googleSignIn.initialize();
  }

  // Sign in with Email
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

  // Sign in with Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Trigger the authentication flow
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

      // Obtain the auth details (getter in 7.2.0+)
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // Create a new credential
      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // Once signed in, return the UserCredential
      final userCredential = await _firebaseAuth.signInWithCredential(credential);
      
      // Sync with backend
      if (userCredential.user != null) {
        await _syncUserWithBackend(userCredential.user!);
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'An unknown error occurred during Google sign in.');
    } catch (e) {
      throw Exception('Failed to sign in with Google: $e');
    }
  }

  // Register
  Future<UserCredential?> registerWithEmailAndPassword(String email, String password) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Sync with backend
      if (credential.user != null) {
        await _syncUserWithBackend(credential.user!);
      }

      return credential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'An unknown error occurred during registration.');
    }
  }

  // Helper method to sync user with backend
  Future<void> _syncUserWithBackend(User user) async {
    try {
      final token = await user.getIdToken();
      // The ApiClient interceptor will automatically add this token to the header,
      // but the requirement says to send it. However, since the interceptor is global, 
      // we don't need to pass it manually if it's already implemented there.
      // But we will follow the instruction to be safe if that interceptor isn't active for some reason.
      await apiClient.post('/user/create', data: {
        'email': user.email,
        'uid': user.uid,
        // Backend expectations for new users:
        'displayName': user.displayName,
      }, options: Options(headers: {'Authorization': 'Bearer $token'}));
    } catch (e) {
      debugPrint("Backend sync failed: $e");
      // Re-throw if critical, but for sync we might just log
    }
  }

  // Sign out
  Future<void> signOut() async {
    await Future.wait([
      _firebaseAuth.signOut(),
      _googleSignIn.signOut(),
    ]);
  }

  // Current User
  User? get currentUser => _firebaseAuth.currentUser;
}

final authService = AuthService();
