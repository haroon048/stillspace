import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../model/user_profile.dart';
import 'auth_errors.dart';
import 'auth_service.dart';

/// Real authentication with Firebase Auth + a Firestore profile
/// document at users/{uid}.
class FirebaseAuthService implements AuthService {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  FirebaseAuthService({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : _auth = auth ?? FirebaseAuth.instance,
      _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  bool get isFirebase => true;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  @override
  Stream<UserProfile?> authStateChanges() {
    return _auth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      return _profileFor(user);
    });
  }

  @override
  Future<UserProfile?> currentUser() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    return _profileFor(user);
  }

  /// Reads users/{uid}; creates it on first sign-in (signup, Google,
  /// or an account that predates the profile document).
  Future<UserProfile> _profileFor(User user, {String? preferredName}) async {
    final docRef = _users.doc(user.uid);
    try {
      final snapshot = await docRef.get();
      if (snapshot.exists && snapshot.data() != null) {
        return UserProfile.fromMap(user.uid, snapshot.data()!);
      }
      final profile = UserProfile(
        uid: user.uid,
        name: preferredName?.trim().isNotEmpty == true
            ? preferredName!.trim()
            : (user.displayName ?? _nameFromEmail(user.email ?? '')),
        email: user.email ?? '',
        photoUrl: user.photoURL ?? '',
      );
      await docRef.set({
        ...profile.toMap(),
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      return profile;
    } on FirebaseException catch (e) {
      // Profile document trouble must not lock the user out of auth;
      // fall back to the Auth identity and log for debugging.
      debugPrint('Profile load/create failed: ${e.code} ${e.message}');
      return UserProfile(
        uid: user.uid,
        name: user.displayName ?? _nameFromEmail(user.email ?? ''),
        email: user.email ?? '',
        photoUrl: user.photoURL ?? '',
      );
    }
  }

  @override
  Future<UserProfile> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return _profileFor(credential.user!);
    } on FirebaseAuthException catch (e) {
      throw AppException(AuthErrors.messageForCode(e.code));
    }
  }

  @override
  Future<UserProfile> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user!;
      await user.updateDisplayName(name.trim());
      return _profileFor(user, preferredName: name);
    } on FirebaseAuthException catch (e) {
      throw AppException(AuthErrors.messageForCode(e.code));
    }
  }

  @override
  Future<UserProfile> signInWithGoogle() async {
    try {
      final provider = GoogleAuthProvider()
        ..setCustomParameters({'prompt': 'select_account'});
      // Web popup flow; no extra package needed.
      final credential = await _auth.signInWithPopup(provider);
      return _profileFor(credential.user!);
    } on FirebaseAuthException catch (e) {
      throw AppException(AuthErrors.messageForCode(e.code));
    }
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      // Do not reveal whether the account exists.
      if (e.code == 'user-not-found') return;
      throw AppException(AuthErrors.messageForCode(e.code));
    }
  }

  @override
  Future<void> saveProfile(UserProfile profile) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw const AppException('Please log in to update your profile.');
    }
    try {
      if (profile.name.trim().isNotEmpty &&
          profile.name.trim() != user.displayName) {
        await user.updateDisplayName(profile.name.trim());
      }
      if (profile.photoUrl != (user.photoURL ?? '')) {
        await user.updatePhotoURL(
          profile.photoUrl.isEmpty ? null : profile.photoUrl,
        );
      }
      await _users.doc(user.uid).set({
        ...profile.copyWith(uid: user.uid).toMap(),
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } on FirebaseAuthException catch (e) {
      throw AppException(AuthErrors.messageForCode(e.code));
    } on FirebaseException catch (e) {
      debugPrint('Profile save failed: ${e.code} ${e.message}');
      throw const AppException(
        'Could not save your profile. Please check your connection '
        'and try again.',
      );
    }
  }

  @override
  Future<void> signOut() => _auth.signOut();

  String _nameFromEmail(String email) {
    final beforeAt = email.split('@').first.replaceAll(RegExp(r'[._-]'), ' ');
    if (beforeAt.isEmpty) return 'StillSpace Friend';
    return beforeAt
        .split(' ')
        .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }
}
