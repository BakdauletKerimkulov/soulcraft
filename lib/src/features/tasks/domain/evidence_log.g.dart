// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evidence_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EvidenceEvent _$EvidenceEventFromJson(Map<String, dynamic> json) =>
    _EvidenceEvent(
      type: $enumDecode(_$EvidenceEventTypeEnumMap, json['type']),
      timestamp: DateTime.parse(json['timestamp'] as String),
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$EvidenceEventToJson(_EvidenceEvent instance) =>
    <String, dynamic>{
      'type': _$EvidenceEventTypeEnumMap[instance.type]!,
      'timestamp': instance.timestamp.toIso8601String(),
      'metadata': instance.metadata,
    };

const _$EvidenceEventTypeEnumMap = {
  EvidenceEventType.sessionStart: 'sessionStart',
  EvidenceEventType.background: 'background',
  EvidenceEventType.foreground: 'foreground',
  EvidenceEventType.checkpointPassed: 'checkpointPassed',
  EvidenceEventType.checkpointSkipped: 'checkpointSkipped',
  EvidenceEventType.warningShown: 'warningShown',
  EvidenceEventType.paused: 'paused',
  EvidenceEventType.resumed: 'resumed',
  EvidenceEventType.completed: 'completed',
  EvidenceEventType.failed: 'failed',
  EvidenceEventType.cancelled: 'cancelled',
  EvidenceEventType.aiValidationSent: 'aiValidationSent',
  EvidenceEventType.aiValidationResult: 'aiValidationResult',
  EvidenceEventType.sensorRead: 'sensorRead',
  EvidenceEventType.mediaUploaded: 'mediaUploaded',
  EvidenceEventType.selfReport: 'selfReport',
  EvidenceEventType.trustScoreUpdate: 'trustScoreUpdate',
  EvidenceEventType.suspiciousActivity: 'suspiciousActivity',
};

_EvidenceLog _$EvidenceLogFromJson(Map<String, dynamic> json) => _EvidenceLog(
  sessionId: json['sessionId'] as String,
  taskId: json['taskId'] as String,
  userId: json['userId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  events:
      (json['events'] as List<dynamic>?)
          ?.map((e) => EvidenceEvent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  success: json['success'] as bool?,
  confidenceScore: (json['confidenceScore'] as num?)?.toDouble() ?? 1.0,
  activeSeconds: (json['activeSeconds'] as num?)?.toInt() ?? 0,
  backgroundSeconds: (json['backgroundSeconds'] as num?)?.toInt() ?? 0,
  backgroundExits: (json['backgroundExits'] as num?)?.toInt() ?? 0,
  userTrustScore: (json['userTrustScore'] as num?)?.toDouble() ?? 0.5,
);

Map<String, dynamic> _$EvidenceLogToJson(_EvidenceLog instance) =>
    <String, dynamic>{
      'sessionId': instance.sessionId,
      'taskId': instance.taskId,
      'userId': instance.userId,
      'createdAt': instance.createdAt.toIso8601String(),
      'events': instance.events.map((e) => e.toJson()).toList(),
      'success': instance.success,
      'confidenceScore': instance.confidenceScore,
      'activeSeconds': instance.activeSeconds,
      'backgroundSeconds': instance.backgroundSeconds,
      'backgroundExits': instance.backgroundExits,
      'userTrustScore': instance.userTrustScore,
    };
