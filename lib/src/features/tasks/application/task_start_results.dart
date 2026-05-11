import '../../character/domain/stat_type.dart';
import '../domain/task.dart';

// ── Results ──

class TaskCompleteResult {
  const TaskCompleteResult({
    required this.earnedCoins,
    required this.earnedExp,
    required this.trustMultiplier,
    required this.levelUp,
    required this.newLevel,
    this.statBoosted,
  });

  final int earnedCoins;
  final int earnedExp;
  final double trustMultiplier;
  final bool levelUp;
  final int newLevel;
  final String? statBoosted;

  String get snackMessage {
    final base = '+$earnedCoins 🪙 +$earnedExp XP';
    final trustTag = trustMultiplier > 1.0
        ? ' · trust bonus ×${trustMultiplier.toStringAsFixed(1)}'
        : trustMultiplier < 1.0
        ? ' · trust ×${trustMultiplier.toStringAsFixed(1)}'
        : '';
    final statTag = (!levelUp && statBoosted != null)
        ? ' · ${StatType.tryFromName(statBoosted!)?.label ?? statBoosted!} +1'
        : '';
    return '$base$trustTag$statTag';
  }
}

sealed class TaskStartResult {}

class TaskStartCompleted extends TaskStartResult {
  TaskStartCompleted(this.result);
  final TaskCompleteResult result;
}

class TaskStartTapAccepted extends TaskStartResult {
  TaskStartTapAccepted({required this.count, required this.target, this.icon});
  final int count;
  final int target;
  final String? icon;
}

class TaskStartCooldown extends TaskStartResult {
  TaskStartCooldown(this.remainingSeconds);
  final int remainingSeconds;
}

/// Single self-report: UI must show confirm dialog, then call [confirmAndComplete].
class TaskStartNeedsConfirm extends TaskStartResult {
  TaskStartNeedsConfirm(this.task, this.prompt);
  final Task task;
  final String prompt;
}

class TaskStartCancelled extends TaskStartResult {}

class TaskStartError extends TaskStartResult {
  TaskStartError(this.message, {this.alreadyExists = false});
  final String message;
  final bool alreadyExists;
}
