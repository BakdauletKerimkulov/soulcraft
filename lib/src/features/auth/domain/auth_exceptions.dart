import '../../../core/errors/app_exception.dart';

final class WrongCredentialsException extends ValidationException {
  const WrongCredentialsException({super.cause, super.stackTrace})
      : super('Wrong email or password');

  @override
  String get code => 'auth/wrong_credentials';
}

final class EmailAlreadyRegisteredException extends ValidationException {
  const EmailAlreadyRegisteredException({super.cause, super.stackTrace})
      : super('Email already registered');

  @override
  String get code => 'auth/email_taken';
}

final class WeakPasswordException extends ValidationException {
  const WeakPasswordException({super.cause, super.stackTrace})
      : super('Password too weak');

  @override
  String get code => 'auth/weak_password';
}

final class AccountDisabledException extends PermissionDeniedException {
  const AccountDisabledException({super.cause, super.stackTrace})
      : super('Account disabled');

  @override
  String get code => 'auth/disabled';
}

/// User cancelled an OAuth flow (e.g. Google Sign-In popup).
/// Not an error — UI should just not show an error message.
final class AuthCancelledException extends AppException {
  const AuthCancelledException({super.cause, super.stackTrace})
      : super('Auth cancelled by user');

  @override
  String get code => 'auth/cancelled';
}
