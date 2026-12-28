import 'dart:typed_data';

/// File upload contract (Firebase Storage).
///
/// NOTE: Firebase Storage requires the Blaze plan. When Storage is
/// unavailable, implementations throw AppException with a clear,
/// friendly message — the app must degrade gracefully.
abstract class StorageService {
  bool get isAvailable;

  /// Uploads a profile picture to users/{uid}/profile/... and
  /// returns the download URL.
  Future<String> uploadProfilePhoto({
    required String uid,
    required String fileName,
    required Uint8List bytes,
  });

  Future<void> deleteProfilePhoto(String downloadUrl);

  /// Admin media uploads (used by a future admin panel).
  Future<String> uploadStoryCover({
    required String fileName,
    required Uint8List bytes,
  });

  Future<String> uploadSoundAudio({
    required String fileName,
    required Uint8List bytes,
  });

  Future<String> uploadEscapeImage({
    required String fileName,
    required Uint8List bytes,
  });
}
