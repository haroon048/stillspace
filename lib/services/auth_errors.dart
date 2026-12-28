/// Maps Firebase Auth error codes to friendly messages.
/// Raw codes are never shown in the UI.
class AuthErrors {
  AuthErrors._();

  static String messageForCode(String code) {
    switch (code) {
      case 'invalid-email':
        return 'That email address does not look right. Please check it.';
      case 'user-disabled':
        return 'This account has been disabled. Please contact support.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email or password is incorrect. Please try again.';
      case 'email-already-in-use':
        return 'An account with this email already exists. Try logging in.';
      case 'weak-password':
        return 'Please choose a stronger password (at least 6 characters).';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled yet. '
            'Please try another way.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait a little and try again.';
      case 'network-request-failed':
        return 'No connection. Please check your internet and try again.';
      case 'popup-closed-by-user':
      case 'cancelled-popup-request':
        return 'Sign-in was cancelled. You can try again whenever ready.';
      case 'popup-blocked':
        return 'Your browser blocked the sign-in popup. '
            'Please allow popups for this site and try again.';
      case 'account-exists-with-different-credential':
        return 'An account already exists with this email using a '
            'different sign-in method.';
      case 'requires-recent-login':
        return 'For security, please log in again and retry.';
      default:
        return 'Something went wrong. Please try again in a moment.';
    }
  }
}

/// A friendly, user-safe error thrown by service classes.
class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;
}
