import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/auth_usecases.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final SignIn signIn;
  final SignUp signUp;
  final SignOut signOut;
  final GetAuthStateChanges getAuthStateChanges;

  StreamSubscription<String?>? _authSubscription;

  AuthCubit({
    required this.signIn,
    required this.signUp,
    required this.signOut,
    required this.getAuthStateChanges,
  }) : super(const AuthInitial()) {
    _listenToAuthChanges();
  }

  void _listenToAuthChanges() {
    _authSubscription = getAuthStateChanges().listen((userId) {
      if (isClosed) return;
      if (userId != null) {
        emit(AuthAuthenticated(userId: userId));
      } else {
        emit(const AuthUnauthenticated());
      }
    });
  }

  Future<void> signInWithEmail(String email, String password) async {
    emit(const AuthLoading());
    try {
      final userId = await signIn(email, password);
      emit(AuthAuthenticated(userId: userId));
    } catch (e) {
      emit(AuthError(message: e.toString().replaceFirst('Exception: ', '')));
    }
  }

  Future<void> signUpWithEmail(String email, String password) async {
    emit(const AuthLoading());
    try {
      final userId = await signUp(email, password);
      emit(AuthAuthenticated(userId: userId));
    } catch (e) {
      emit(AuthError(message: e.toString().replaceFirst('Exception: ', '')));
    }
  }

  Future<void> signOutUser() async {
    await signOut();
    emit(const AuthUnauthenticated());
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}
