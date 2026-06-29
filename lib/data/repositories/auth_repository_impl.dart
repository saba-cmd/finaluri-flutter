import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth? firebaseAuth;
  final bool useFirebase;
  final StreamController<String?> _demoAuthController = StreamController<String?>.broadcast();
  String? _demoUserId;

  AuthRepositoryImpl({this.firebaseAuth, required this.useFirebase});

  @override
  Stream<String?> get authStateChanges {
    if (useFirebase && firebaseAuth != null) {
      return firebaseAuth!.authStateChanges().map((user) => user?.uid);
    }
    Future.microtask(() => _demoAuthController.add(_demoUserId));
    return _demoAuthController.stream;
  }

  @override
  String? get currentUserId {
    if (useFirebase && firebaseAuth != null) {
      return firebaseAuth!.currentUser?.uid;
    }
    return _demoUserId;
  }

  @override
  Future<String> signIn(String email, String password) async {
    if (useFirebase && firebaseAuth != null) {
      try {
        final credential = await firebaseAuth!.signInWithEmailAndPassword(
          email: email.trim(),
          password: password,
        );
        return credential.user!.uid;
      } on FirebaseAuthException catch (e) {
        throw Exception(_mapFirebaseError(e));
      }
    }

    _demoUserId = _demoIdFromEmail(email);
    _demoAuthController.add(_demoUserId);
    return _demoUserId!;
  }

  @override
  Future<String> signUp(String email, String password) async {
    if (useFirebase && firebaseAuth != null) {
      try {
        final credential = await firebaseAuth!.createUserWithEmailAndPassword(
          email: email.trim(),
          password: password,
        );
        return credential.user!.uid;
      } on FirebaseAuthException catch (e) {
        throw Exception(_mapFirebaseError(e));
      }
    }

    _demoUserId = _demoIdFromEmail(email);
    _demoAuthController.add(_demoUserId);
    return _demoUserId!;
  }

  @override
  Future<void> signOut() async {
    if (useFirebase && firebaseAuth != null) {
      await firebaseAuth!.signOut();
      return;
    }
    _demoUserId = null;
    _demoAuthController.add(null);
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    if (useFirebase && firebaseAuth != null) {
      await firebaseAuth!.sendPasswordResetEmail(email: email.trim());
    }
  }

  String _demoIdFromEmail(String email) {
    return 'demo_${email.trim().toLowerCase().hashCode.abs()}';
  }

  String _mapFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Invalid email or password.';
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'weak-password':
        return 'Password must be at least 6 characters.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'network-request-failed':
        return 'No internet connection.';
      default:
        return e.message ?? 'Authentication failed.';
    }
  }
}
