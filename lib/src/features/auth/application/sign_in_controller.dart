import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/logging/app_logger.dart';
import '../domain/app_user.dart';
import '../domain/auth_exceptions.dart';
import 'auth_providers.dart';

part 'sign_in_controller.g.dart';

@riverpod
class SignInController extends _$SignInController {
  @override
  FutureOr<void> build() => null;

  Future<bool> signIn({required String email, required String password}) {
    return _run(() => ref.read(authRepositoryProvider).signInWithEmailAndPassword(
          email: email.trim(),
          password: password,
        ));
  }

  Future<bool> signUp({required String email, required String password}) {
    return _run(() => ref.read(authRepositoryProvider).signUp(
          email: email.trim(),
          password: password,
        ));
  }

  Future<bool> signInWithGoogle() {
    return _run(() => ref.read(authRepositoryProvider).signInWithGoogle());
  }

  Future<bool> _run(Future<AppUser> Function() op) async {
    final log = AppLogger('SignInController');
    state = const AsyncLoading();
    try {
      await op();
      if (_mounted) state = const AsyncData(null);
      return true;
    } on AuthCancelledException {
      if (_mounted) state = const AsyncData(null);
      return false;
    } on AppException catch (e, st) {
      log.warning('Auth operation failed', error: e, stackTrace: st);
      if (_mounted) state = AsyncError(e, st);
      return false;
    }
  }

  bool get _mounted {
    try {
      // Accessing state on a disposed notifier throws.
      state;
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Localized user-facing message for an auth error.
  static String humaniseError(Object error) {
    if (error is AppException) {
      return switch (error) {
        WrongCredentialsException() => 'Неверный email или пароль',
        EmailAlreadyRegisteredException() => 'Этот email уже используется',
        WeakPasswordException() => 'Пароль слишком слабый (мин. 6 символов)',
        AccountDisabledException() => 'Аккаунт заблокирован',
        NetworkException() => 'Нет подключения к интернету',
        QuotaExceededException() => 'Слишком много попыток, подожди минуту',
        _ => 'Произошла ошибка: ${error.message}',
      };
    }
    final msg = error.toString();
    if (msg.contains('invalid-credential')) return 'Неверный email или пароль';
    return 'Ошибка авторизации';
  }
}
