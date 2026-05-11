import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:health/health.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/logging/app_logger.dart';

part 'step_tracker.g.dart';

final _log = AppLogger('StepTracker');

/// Reads step count from HealthKit (iOS) / Health Connect (Android).
///
/// Health permission is enforced at the app-phase level — by the time this
/// provider runs, access is guaranteed to have been granted.
/// Not supported on Web — returns 0.
@riverpod
class StepTracker extends _$StepTracker {
  static const _pollInterval = Duration(seconds: 30);

  Timer? _timer;
  final _health = Health();

  @override
  Future<int> build() async {
    if (kIsWeb) return 0;

    ref.onDispose(() {
      _timer?.cancel();
    });

    await _health.configure();
    final initial = await _readSteps();
    _timer = Timer.periodic(_pollInterval, (_) => _refresh());
    return initial;
  }

  Future<int> _readSteps() async {
    try {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);
      final total = await _health.getTotalStepsInInterval(midnight, now);
      return total ?? 0;
    } catch (e) {
      _log.warning('failed to read steps', error: e);
      return 0;
    }
  }

  Future<void> _refresh() async {
    try {
      final v = await _readSteps();
      if (state.valueOrNull != v) {
        state = AsyncData(v);
      }
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
