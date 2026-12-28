import '../model/user_profile.dart';

/// Authentication contract. Implemented by FirebaseAuthService in
/// Firebase mode and LocalAuthService in local demo mode.
abstract class AuthService {
  bool get isFirebase;

  /// Emits the signed-in profile, or null when signed out.
  Stream<UserProfile?> authStateChanges();

  Future<UserProfile?> currentUser();
  Future<UserProfile> signIn({required String email, required String password});
  Future<UserProfile> signUp({
    required String name,
    required String email,
    required String password,
  });

  /// Google Sign-In (web popup in Firebase mode).
  Future<UserProfile> signInWithGoogle();

  Future<void> sendPasswordReset(String email);
  Future<void> saveProfile(UserProfile profile);
  Future<void> signOut();
}
