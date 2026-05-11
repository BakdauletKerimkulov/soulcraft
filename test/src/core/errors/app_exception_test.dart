import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/core/errors/app_exception.dart';
import 'package:soulcraft/src/features/auth/domain/auth_exceptions.dart';

void main() {
  group('AppException hierarchy', () {
    test('NetworkException has correct code', () {
      const e = NetworkException('No internet');
      expect(e.code, 'network/unavailable');
      expect(e.message, 'No internet');
    });

    test('ServerException has correct code', () {
      const e = ServerException('Internal error');
      expect(e.code, 'server/error');
    });

    test('UnauthenticatedException', () {
      const e = UnauthenticatedException();
      expect(e.code, 'auth/unauthenticated');
      expect(e.message, 'Authentication required');
    });

    test('PermissionDeniedException', () {
      const e = PermissionDeniedException('Not allowed');
      expect(e.code, 'auth/permission_denied');
    });

    test('QuotaExceededException', () {
      const e = QuotaExceededException();
      expect(e.code, 'server/quota_exceeded');
    });

    test('NotFoundException', () {
      const e = NotFoundException('User not found');
      expect(e.code, 'server/not_found');
    });

    test('ValidationException', () {
      const e = ValidationException('Invalid input');
      expect(e.code, 'validation/failed');
    });

    test('UnknownException', () {
      const e = UnknownException('Something went wrong');
      expect(e.code, 'unknown/error');
    });

    test('toString format', () {
      const e = NetworkException('Offline');
      expect(e.toString(), contains('NetworkException'));
      expect(e.toString(), contains('network/unavailable'));
      expect(e.toString(), contains('Offline'));
    });

    test('cause and stackTrace are stored', () {
      final cause = Exception('root cause');
      final st = StackTrace.current;
      final e = NetworkException('Offline', cause: cause, stackTrace: st);
      expect(e.cause, cause);
      expect(e.stackTrace, st);
    });
  });

  group('Auth exceptions', () {
    test('WrongCredentialsException', () {
      const e = WrongCredentialsException();
      expect(e.code, 'auth/wrong_credentials');
      expect(e, isA<ValidationException>());
    });

    test('EmailAlreadyRegisteredException', () {
      const e = EmailAlreadyRegisteredException();
      expect(e.code, 'auth/email_taken');
      expect(e, isA<ValidationException>());
    });

    test('WeakPasswordException', () {
      const e = WeakPasswordException();
      expect(e.code, 'auth/weak_password');
      expect(e, isA<ValidationException>());
    });

    test('AccountDisabledException', () {
      const e = AccountDisabledException();
      expect(e.code, 'auth/disabled');
      expect(e, isA<PermissionDeniedException>());
    });

    test('AuthCancelledException', () {
      const e = AuthCancelledException();
      expect(e.code, 'auth/cancelled');
      expect(e, isA<AppException>());
    });
  });
}
