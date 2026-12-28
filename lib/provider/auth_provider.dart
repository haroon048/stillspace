import 'dart:async';

import 'package:flutter/foundation.dart';

import '../model/user_profile.dart';
import '../services/analytics_service.dart';
import '../services/auth_service.dart';

/// Holds the signed-in user for the whole app. Driven by the
/// service's authStateChanges stream (Firebase Auth in Firebase
/// mode, on-device profile in local demo mode).
class AuthProvider extends ChangeNotifier {
  final AuthService _service;
  final AnalyticsService? _analytics;
  StreamSubscription<UserProfile?>? _subscription;

  AuthProvider(this._service, {this._analytics});

  UserProfile? _user;
  bool _loading = true;
  bool _busy = false;

  UserProfile? get user => _user;
  bool get isSignedIn => _user != null;
  bool get loading => _loading;
  bool get busy => _busy;
  bool get isFirebase => _service.isFirebase;

  void load() {
    _subscription?.cancel();
    _subscription = _service.authStateChanges().listen(
      (user) {
        _user = user;
        _loading = false;
        notifyListeners();
      },
      onError: (Object error) {
        debugPrint('Auth state error: $error');
        _loading = false;
        notifyListeners();
      },
    );
  }

  Future<void> signIn(String email, String password) async {
    _busy = true;
    notifyListeners();
    try {
      _user = await _service.signIn(email: email, password: password);
      _loading = false;
      await _analytics?.logLogin('email');
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> signUp(String name, String email, String password) async {
    _busy = true;
    notifyListeners();
    try {
      _user = await _service.signUp(
        name: name,
        email: email,
        password: password,
      );
      _loading = false;
      await _analytics?.logSignUp('email');
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> signInWithGoogle() async {
    _busy = true;
    notifyListeners();
    try {
      _user = await _service.signInWithGoogle();
      _loading = false;
      await _analytics?.logLogin('google');
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> sendPasswordReset(String email) {
    return _service.sendPasswordReset(email);
  }

  Future<void> updateProfile(UserProfile profile) async {
    await _service.saveProfile(profile);
    _user = profile;
    notifyListeners();
  }

  Future<void> signOut() async {
    await _service.signOut();
    _user = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
