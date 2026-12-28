import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

import '../model/user_profile.dart';
import 'auth_errors.dart';
import 'auth_service.dart';

/// Local demo implementation of [AuthService].
///
/// This is NOT real authentication: it simply remembers a profile on
/// this device (shared_preferences / browser local storage) so the UI
/// flow can be tested. Real accounts arrive with Firebase Auth.
class LocalAuthService implements AuthService {
  static const String _nameKey = 'stillspace.profile.name';
  static const String _emailKey = 'stillspace.profile.email';
  static const String _intentionKey = 'stillspace.profile.intention';
  static const String _reminderKey = 'stillspace.profile.reminder';

  final StreamController<UserProfile?> _controller =
      StreamController<UserProfile?>.broadcast();

  @override
  bool get isFirebase => false;

  @override
  Stream<UserProfile?> authStateChanges() async* {
    yield await currentUser();
    yield* _controller.stream;
  }

  @override
  Future<UserProfile?> currentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString(_emailKey);
    if (email == null || email.isEmpty) return null;
    return UserProfile(
      name: prefs.getString(_nameKey) ?? 'StillSpace Friend',
      email: email,
      intention: prefs.getString(_intentionKey) ?? 'Feel calmer every day',
      reminderTime: prefs.getString(_reminderKey) ?? '08:00',
    );
  }

  @override
  Future<UserProfile> signIn({
    required String email,
    required String password,
  }) async {
    final existing = await currentUser();
    final profile = UserProfile(
      name: existing?.name ?? _nameFromEmail(email),
      email: email.trim(),
      intention: existing?.intention ?? 'Feel calmer every day',
      reminderTime: existing?.reminderTime ?? '08:00',
    );
    await saveProfile(profile);
    return profile;
  }

  @override
  Future<UserProfile> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final profile = UserProfile(name: name.trim(), email: email.trim());
    await saveProfile(profile);
    return profile;
  }

  @override
  Future<UserProfile> signInWithGoogle() async {
    throw const AppException(
      'Google Sign-In needs Firebase, which is not connected yet. '
      'You are in local demo mode — email login works on this device.',
    );
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    // Demo only: no email is sent in local mode. The UI says so.
    await Future<void>.delayed(const Duration(milliseconds: 600));
  }

  @override
  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, profile.name);
    await prefs.setString(_emailKey, profile.email);
    await prefs.setString(_intentionKey, profile.intention);
    await prefs.setString(_reminderKey, profile.reminderTime);
    _controller.add(profile);
  }

  @override
  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_nameKey);
    await prefs.remove(_emailKey);
    await prefs.remove(_intentionKey);
    await prefs.remove(_reminderKey);
    _controller.add(null);
  }

  String _nameFromEmail(String email) {
    final beforeAt = email.split('@').first.replaceAll(RegExp(r'[._-]'), ' ');
    if (beforeAt.isEmpty) return 'StillSpace Friend';
    return beforeAt
        .split(' ')
        .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }
}
