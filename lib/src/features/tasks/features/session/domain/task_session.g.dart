// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskSessionState _$TaskSessionStateFromJson(Map<String, dynamic> json) =>
    _TaskSessionState(
      status:
          $enumDecodeNullable(_$SessionStatusEnumMap, json['status']) ??
          SessionStatus.idle,
      progress: (json['progress'] as num?)?.toDouble() ?? 0,
      secondsRemaining: (json['secondsRemaining'] as num?)?.toInt(),
      activeCheckpoint: json['activeCheckpoint'] == null
          ? null
          : SessionCheckpoint.fromJson(
              json['activeCheckpoint'] as Map<String, dynamic>,
            ),
      backgroundExitCount: (json['backgroundExitCount'] as num?)?.toInt() ?? 0,
      totalBackgroundSeconds:
          (json['totalBackgroundSeconds'] as num?)?.toInt() ?? 0,
      warning: json['warning'] as String?,
      checkpointAnswers:
          (json['checkpointAnswers'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const {},
    );

Map<String, dynamic> _$TaskSessionStateToJson(_TaskSessionState instance) =>
    <String, dynamic>{
      'status': _$SessionStatusEnumMap[instance.status]!,
      'progress': instance.progress,
      'secondsRemaining': instance.secondsRemaining,
      'activeCheckpoint': instance.activeCheckpoint?.toJson(),
      'backgroundExitCount': instance.backgroundExitCount,
      'totalBackgroundSeconds': instance.totalBackgroundSeconds,
      'warning': instance.warning,
      'checkpointAnswers': instance.checkpointAnswers,
    };

const _$SessionStatusEnumMap = {
  SessionStatus.idle: 'idle',
  SessionStatus.running: 'running',
  SessionStatus.paused: 'paused',
  SessionStatus.checkpoint: 'checkpoint',
  SessionStatus.completed: 'completed',
  SessionStatus.failed: 'failed',
  SessionStatus.cancelled: 'cancelled',
};

_TaskSessionResult _$TaskSessionResultFromJson(Map<String, dynamic> json) =>
    _TaskSessionResult(
      success: json['success'] as bool,
      taskId: json['taskId'] as String,
      elapsed: Duration(microseconds: (json['elapsed'] as num).toInt()),
      checkpointAnswers:
          (json['checkpointAnswers'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const {},
      sessionId: json['sessionId'] as String?,
      backgroundExits: (json['backgroundExits'] as num?)?.toInt() ?? 0,
      events:
          (json['events'] as List<dynamic>?)
              ?.map((e) => EvidenceEvent.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      failReason: json['failReason'] as String?,
    );

Map<String, dynamic> _$TaskSessionResultToJson(_TaskSessionResult instance) =>
    <String, dynamic>{
      'success': instance.success,
      'taskId': instance.taskId,
      'elapsed': instance.elapsed.inMicroseconds,
      'checkpointAnswers': instance.checkpointAnswers,
      'sessionId': instance.sessionId,
      'backgroundExits': instance.backgroundExits,
      'events': instance.events.map((e) => e.toJson()).toList(),
      'failReason': instance.failReason,
    };
