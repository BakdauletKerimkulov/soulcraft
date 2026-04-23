import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/application/auth_providers.dart';
import '../../auth/domain/app_user.dart';
import '../data/user_repository.dart';
import '../domain/user_profile.dart';

part 'user_doc_sync_service.g.dart';

/// Streams the Firestore `users/{uid}` document while a user is signed in.
///
/// On sign-in  → subscribes to `watchUserDoc(uid)` and pushes snapshots
///               into [userDocProvider].
/// On sign-out → cancels the subscription and resets [userDocProvider].
///
/// Activated once at app start via `container.read(userDocSyncServiceProvider)`
/// in [AppBootstrap.createRootWidget] — lives for the entire app lifecycle.
class UserDocSyncService {
  UserDocSyncService(this._ref) {
    _init();
  }

  final Ref _ref;
  StreamSubscription<UserProfile?>? _subscription;

  void _init() {
    _ref.listen<AsyncValue<AppUser?>>(authStateChangesProvider, (prev, next) {
      final prevUid = prev?.valueOrNull?.uid;
      final nextUid = next.valueOrNull?.uid;
      if (prevUid == nextUid) return;

      _subscription?.cancel();

      if (nextUid != null) {
        debugPrint('UserDocSync: watching user doc for $nextUid');
        _ref.read(userDocProvider.notifier).setLoading();
        _subscription = _ref
            .read(userRepositoryProvider)
            .watchUserDoc(nextUid)
            .listen(
              (profile) {
                _ref.read(userDocProvider.notifier).set(profile);
              },
              onError: (Object e, StackTrace st) {
                debugPrint('UserDocSync: error $e');
                _ref.read(userDocProvider.notifier).setError(e, st);
              },
            );
      } else {
        debugPrint('UserDocSync: signed out');
        _ref.read(userDocProvider.notifier).set(null);
      }
    });

    // Handle already-authenticated state on cold start.
    final current = _ref.read(authStateChangesProvider).valueOrNull;
    if (current != null) {
      _ref.read(userDocProvider.notifier).setLoading();
      _subscription = _ref
          .read(userRepositoryProvider)
          .watchUserDoc(current.uid)
          .listen(
            (profile) {
              _ref.read(userDocProvider.notifier).set(profile);
            },
            onError: (Object e, StackTrace st) {
              debugPrint('UserDocSync: error $e');
              _ref.read(userDocProvider.notifier).setError(e, st);
            },
          );
    }
  }

  void dispose() {
    _subscription?.cancel();
  }
}

/// Holds the current user's Firestore document as reactive state.
///
/// Updated exclusively by [UserDocSyncService].
///
/// - `AsyncLoading`     → signed in, waiting for first snapshot
/// - `AsyncData(null)`  → signed out or document doesn't exist yet
/// - `AsyncData(profile)` → document loaded
/// - `AsyncError`       → Firestore error
@Riverpod(keepAlive: true)
class UserDoc extends _$UserDoc {
  @override
  AsyncValue<UserProfile?> build() => const AsyncData(null);

  void set(UserProfile? profile) => state = AsyncData(profile);
  void setLoading() => state = const AsyncLoading();
  void setError(Object error, StackTrace stackTrace) =>
      state = AsyncError(error, stackTrace);
}

@Riverpod(keepAlive: true)
UserDocSyncService userDocSyncService(Ref ref) {
  final service = UserDocSyncService(ref);
  ref.onDispose(service.dispose);
  return service;
}
