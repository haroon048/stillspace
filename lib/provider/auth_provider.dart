import 'package:flutter/foundation.dart';

import '../model/user_profile.dart';
import '../services/auth_service.dart';

/// Holds the signed-in (demo) user for the whole app.
class AuthProvider extends ChangeNotifier {
  final AuthService _service;

  AuthProvider(this._service);

  UserProfile? _user;
  bool _loading = true;

  UserProfile? get user => _user;
  bool get isSignedIn => _user != null;
  bool get loading => _loading;

  Future<void> load() async {
    _user = await _service.currentUser();
    _loading = false;
    notifyListeners();
  }

  Future<void> signIn(String email, String password) async {
    _user = await _service.signIn(email: email, password: password);
    notifyListeners();
  }

  Future<void> signUp(String name, String email, String password) async {
    _user = await _service.signUp(name: name, email: email, password: password);
    notifyListeners();
  }

  Future<void> sendPasswordReset(String email) {
    return _service.sendPasswordReset(email);
  }

  Future<void> updateProfile(UserProfile profile) async {
    _user = profile;
    await _service.saveProfile(profile);
    notifyListeners();
  }

  Future<void> signOut() async {
    await _service.signOut();
    _user = null;
    notifyListeners();
  }
}
