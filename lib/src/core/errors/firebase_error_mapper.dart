import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'app_exception.dart';

/// Translates Firebase SDK exceptions into typed [AppException]s.
class FirebaseErrorMapper {
  const FirebaseErrorMapper();

  AppException mapAuth(FirebaseAuthException e, StackTrace st) {
    return switch (e.code) {
      'network-request-failed' => NetworkException(
          'Network unavailable',
          cause: e,
          stackTrace: st,
        ),
      'too-many-requests' => QuotaExceededException(cause: e, stackTrace: st),
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' ||
      'invalid-email' =>
        ValidationException(
          _authMessage(e.code),
          cause: e,
          stackTrace: st,
        ),
      'email-already-in-use' => ValidationException(
          'Email already registered',
          cause: e,
          stackTrace: st,
        ),
      'weak-password' => ValidationException(
          'Password too weak',
          cause: e,
          stackTrace: st,
        ),
      'user-disabled' => PermissionDeniedException(
          'Account disabled',
          cause: e,
          stackTrace: st,
        ),
      _ => UnknownException(
          e.message ?? 'Auth error: ${e.code}',
          cause: e,
          stackTrace: st,
        ),
    };
  }

  AppException mapFirestore(FirebaseException e, StackTrace st) {
    return switch (e.code) {
      'unavailable' || 'deadline-exceeded' => NetworkException(
          'Firestore unavailable',
          cause: e,
          stackTrace: st,
        ),
      'permission-denied' => PermissionDeniedException(
          'Access denied',
          cause: e,
          stackTrace: st,
        ),
      'unauthenticated' => UnauthenticatedException(
          cause: e,
          stackTrace: st,
        ),
      'not-found' => NotFoundException(
          'Document not found',
          cause: e,
          stackTrace: st,
        ),
      'resource-exhausted' => QuotaExceededException(
          cause: e,
          stackTrace: st,
        ),
      _ => ServerException(
          e.message ?? 'Firestore error: ${e.code}',
          cause: e,
          stackTrace: st,
        ),
    };
  }

  AppException mapFunctions(FirebaseFunctionsException e, StackTrace st) {
    return switch (e.code) {
      'unauthenticated' => UnauthenticatedException(
          cause: e,
          stackTrace: st,
        ),
      'permission-denied' => PermissionDeniedException(
          e.message ?? 'Permission denied',
          cause: e,
          stackTrace: st,
        ),
      'not-found' => NotFoundException(
          e.message ?? 'Not found',
          cause: e,
          stackTrace: st,
        ),
      'already-exists' => ValidationException(
          e.message ?? 'Already exists',
          cause: e,
          stackTrace: st,
        ),
      'resource-exhausted' => QuotaExceededException(
          cause: e,
          stackTrace: st,
        ),
      'invalid-argument' => ValidationException(
          e.message ?? 'Invalid argument',
          cause: e,
          stackTrace: st,
        ),
      'deadline-exceeded' || 'unavailable' => NetworkException(
          'Request timed out',
          cause: e,
          stackTrace: st,
        ),
      _ => ServerException(
          e.message ?? 'Cloud function error: ${e.code}',
          cause: e,
          stackTrace: st,
        ),
    };
  }

  AppException mapUnknown(Object e, StackTrace st) {
    if (e is AppException) return e;
    return UnknownException(e.toString(), cause: e, stackTrace: st);
  }

  String _authMessage(String code) {
    return switch (code) {
      'user-not-found' => 'No account with this email',
      'wrong-password' || 'invalid-credential' => 'Wrong email or password',
      'invalid-email' => 'Invalid email format',
      _ => 'Auth error: $code',
    };
  }
}
