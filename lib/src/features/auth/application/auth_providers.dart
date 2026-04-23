import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/firebase/firebase_providers.dart';
import '../data/auth_repository.dart';
import '../data/auth_service.dart';
import '../domain/app_user.dart';

part 'auth_providers.g.dart';

@Riverpod(keepAlive: true)
AuthService authService(Ref ref) {
  return AuthService(
    auth: ref.watch(firebaseAuthProvider),
    errorMapper: ref.watch(firebaseErrorMapperProvider),
  );
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  return AuthRepository(
    authService: ref.watch(authServiceProvider),
    firestore: ref.watch(firestoreProvider),
    errorMapper: ref.watch(firebaseErrorMapperProvider),
  );
}

/// Live stream of the authenticated user. Null = signed out.
@Riverpod(keepAlive: true)
Stream<AppUser?> authStateChanges(Ref ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
}

/// Current UID. Null = signed out.
@Riverpod(keepAlive: true)
UserId? currentUserId(Ref ref) {
  return ref.watch(authStateChangesProvider).valueOrNull?.uid;
}
