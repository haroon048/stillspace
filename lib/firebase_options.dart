// Firebase configuration for StillSpace.
//
// ============================================================
//  Real config for Firebase project "stillspace-c5b22"
//  (created 29 Dec 2026 on the owner's Google account).
//  The web apiKey is an identifier, not a secret.
//  Security is enforced by firestore.rules / storage.rules.
// ============================================================
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static const String _placeholder = 'REPLACE_WITH_REAL_VALUE';

  /// reCAPTCHA v3 site key for Firebase App Check (web).
  /// Leave as placeholder to skip App Check activation.
  /// Console -> App Check -> register web app with reCAPTCHA v3.
  static const String appCheckRecaptchaSiteKey = _placeholder;

  static bool get isConfigured =>
      web.apiKey != _placeholder &&
      web.projectId != _placeholder &&
      web.appId != _placeholder;

  static bool get isAppCheckConfigured =>
      appCheckRecaptchaSiteKey != _placeholder &&
      appCheckRecaptchaSiteKey.isNotEmpty;

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return ios;
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBOpm2I_paLfeyZMBQv7Wsn6EWbdGKrtIE',
    appId: '1:524676736164:web:ed2b5f2eb99f645294b231',
    messagingSenderId: '524676736164',
    projectId: 'stillspace-c5b22',
    authDomain: 'stillspace-c5b22.firebaseapp.com',
    storageBucket: 'stillspace-c5b22.firebasestorage.app',
    measurementId: 'G-E1YWMMVRBQ',
  );

  // Only needed if Android is added later (flutterfire configure
  // regenerates this whole file properly).
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: _placeholder,
    appId: _placeholder,
    messagingSenderId: _placeholder,
    projectId: _placeholder,
    storageBucket: _placeholder,
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: _placeholder,
    appId: _placeholder,
    messagingSenderId: _placeholder,
    projectId: _placeholder,
    storageBucket: _placeholder,
    iosBundleId: 'com.stillspace.app',
  );
}
