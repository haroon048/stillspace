import 'package:flutter_test/flutter_test.dart';
import 'package:stillspace/services/auth_errors.dart';
import 'package:stillspace/services/validators.dart';

void main() {
  group('Validators', () {
    test('email validation', () {
      expect(Validators.isValidEmail('a@b.com'), isTrue);
      expect(Validators.isValidEmail('not-an-email'), isFalse);
      expect(Validators.emailError(''), isNotNull);
      expect(Validators.emailError('a@b.com'), isNull);
    });

    test('password and name validation', () {
      expect(Validators.passwordError('12345'), isNotNull);
      expect(Validators.passwordError('123456'), isNull);
      expect(Validators.nameError('  '), isNotNull);
      expect(Validators.nameError('Haroon'), isNull);
    });

    test('image file validation', () {
      expect(Validators.imageFileError('photo.jpg', 1024), isNull);
      expect(Validators.imageFileError('photo.PNG', 1024), isNull);
      expect(Validators.imageFileError('photo.gif', 1024), isNotNull);
      expect(
        Validators.imageFileError('photo.jpg', 6 * 1024 * 1024),
        isNotNull,
      );
      expect(Validators.imageFileError('photo.jpg', 0), isNotNull);
    });

    test('audio file validation', () {
      expect(Validators.audioFileError('rain.wav', 1024), isNull);
      expect(Validators.audioFileError('rain.mp3', 1024), isNull);
      expect(Validators.audioFileError('rain.txt', 1024), isNotNull);
      expect(
        Validators.audioFileError('rain.wav', 26 * 1024 * 1024),
        isNotNull,
      );
    });

    test('content types', () {
      expect(Validators.contentTypeFor('a.jpg'), 'image/jpeg');
      expect(Validators.contentTypeFor('a.webp'), 'image/webp');
      expect(Validators.contentTypeFor('a.mp3'), 'audio/mpeg');
      expect(Validators.contentTypeFor('a.m4a'), 'audio/mp4');
    });
  });

  group('AuthErrors', () {
    test('maps known codes to friendly messages without raw codes', () {
      for (final code in [
        'invalid-email',
        'wrong-password',
        'email-already-in-use',
        'weak-password',
        'too-many-requests',
        'network-request-failed',
        'popup-closed-by-user',
        'some-unknown-code',
      ]) {
        final message = AuthErrors.messageForCode(code);
        expect(message, isNotEmpty);
        expect(message.contains(code), isFalse);
      }
    });

    test('credential errors do not reveal which part was wrong', () {
      expect(
        AuthErrors.messageForCode('user-not-found'),
        AuthErrors.messageForCode('wrong-password'),
      );
    });
  });
}
