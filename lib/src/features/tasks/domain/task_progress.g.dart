// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DailyTaskProgress _$DailyTaskProgressFromJson(Map<String, dynamic> json) =>
    _DailyTaskProgress(
      taskId: json['taskId'] as String,
      date: json['date'] as String,
      completed: json['completed'] as bool? ?? false,
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      checkpointAnswers:
          (json['checkpointAnswers'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const {},
      confidenceScore: (json['confidenceScore'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$DailyTaskProgressToJson(_DailyTaskProgress instance) =>
    <String, dynamic>{
      'taskId': instance.taskId,
      'date': instance.date,
      'completed': instance.completed,
      'completedAt': instance.completedAt?.toIso8601String(),
      'checkpointAnswers': instance.checkpointAnswers,
      'confidenceScore': instance.confidenceScore,
    };
