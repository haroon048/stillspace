import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

import 'auth_errors.dart';
import 'storage_service.dart';
import 'validators.dart';

/// Firebase Storage uploads.
///
/// Folder layout:
///   users/{uid}/profile/{timestamp}_{fileName}
///   stories/covers/{timestamp}_{fileName}      (admin write)
///   sounds/audio/{timestamp}_{fileName}        (admin write)
///   escape/images/{timestamp}_{fileName}       (admin write)
///
/// Storage requires the Blaze plan; if it is not enabled the upload
/// fails with a clear message and the rest of the app keeps working.
class FirebaseStorageService implements StorageService {
  final FirebaseStorage _storage;

  FirebaseStorageService({FirebaseStorage? storage})
    : _storage = storage ?? FirebaseStorage.instance;

  @override
  bool get isAvailable => true;

  String _stamped(String fileName) {
    final safe = fileName.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    return '${DateTime.now().millisecondsSinceEpoch}_$safe';
  }

  Future<String> _upload(String path, String fileName, Uint8List bytes) async {
    try {
      final ref = _storage.ref(path);
      await ref.putData(
        bytes,
        SettableMetadata(contentType: Validators.contentTypeFor(fileName)),
      );
      return ref.getDownloadURL();
    } on FirebaseException catch (e) {
      debugPrint('Storage upload failed: ${e.code} ${e.message}');
      if (e.code == 'unauthorized') {
        throw const AppException(
          'Upload was not allowed. Please log in again and retry.',
        );
      }
      if (e.code == 'object-not-found' || e.code == 'bucket-not-found') {
        throw const AppException(
          'File storage is not set up yet for this project. '
          'Everything else still works.',
        );
      }
      throw const AppException(
        'Upload failed. Please check your connection and try again.',
      );
    }
  }

  void _validateImage(String fileName, Uint8List bytes) {
    final error = Validators.imageFileError(fileName, bytes.length);
    if (error != null) throw AppException(error);
  }

  @override
  Future<String> uploadProfilePhoto({
    required String uid,
    required String fileName,
    required Uint8List bytes,
  }) {
    _validateImage(fileName, bytes);
    return _upload('users/$uid/profile/${_stamped(fileName)}', fileName, bytes);
  }

  @override
  Future<void> deleteProfilePhoto(String downloadUrl) async {
    if (!downloadUrl.startsWith('http')) return;
    try {
      await _storage.refFromURL(downloadUrl).delete();
    } on FirebaseException catch (e) {
      // Best effort: an orphaned old photo is not a user-facing error.
      debugPrint('Old profile photo delete skipped: ${e.code}');
    }
  }

  @override
  Future<String> uploadStoryCover({
    required String fileName,
    required Uint8List bytes,
  }) {
    _validateImage(fileName, bytes);
    return _upload('stories/covers/${_stamped(fileName)}', fileName, bytes);
  }

  @override
  Future<String> uploadSoundAudio({
    required String fileName,
    required Uint8List bytes,
  }) {
    final error = Validators.audioFileError(fileName, bytes.length);
    if (error != null) throw AppException(error);
    return _upload('sounds/audio/${_stamped(fileName)}', fileName, bytes);
  }

  @override
  Future<String> uploadEscapeImage({
    required String fileName,
    required Uint8List bytes,
  }) {
    _validateImage(fileName, bytes);
    return _upload('escape/images/${_stamped(fileName)}', fileName, bytes);
  }
}
