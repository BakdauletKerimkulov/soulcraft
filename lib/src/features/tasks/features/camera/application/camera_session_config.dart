import 'package:flutter/foundation.dart';

@immutable
class CameraSessionConfig {
  const CameraSessionConfig({
    this.holdDurationSeconds = 10,
    this.maxRetries = 3,
    this.frameInterval = const Duration(milliseconds: 250),
    this.consecutiveErrorLimit = 10,
    this.enableVoiceGuide = true,
  });

  final int holdDurationSeconds;
  final int maxRetries;
  final Duration frameInterval;
  final int consecutiveErrorLimit;
  final bool enableVoiceGuide;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CameraSessionConfig &&
          other.holdDurationSeconds == holdDurationSeconds &&
          other.maxRetries == maxRetries;

  @override
  int get hashCode => Object.hash(holdDurationSeconds, maxRetries);
}

enum CameraSessionOutcome { success, failed, cancelled }
