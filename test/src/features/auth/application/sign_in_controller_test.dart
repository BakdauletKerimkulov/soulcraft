import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/core/errors/app_exception.dart';
import 'package:soulcraft/src/features/auth/application/sign_in_controller.dart';
import 'package:soulcraft/src/features/auth/domain/auth_exceptions.dart';

void main() {
  group('SignInController.humaniseError', () {
    test('WrongCredentialsException', () {
      expect(
        SignInController.humaniseError(const WrongCredentialsException()),
        'Неверный email или пароль',
      );
    });

    test('EmailAlreadyRegisteredException', () {
      expect(
        SignInController.humaniseError(const EmailAlreadyRegisteredException()),
        'Этот email уже используется',
      );
    });

    test('WeakPasswordException', () {
      expect(
        SignInController.humaniseError(const WeakPasswordException()),
        'Пароль слишком слабый (мин. 6 символов)',
      );
    });

    test('AccountDisabledException', () {
      expect(
        SignInController.humaniseError(const AccountDisabledException()),
        'Аккаунт заблокирован',
      );
    });

    test('NetworkException', () {
      expect(
        SignInController.humaniseError(const NetworkException('offline')),
        'Нет подключения к интернету',
      );
    });

    test('QuotaExceededException', () {
      expect(
        SignInController.humaniseError(const QuotaExceededException()),
        'Слишком много попыток, подожди минуту',
      );
    });

    test('other AppException shows message', () {
      expect(
        SignInController.humaniseError(const ServerException('server down')),
        contains('server down'),
      );
    });

    test('non-AppException with invalid-credential', () {
      expect(
        SignInController.humaniseError(Exception('invalid-credential')),
        'Неверный email или пароль',
      );
    });

    test('generic non-AppException', () {
      expect(
        SignInController.humaniseError(Exception('something')),
        'Ошибка авторизации',
      );
    });
  });
}
