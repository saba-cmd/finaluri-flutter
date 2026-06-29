import '../repositories/auth_repository.dart';

class SignIn {
  final AuthRepository repository;
  SignIn(this.repository);
  Future<String> call(String email, String password) => repository.signIn(email, password);
}

class SignUp {
  final AuthRepository repository;
  SignUp(this.repository);
  Future<String> call(String email, String password) => repository.signUp(email, password);
}

class SignOut {
  final AuthRepository repository;
  SignOut(this.repository);
  Future<void> call() => repository.signOut();
}

class GetAuthStateChanges {
  final AuthRepository repository;
  GetAuthStateChanges(this.repository);
  Stream<String?> call() => repository.authStateChanges;
}
