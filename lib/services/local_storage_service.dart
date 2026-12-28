import 'dart:typed_data';

import 'auth_errors.dart';
import 'storage_service.dart';

/// Local demo mode has no file storage. Every call explains that
/// clearly instead of pretending an upload happened.
class LocalStorageService implements StorageService {
  static const String _message =
      'Photo upload needs Firebase Storage, which is not connected '
      'yet (local demo mode). Your profile still works on this device.';

  @override
  bool get isAvailable => false;

  @override
  Future<String> uploadProfilePhoto({
    required String uid,
    required String fileName,
    required Uint8List bytes,
  }) async => throw const AppException(_message);

  @override
  Future<void> deleteProfilePhoto(String downloadUrl) async {}

  @override
  Future<String> uploadStoryCover({
    required String fileName,
    required Uint8List bytes,
  }) async => throw const AppException(_message);

  @override
  Future<String> uploadSoundAudio({
    required String fileName,
    required Uint8List bytes,
  }) async => throw const AppException(_message);

  @override
  Future<String> uploadEscapeImage({
    required String fileName,
    required Uint8List bytes,
  }) async => throw const AppException(_message);
}
