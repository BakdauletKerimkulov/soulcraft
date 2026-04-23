import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/logging/app_logger.dart';
import '../../auth/application/auth_providers.dart';
import '../../auth/domain/app_user.dart';
import '../data/user_repository.dart';
import '../domain/user_profile.dart';

part 'user_doc_sync_service.g.dart';

/// Keeps [userDocProvider] in sync with `/users/{uid}` for the
/// currently authenticated user.
///
/// Uses `fireImmediately: true` — one init path, no race condition.
class UserDocSyncService {
  UserDocSyncService(this._ref) {
    _init();
  }

  final Ref _ref;
  final _log = AppLogger('UserDocSyncService');
  StreamSubscription<UserProfile?>? _subscription;
  String? _subscribedUid;

  void _init() {
    _ref.listen<AsyncValue<AppUser?>>(
      authStateChangesProvider,
      (prev, next) => _handleAuthState(next),
      fireImmediately: true,
    );
  }

  void _handleAuthState(AsyncValue<AppUser?> authState) {
    if (authState.isLoading) return;

    if (authState.hasError) {
      _log.error('Auth stream errored', error: authState.error);
      _cancelSubscription();
      _ref.read(userDocProvider.notifier).setError(
            authState.error!,
            authState.stackTrace ?? StackTrace.current,
          );
      return;
    }

    final uid = authState.valueOrNull?.uid;
    if (uid == _subscribedUid) return;

    _cancelSubscription();

    if (uid == null) {
      _log.info('Signed out — clearing profile');
      _ref.read(userDocProvider.notifier).set(null);
      return;
    }

    _log.info('Subscribing to profile', data: {'uid': uid});
    _subscribedUid = uid;
    _ref.read(userDocProvider.notifier).setLoading();

    _subscription = _ref.read(userRepositoryProvider).watchUserDoc(uid).listen(
          (profile) {
            if (_subscribedUid != uid) return;
            _ref.read(userDocProvider.notifier).set(profile);
          },
          onError: (Object e, StackTrace st) {
            if (_subscribedUid != uid) return;
            _log.error('Profile stream errored', error: e, stackTrace: st);
            _ref.read(userDocProvider.notifier).setError(e, st);
          },
        );
  }

  void _cancelSubscription() {
    _subscription?.cancel();
    _subscription = null;
    _subscribedUid = null;
  }

  void dispose() => _cancelSubscription();
}

/// Holds the current user's Firestore document as reactive state.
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
