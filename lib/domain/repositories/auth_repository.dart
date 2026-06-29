abstract class AuthRepository {
  Stream<String?> get authStateChanges;
  String? get currentUserId;
  Future<String> signIn(String email, String password);
  Future<String> signUp(String email, String password);
  Future<void> signOut();
  Future<void> sendPasswordResetEmail(String email);
}
