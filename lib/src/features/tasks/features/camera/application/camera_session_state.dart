import 'package:flutter/material.dart';

import '../../../../../constants/app_theme.dart';
import '../../../../../localization/string_hardcoded.dart';
import '../domain/posture_score.dart';

enum CameraSessionStatus {
  initializing,
  permissionDenied,
  detecting,
  holding,
  success,
  retry,
  failed,
}

extension CameraSessionStatusUi on CameraSessionStatus {
  Color get feedbackColor => switch (this) {
        CameraSessionStatus.initializing ||
        CameraSessionStatus.detecting =>
          Colors.white,
        CameraSessionStatus.holding ||
        CameraSessionStatus.success =>
          AppColors.green500,
        CameraSessionStatus.retry => AppColors.orange400,
        CameraSessionStatus.permissionDenied ||
        CameraSessionStatus.failed =>
          AppColors.red400,
      };

  String get feedbackText => switch (this) {
        CameraSessionStatus.initializing => 'Загрузка камеры...'.hardcoded,
        CameraSessionStatus.permissionDenied =>
          'Нужен доступ к камере'.hardcoded,
        CameraSessionStatus.detecting =>
          'Встань так, чтобы камера видела голову и плечи'.hardcoded,
        CameraSessionStatus.holding => 'Отлично! Удерживай позу'.hardcoded,
        CameraSessionStatus.success => 'Задание выполнено!'.hardcoded,
        CameraSessionStatus.retry =>
          'Поза потеряна. Попробуй ещё раз'.hardcoded,
        CameraSessionStatus.failed =>
          'Не удалось выполнить задание'.hardcoded,
      };
}

@immutable
class CameraSessionState {
  const CameraSessionState({
    this.status = CameraSessionStatus.initializing,
    this.lastAnalysis = PostureAnalysis.notDetected,
    this.smoothedScore = 0,
    this.holdSeconds = 0,
    this.retryCount = 0,
  });

  final CameraSessionStatus status;
  final PostureAnalysis lastAnalysis;
  final double smoothedScore;
  final int holdSeconds;
  final int retryCount;

  CameraSessionState copyWith({
    CameraSessionStatus? status,
    PostureAnalysis? lastAnalysis,
    double? smoothedScore,
    int? holdSeconds,
    int? retryCount,
  }) =>
      CameraSessionState(
        status: status ?? this.status,
        lastAnalysis: lastAnalysis ?? this.lastAnalysis,
        smoothedScore: smoothedScore ?? this.smoothedScore,
        holdSeconds: holdSeconds ?? this.holdSeconds,
        retryCount: retryCount ?? this.retryCount,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CameraSessionState &&
          other.status == status &&
          other.lastAnalysis == lastAnalysis &&
          other.smoothedScore == smoothedScore &&
          other.holdSeconds == holdSeconds &&
          other.retryCount == retryCount;

  @override
  int get hashCode =>
      Object.hash(status, lastAnalysis, smoothedScore, holdSeconds, retryCount);
}
