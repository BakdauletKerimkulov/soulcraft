import 'dart:async';

import 'package:health/health.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'step_tracker.g.dart';

/// Reads step count from HealthKit (iOS) / Health Connect (Android).
///
/// Auto-disposes when no one watches — polling stops.
/// Requests authorization on first watch. Emits updated step count
/// every [_pollInterval] while at least one widget is subscribed.
@riverpod
class StepTracker extends _$StepTracker {
  static const _pollInterval = Duration(seconds: 30);

  Timer? _timer;
  final _health = Health();

  @override
  Future<int> build() async {
    ref.onDispose(() {
      _timer?.cancel();
    });

    final ok = await _health.requestAuthorization(
      [HealthDataType.STEPS],
      permissions: [HealthDataAccess.READ],
    );
    if (!ok) {
      throw StateError('Нет доступа к данным о здоровье');
    }

    final initial = await _readSteps();
    _timer = Timer.periodic(_pollInterval, (_) => _refresh());
    return initial;
  }

  Future<int> _readSteps() async {
    final now = DateTime.now();
    final midnight = DateTime(now.year, now.month, now.day);
    final total = await _health.getTotalStepsInInterval(midnight, now);
    return total ?? 0;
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
