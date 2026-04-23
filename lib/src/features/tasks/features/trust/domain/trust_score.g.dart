// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trust_score.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrustScore _$TrustScoreFromJson(Map<String, dynamic> json) => _TrustScore(
  score: (json['score'] as num?)?.toDouble() ?? 0.5,
  totalCompleted: (json['totalCompleted'] as num?)?.toInt() ?? 0,
  flagCount: (json['flagCount'] as num?)?.toInt() ?? 0,
  lastUpdated: json['lastUpdated'] == null
      ? null
      : DateTime.parse(json['lastUpdated'] as String),
  recentSignals:
      (json['recentSignals'] as List<dynamic>?)
          ?.map((e) => TrustSignal.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$TrustScoreToJson(_TrustScore instance) =>
    <String, dynamic>{
      'score': instance.score,
      'totalCompleted': instance.totalCompleted,
      'flagCount': instance.flagCount,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
      'recentSignals': instance.recentSignals.map((e) => e.toJson()).toList(),
    };

_TrustSignal _$TrustSignalFromJson(Map<String, dynamic> json) => _TrustSignal(
  type: json['type'] as String,
  delta: (json['delta'] as num).toDouble(),
  timestamp: DateTime.parse(json['timestamp'] as String),
  taskId: json['taskId'] as String?,
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$TrustSignalToJson(_TrustSignal instance) =>
    <String, dynamic>{
      'type': instance.type,
      'delta': instance.delta,
      'timestamp': instance.timestamp.toIso8601String(),
      'taskId': instance.taskId,
      'reason': instance.reason,
    };
