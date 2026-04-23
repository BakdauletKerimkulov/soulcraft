/// Root of the domain exception hierarchy.
///
/// Every exception that reaches the UI layer should be an [AppException].
/// SDK exceptions (FirebaseAuthException, FirebaseException) are caught
/// at the repository boundary and translated to typed subclasses.
abstract class AppException implements Exception {
  const AppException(this.message, {this.cause, this.stackTrace});

  final String message;
  final Object? cause;
  final StackTrace? stackTrace;

  /// Stable error code for analytics/logging.
  String get code;

  @override
  String toString() => '$runtimeType($code): $message';
}

class NetworkException extends AppException {
  const NetworkException(super.message, {super.cause, super.stackTrace});

  @override
  String get code => 'network/unavailable';
}

class ServerException extends AppException {
  const ServerException(super.message, {super.cause, super.stackTrace});

  @override
  String get code => 'server/error';
}

class UnauthenticatedException extends AppException {
  const UnauthenticatedException({super.cause, super.stackTrace})
      : super('Authentication required');

  @override
  String get code => 'auth/unauthenticated';
}

class PermissionDeniedException extends AppException {
  const PermissionDeniedException(super.message, {super.cause, super.stackTrace});

  @override
  String get code => 'auth/permission_denied';
}

class QuotaExceededException extends AppException {
  const QuotaExceededException({super.cause, super.stackTrace})
      : super('Quota exceeded, try later');

  @override
  String get code => 'server/quota_exceeded';
}

class NotFoundException extends AppException {
  const NotFoundException(super.message, {super.cause, super.stackTrace});

  @override
  String get code => 'server/not_found';
}

class ValidationException extends AppException {
  const ValidationException(super.message, {super.cause, super.stackTrace});

  @override
  String get code => 'validation/failed';
}

class UnknownException extends AppException {
  const UnknownException(super.message, {super.cause, super.stackTrace});

  @override
  String get code => 'unknown/error';
}
