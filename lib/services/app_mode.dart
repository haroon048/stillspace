/// Which backend the app is running against.
///
/// [firebase]  -> real Firebase Auth/Firestore/Storage.
/// [localDemo] -> on-device demo storage only. The UI must say so
/// honestly and never claim cloud sync in this mode.
enum AppMode { firebase, localDemo }

/// Set once in main() during startup; read by copy that mentions
/// where data is saved.
class AppConfig {
  AppConfig._();

  static AppMode mode = AppMode.localDemo;

  /// Why Firebase is not active (placeholder config, init failure…).
  /// Shown only in docs/debug copy, never as a raw error to users.
  static String? firebaseUnavailableReason;

  static bool get isFirebase => mode == AppMode.firebase;
  static bool get isLocalDemo => mode == AppMode.localDemo;

  /// Short honest label for banners/footnotes.
  static String get modeLabel =>
      isFirebase ? 'Connected to Firebase' : 'Local demo mode';

  /// Where user data lives, in plain words for the UI.
  static String get dataLocationCopy => isFirebase
      ? 'Saved securely to your StillSpace account.'
      : 'Saved on this device only (local demo mode).';
}
