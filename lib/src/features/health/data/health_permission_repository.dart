import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/shared_preferences_provider.dart';

part 'health_permission_repository.g.dart';

/// Persists health permission state per-device (survives app restarts).
class HealthPermissionRepository {
  HealthPermissionRepository(this._prefs);

  final SharedPreferences _prefs;
  static const _grantedKey = 'health_permission_granted';

  /// Whether the user has granted health data access.
  bool isGranted() => _prefs.getBool(_grantedKey) ?? false;

  Future<void> setGranted(bool value) => _prefs.setBool(_grantedKey, value);
}

@Riverpod(keepAlive: true)
Future<HealthPermissionRepository> healthPermissionRepository(Ref ref) async {
  final prefs = await ref.watch(sharedPreferencesProvider.future);
  return HealthPermissionRepository(prefs);
}
