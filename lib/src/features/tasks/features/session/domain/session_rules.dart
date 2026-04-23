// Pure domain functions for task session logic.
// No Flutter, no Ref, no side effects — fully testable.

/// Result of evaluating a background exit (strike).
class StrikeResult {
  const StrikeResult({
    required this.exitCount,
    required this.failed,
    required this.warning,
  });

  final int exitCount;
  final bool failed;
  final String? warning;
}

/// Evaluate a background exit against the 3-strike system.
///
/// Returns the new exit count, whether the session should fail,
/// and the warning message to display.
StrikeResult evaluateStrike(int currentExitCount) {
  final exits = currentExitCount + 1;
  if (exits >= 3) {
    return StrikeResult(
      exitCount: exits,
      failed: true,
      warning: 'Задание провалено',
    );
  }
  final warning = exits == 1
      ? 'Вернись, твой герой ждёт тебя'
      : 'Ещё один выход — задание будет провалено';
  return StrikeResult(
    exitCount: exits,
    failed: false,
    warning: warning,
  );
}

/// Return warning shown when user comes back to foreground.
String returnWarning(int exitCount) {
  return exitCount == 1
      ? 'С возвращением! Осталось 2 попытки'
      : 'Последний шанс. Не выходи больше';
}

/// Calculate confidence score based on session behavior metrics.
///
/// Returns a value between 0.0 and 1.0.
double calculateConfidence({
  required int backgroundExits,
  required int backgroundSeconds,
  required int elapsedSeconds,
  required int expectedDuration,
  required int answeredCheckpoints,
  required int totalCheckpoints,
}) {
  double confidence = 1.0;

  // -15% per background exit
  confidence -= backgroundExits * 0.15;

  // -20% if >20% of time spent in background
  if (expectedDuration > 0 && backgroundSeconds > expectedDuration * 0.2) {
    confidence -= 0.2;
  }

  // -30% if completed too fast (< 50% of expected time)
  if (expectedDuration > 0 && elapsedSeconds < expectedDuration * 0.5) {
    confidence -= 0.3;
  }

  // +5% bonus for passing all checkpoints
  if (totalCheckpoints > 0 && answeredCheckpoints == totalCheckpoints) {
    confidence += 0.05;
  }

  return confidence.clamp(0.0, 1.0);
}
