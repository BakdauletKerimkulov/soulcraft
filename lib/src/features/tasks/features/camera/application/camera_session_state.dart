import 'package:flutter/material.dart';

import '../../../../../constants/app_theme.dart';
import '../../../../../localization/string_hardcoded.dart';
import '../domain/posture_analyzer.dart';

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
          'Встань боком к камере'.hardcoded,
        CameraSessionStatus.holding => 'Отлично! Удерживай позу'.hardcoded,
        CameraSessionStatus.success => 'Задание выполнено!'.hardcoded,
        CameraSessionStatus.retry =>
          'Поза потеряна. Попробуй ещё раз'.hardcoded,
        CameraSessionStatus.failed =>
          'Не удалось выполнить задание'.hardcoded,
      };
}

extension PostureStatusUi on PostureStatus {
  Color get color => switch (this) {
        PostureStatus.good => AppColors.green500,
        PostureStatus.fair => AppColors.orange400,
        PostureStatus.bad => AppColors.red400,
      };

  IconData get icon => switch (this) {
        PostureStatus.good => Icons.check_circle,
        PostureStatus.fair => Icons.warning_rounded,
        PostureStatus.bad => Icons.error,
      };
}

extension FramingIssueUi on FramingIssue {
  String? get feedbackText => switch (this) {
        FramingIssue.none => null,
        FramingIssue.noBody => 'Встань боком к камере',
        FramingIssue.raisePhone => 'Подними телефон выше',
        FramingIssue.lowerPhone => 'Опусти телефон ниже',
        FramingIssue.moveCloser => 'Подойди ближе к камере',
        FramingIssue.turnSideways => 'Повернись боком к камере',
      };
}

@immutable
class CameraSessionState {
  const CameraSessionState({
    this.status = CameraSessionStatus.initializing,
    this.postureResult,
    this.framingIssue = FramingIssue.none,
    this.holdSeconds = 0,
    this.retryCount = 0,
  });

  final CameraSessionStatus status;
  final PostureResult? postureResult;
  final FramingIssue framingIssue;
  final int holdSeconds;
  final int retryCount;

  CameraSessionState copyWith({
    CameraSessionStatus? status,
    PostureResult? postureResult,
    bool clearPosture = false,
    FramingIssue? framingIssue,
    int? holdSeconds,
    int? retryCount,
  }) =>
      CameraSessionState(
        status: status ?? this.status,
        postureResult: clearPosture ? null : (postureResult ?? this.postureResult),
        framingIssue: framingIssue ?? this.framingIssue,
        holdSeconds: holdSeconds ?? this.holdSeconds,
        retryCount: retryCount ?? this.retryCount,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CameraSessionState &&
          other.status == status &&
          other.postureResult?.status == postureResult?.status &&
          other.postureResult?.angle == postureResult?.angle &&
          other.framingIssue == framingIssue &&
          other.holdSeconds == holdSeconds &&
          other.retryCount == retryCount;

  @override
  int get hashCode => Object.hash(
        status,
        postureResult?.status,
        postureResult?.angle,
        framingIssue,
        holdSeconds,
        retryCount,
      );
}
