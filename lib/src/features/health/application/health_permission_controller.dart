import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:health/health.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/logging/app_logger.dart';
import '../data/health_permission_repository.dart';

part 'health_permission_controller.g.dart';

final _log = AppLogger('HealthPermission');

/// Tracks whether the user has **granted** HealthKit / Health Connect access.
///
/// Permission is mandatory — the app will not proceed past the health
/// permission screen until access is granted. The granted state is persisted
/// in SharedPreferences so the dialog is only shown once.
///
/// On web, health APIs are unavailable so we return granted automatically.
@Riverpod(keepAlive: true)
class HealthPermissionController extends _$HealthPermissionController {
  @override
  bool build() {
    if (kIsWeb) return true;

    final repoAsync = ref.watch(healthPermissionRepositoryProvider);
    return repoAsync.whenOrNull(data: (repo) => repo.isGranted()) ?? false;
  }

  /// Show native permission dialog. Returns `true` if user granted access.
  ///
  /// On iOS, HealthKit doesn't reveal the actual grant result — showing the
  /// dialog counts as success. On Android, Health Connect returns real status.
  Future<bool> request() async {
    final health = Health();

    try {
      await health.configure();

      final result = await health.requestAuthorization(
        [HealthDataType.STEPS],
        permissions: [HealthDataAccess.READ],
      );

      // iOS always returns true if dialog was shown (doesn't reveal user choice).
      // Android returns real grant status.
      final granted = result || (!kIsWeb && Platform.isIOS);

      if (granted) {
        final repo = await ref.read(healthPermissionRepositoryProvider.future);
        await repo.setGranted(true);
        state = true;
      }
      return granted;
    } catch (e) {
      _log.warning('request failed', error: e);
      // On iOS if HealthKit is available but throws, still treat as granted
      // since the system showed the dialog.
      if (!kIsWeb && Platform.isIOS) {
        final repo = await ref.read(healthPermissionRepositoryProvider.future);
        await repo.setGranted(true);
        state = true;
        return true;
      }
      return false;
    }
  }
}
