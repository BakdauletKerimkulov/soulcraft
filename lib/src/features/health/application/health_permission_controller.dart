import 'package:flutter/foundation.dart';
import 'package:health/health.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'health_permission_controller.g.dart';

/// Tracks whether the user has granted HealthKit / Health Connect access.
///
/// Queries the system directly — no local persistence needed.
/// On web, health APIs are unavailable so we skip automatically.
///
/// `state == true` — permission granted or user has been asked.
/// `state == false` — not yet asked; app should route to permission screen.
@Riverpod(keepAlive: true)
class HealthPermissionController extends _$HealthPermissionController {
  @override
  bool build() {
    if (kIsWeb) return true; // No health APIs on web.
    _checkStatus();
    return false;
  }

  Future<void> _checkStatus() async {
    try {
      final statuses = await Health().getHealthConnectSdkStatus();
      final granted = statuses != null;
      if (granted) state = true;
    } catch (_) {
      // Can't determine — assume not asked yet.
    }
  }

  /// Show native permission dialog. Returns `true` if user granted access.
  Future<bool> request() async {
    bool granted = false;
    try {
      granted = await Health().requestAuthorization(
        [HealthDataType.STEPS],
        permissions: [HealthDataAccess.READ],
      );
    } catch (_) {
      granted = false;
    }
    state = true;
    return granted;
  }

  /// User dismissed without granting — mark as asked so we don't re-prompt.
  void skip() {
    state = true;
  }
}
