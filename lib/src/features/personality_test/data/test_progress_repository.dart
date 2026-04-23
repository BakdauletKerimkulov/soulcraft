import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/logging/app_logger.dart';
import '../../../utils/shared_preferences_provider.dart';

part 'test_progress_repository.g.dart';

/// Persists in-progress test answers so users don't lose state if they
/// close the app mid-test.
///
/// Storage: single SharedPreferences key with JSON map.
/// Cleared on test completion or explicit reset.
class TestProgressRepository {
  TestProgressRepository(this._prefs);

  final SharedPreferences _prefs;
  final _log = AppLogger('TestProgressRepository');

  static const _key = 'test_progress_v1';

  Map<String, int> loadAnswers() {
    final raw = _prefs.getString(_key);
    if (raw == null) return const {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((k, v) => MapEntry(k, (v as num).toInt()));
    } catch (e, st) {
      _log.warning('Failed to parse saved test progress', error: e, stackTrace: st);
      return const {};
    }
  }

  Future<void> saveAnswers(Map<String, int> answers) async {
    await _prefs.setString(_key, jsonEncode(answers));
  }

  Future<void> clear() async {
    await _prefs.remove(_key);
  }
}

@Riverpod(keepAlive: true)
Future<TestProgressRepository> testProgressRepository(Ref ref) async {
  final prefs = await ref.watch(sharedPreferencesProvider.future);
  return TestProgressRepository(prefs);
}
