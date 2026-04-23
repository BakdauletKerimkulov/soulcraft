import 'dart:async';

/// High-precision timer using [Stopwatch] instead of counting ticks.
///
/// Resilient to dropped frames and jank. `Timer.periodic` at 250ms
/// only drives UI updates; actual duration comes from the stopwatch.
///
/// Lifecycle: start → (pause → resume)* → stop
class SessionTimer {
  SessionTimer({
    required this.totalSeconds,
    required this.onTick,
    required this.onFinished,
  });

  final int totalSeconds;
  final void Function(int elapsedSeconds, double progress) onTick;
  final void Function() onFinished;

  final Stopwatch _stopwatch = Stopwatch();
  Timer? _ticker;
  bool _finished = false;

  int get elapsedSeconds => _stopwatch.elapsed.inSeconds;
  bool get isRunning => _stopwatch.isRunning;

  void start() {
    if (_stopwatch.isRunning) return;
    _stopwatch.start();
    _scheduleTicks();
  }

  void pause() {
    _stopwatch.stop();
    _ticker?.cancel();
    _ticker = null;
  }

  void resume() {
    if (_finished) return;
    _stopwatch.start();
    _scheduleTicks();
  }

  void stop() {
    _stopwatch.stop();
    _ticker?.cancel();
    _ticker = null;
    _finished = true;
  }

  void _scheduleTicks() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (_finished) return;
      final elapsed = elapsedSeconds;
      final progress = totalSeconds == 0
          ? 0.0
          : (elapsed / totalSeconds).clamp(0.0, 1.0);
      onTick(elapsed, progress);
      if (elapsed >= totalSeconds) {
        stop();
        onFinished();
      }
    });
  }

  void dispose() {
    _ticker?.cancel();
    _stopwatch.stop();
  }
}
