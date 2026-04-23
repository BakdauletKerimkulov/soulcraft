import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'self_report_repository.g.dart';

/// Per-task per-day tally of self-report taps.
///
/// `count` — number of valid taps so far today.
/// `firstTapAt` / `lastTapAt` — used to compute the session duration that
/// gets sent to `completeTask` so the server can enforce the same cooldown
/// rule.
class SelfReportState {
  final int count;
  final DateTime? firstTapAt;
  final DateTime? lastTapAt;

  const SelfReportState({
    this.count = 0,
    this.firstTapAt,
    this.lastTapAt,
  });

  Map<String, dynamic> toJson() => {
        'count': count,
        if (firstTapAt != null) 'firstAt': firstTapAt!.toIso8601String(),
        if (lastTapAt != null) 'lastAt': lastTapAt!.toIso8601String(),
      };

  factory SelfReportState.fromJson(Map<String, dynamic> json) {
    return SelfReportState(
      count: (json['count'] as num?)?.toInt() ?? 0,
      firstTapAt: _parseDate(json['firstAt']),
      lastTapAt: _parseDate(json['lastAt']),
    );
  }

  static DateTime? _parseDate(Object? raw) {
    if (raw is String && raw.isNotEmpty) {
      return DateTime.tryParse(raw);
    }
    return null;
  }
}

/// Result of a [SelfReportRepository.tryTap] call.
sealed class TapOutcome {
  const TapOutcome();
}

class TapAccepted extends TapOutcome {
  final SelfReportState state;
  const TapAccepted(this.state);
}

class TapCooldown extends TapOutcome {
  final int remainingSeconds;
  const TapCooldown(this.remainingSeconds);
}

/// Persists self-report tally and enforces the per-tap cooldown client-side.
///
/// Counterpart check on the server validates the total session duration
/// against `cooldownSeconds * (targetCount - 1)`.
class SelfReportRepository {
  SelfReportRepository({SharedPreferences? prefs}) : _prefs = prefs;

  SharedPreferences? _prefs;

  Future<void> _ensurePrefs() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static String _formatDate(DateTime d) {
    final local = d.toLocal();
    final y = local.year.toString().padLeft(4, '0');
    final m = local.month.toString().padLeft(2, '0');
    final day = local.day.toString().padLeft(2, '0');
    return '$y-$m-$day';
  }

  String _key(String taskId, DateTime date) =>
      'self_report_${taskId}_${_formatDate(date)}';

  Future<SelfReportState> load(String taskId) async {
    await _ensurePrefs();
    final raw = _prefs!.getString(_key(taskId, DateTime.now()));
    if (raw == null) return const SelfReportState();
    try {
      return SelfReportState.fromJson(
        Map<String, dynamic>.from(jsonDecode(raw) as Map),
      );
    } catch (_) {
      return const SelfReportState();
    }
  }

  /// Attempt a tap: enforces cooldown, persists new state, returns outcome.
  Future<TapOutcome> tryTap(
    String taskId, {
    required int cooldownSeconds,
  }) async {
    final state = await load(taskId);
    final now = DateTime.now();

    if (cooldownSeconds > 0 && state.lastTapAt != null) {
      final elapsed = now.difference(state.lastTapAt!).inSeconds;
      if (elapsed < cooldownSeconds) {
        return TapCooldown(cooldownSeconds - elapsed);
      }
    }

    final next = SelfReportState(
      count: state.count + 1,
      firstTapAt: state.firstTapAt ?? now,
      lastTapAt: now,
    );
    await _ensurePrefs();
    await _prefs!.setString(
      _key(taskId, now),
      jsonEncode(next.toJson()),
    );
    return TapAccepted(next);
  }

  Future<void> clear(String taskId) async {
    await _ensurePrefs();
    await _prefs!.remove(_key(taskId, DateTime.now()));
  }

  /// Remove any `self_report_*` entries from a day other than today.
  ///
  /// Runs on app startup so SharedPreferences doesn't accumulate stale keys
  /// across days. Returns the number of removed entries (for diagnostics).
  Future<int> purgeStaleEntries() async {
    await _ensurePrefs();
    final today = _formatDate(DateTime.now());
    final datePattern = RegExp(r'^self_report_.+_(\d{4}-\d{2}-\d{2})$');

    int removed = 0;
    for (final key in _prefs!.getKeys().toList()) {
      final match = datePattern.firstMatch(key);
      if (match == null) continue;
      if (match.group(1) != today) {
        await _prefs!.remove(key);
        removed++;
      }
    }
    return removed;
  }
}

@Riverpod(keepAlive: true)
SelfReportRepository selfReportRepository(Ref ref) => SelfReportRepository();
