import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/auth_repository.dart';

part 'sign_in_controller.g.dart';

/// Orchestrates the sign-in / sign-up screen.
///
/// State is `AsyncValue<void>` — UI watches for loading / error.
/// On error, [_humaniseError] converts Firebase codes to user-facing text.
@riverpod
class SignInController extends _$SignInController {
  @override
  FutureOr<void> build() {}

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref
          .read(authRepositoryProvider)
          .signInWithEmailAndPassword(email.trim(), password),
    );
  }

  Future<void> signUp({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref
          .read(authRepositoryProvider)
          .createUserWithEmailAndPassword(email.trim(), password),
    );
  }

  Future<void> signInWithGoogle() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(authRepositoryProvider).signInWithGoogle(),
    );
  }

  /// Map a thrown exception / Firebase auth code to a Russian message.
  static String humaniseError(Object error) {
    final msg = error.toString();
    if (msg.contains('user-not-found')) return 'Пользователь не найден';
    if (msg.contains('wrong-password')) return 'Неверный пароль';
    if (msg.contains('email-already-in-use')) return 'Email уже используется';
    if (msg.contains('weak-password')) return 'Пароль слишком короткий';
    if (msg.contains('invalid-email')) return 'Некорректный email';
    if (msg.contains('invalid-credential')) return 'Неверный email или пароль';
    return 'Ошибка авторизации';
  }
}
