/// Small pure validators shared by UI forms and services.
/// Kept dependency-free so they are easy to unit test.
class Validators {
  Validators._();

  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static bool isValidEmail(String value) =>
      _emailPattern.hasMatch(value.trim());

  static String? emailError(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email.';
    }
    if (!isValidEmail(value)) return 'Please enter a valid email address.';
    return null;
  }

  static String? passwordError(String? value) {
    if (value == null || value.isEmpty) return 'Please enter a password.';
    if (value.length < 6) return 'Password must be at least 6 characters.';
    return null;
  }

  static String? nameError(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your name.';
    }
    if (value.trim().length > 80) return 'Name is too long.';
    return null;
  }

  // ---- File validation (Storage uploads) ----

  static const int maxImageBytes = 5 * 1024 * 1024; // 5 MB
  static const int maxAudioBytes = 25 * 1024 * 1024; // 25 MB

  static const Set<String> imageExtensions = {'jpg', 'jpeg', 'png', 'webp'};
  static const Set<String> audioExtensions = {'mp3', 'wav', 'm4a'};

  static String extensionOf(String fileName) {
    final dot = fileName.lastIndexOf('.');
    if (dot < 0 || dot == fileName.length - 1) return '';
    return fileName.substring(dot + 1).toLowerCase();
  }

  /// Returns a friendly error, or null when the image is acceptable.
  static String? imageFileError(String fileName, int sizeBytes) {
    if (!imageExtensions.contains(extensionOf(fileName))) {
      return 'Please choose a JPG, PNG or WebP image.';
    }
    if (sizeBytes > maxImageBytes) {
      return 'Image is too large. Please choose one under 5 MB.';
    }
    if (sizeBytes <= 0) return 'That file looks empty.';
    return null;
  }

  /// Returns a friendly error, or null when the audio is acceptable.
  static String? audioFileError(String fileName, int sizeBytes) {
    if (!audioExtensions.contains(extensionOf(fileName))) {
      return 'Please choose an MP3, WAV or M4A audio file.';
    }
    if (sizeBytes > maxAudioBytes) {
      return 'Audio is too large. Please choose one under 25 MB.';
    }
    if (sizeBytes <= 0) return 'That file looks empty.';
    return null;
  }

  static String contentTypeFor(String fileName) {
    switch (extensionOf(fileName)) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      case 'mp3':
        return 'audio/mpeg';
      case 'wav':
        return 'audio/wav';
      case 'm4a':
        return 'audio/mp4';
      default:
        return 'application/octet-stream';
    }
  }
}
