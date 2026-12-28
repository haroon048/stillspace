import '../model/user_profile.dart';

/// Authentication contract.
///
/// FIREBASE PHASE: create `FirebaseAuthService implements AuthService`
/// using FirebaseAuth.instance, then swap it in main.dart. No screen
/// changes will be needed because screens only talk to the provider.
abstract class AuthService {
  Future<UserProfile?> currentUser();
  Future<UserProfile> signIn({required String email, required String password});
  Future<UserProfile> signUp({
    required String name,
    required String email,
    required String password,
  });
  Future<void> sendPasswordReset(String email);
  Future<void> saveProfile(UserProfile profile);
  Future<void> signOut();
}
