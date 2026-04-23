// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionCheckpoint _$SessionCheckpointFromJson(Map<String, dynamic> json) =>
    _SessionCheckpoint(
      id: json['id'] as String,
      type: $enumDecode(_$CheckpointTypeEnumMap, json['type']),
      atProgress: (json['atProgress'] as num?)?.toDouble(),
      prompt: json['prompt'] as String,
    );

Map<String, dynamic> _$SessionCheckpointToJson(_SessionCheckpoint instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$CheckpointTypeEnumMap[instance.type]!,
      'atProgress': instance.atProgress,
      'prompt': instance.prompt,
    };

const _$CheckpointTypeEnumMap = {
  CheckpointType.tap: 'tap',
  CheckpointType.breathe: 'breathe',
  CheckpointType.question: 'question',
  CheckpointType.text: 'text',
  CheckpointType.photo: 'photo',
};

_SensorConfig _$SensorConfigFromJson(Map<String, dynamic> json) =>
    _SensorConfig(
      metric: json['metric'] as String,
      target: (json['target'] as num).toInt(),
      checkIntervalMinutes:
          (json['checkIntervalMinutes'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SensorConfigToJson(_SensorConfig instance) =>
    <String, dynamic>{
      'metric': instance.metric,
      'target': instance.target,
      'checkIntervalMinutes': instance.checkIntervalMinutes,
    };

_SelfReportConfig _$SelfReportConfigFromJson(Map<String, dynamic> json) =>
    _SelfReportConfig(
      cooldownSeconds: (json['cooldownSeconds'] as num?)?.toInt() ?? 0,
      trustWeight: (json['trustWeight'] as num?)?.toDouble() ?? 0.5,
      prompt: json['prompt'] as String,
      targetCount: (json['targetCount'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$SelfReportConfigToJson(_SelfReportConfig instance) =>
    <String, dynamic>{
      'cooldownSeconds': instance.cooldownSeconds,
      'trustWeight': instance.trustWeight,
      'prompt': instance.prompt,
      'targetCount': instance.targetCount,
    };

_AiValidationConfig _$AiValidationConfigFromJson(Map<String, dynamic> json) =>
    _AiValidationConfig(
      systemPrompt: json['systemPrompt'] as String,
      minTextLength: (json['minTextLength'] as num?)?.toInt() ?? 10,
      expectedItemCount: (json['expectedItemCount'] as num?)?.toInt(),
      askFollowUp: json['askFollowUp'] as bool? ?? false,
    );

Map<String, dynamic> _$AiValidationConfigToJson(_AiValidationConfig instance) =>
    <String, dynamic>{
      'systemPrompt': instance.systemPrompt,
      'minTextLength': instance.minTextLength,
      'expectedItemCount': instance.expectedItemCount,
      'askFollowUp': instance.askFollowUp,
    };

PassiveVerification _$PassiveVerificationFromJson(Map<String, dynamic> json) =>
    PassiveVerification(
      level: $enumDecode(_$VerificationLevelEnumMap, json['level']),
      checkpoints:
          (json['checkpoints'] as List<dynamic>?)
              ?.map(
                (e) => SessionCheckpoint.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      duration: (json['duration'] as num).toInt(),
      maxBgSeconds: (json['maxBgSeconds'] as num?)?.toInt(),
      maxBgExits: (json['maxBgExits'] as num?)?.toInt(),
      hasAudio: json['hasAudio'] as bool? ?? false,
      sensorConfig: json['sensorConfig'] == null
          ? null
          : SensorConfig.fromJson(json['sensorConfig'] as Map<String, dynamic>),
      selfReportConfig: json['selfReportConfig'] == null
          ? null
          : SelfReportConfig.fromJson(
              json['selfReportConfig'] as Map<String, dynamic>,
            ),
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$PassiveVerificationToJson(
  PassiveVerification instance,
) => <String, dynamic>{
  'level': _$VerificationLevelEnumMap[instance.level]!,
  'checkpoints': instance.checkpoints.map((e) => e.toJson()).toList(),
  'duration': instance.duration,
  'maxBgSeconds': instance.maxBgSeconds,
  'maxBgExits': instance.maxBgExits,
  'hasAudio': instance.hasAudio,
  'sensorConfig': instance.sensorConfig?.toJson(),
  'selfReportConfig': instance.selfReportConfig?.toJson(),
  'type': instance.$type,
};

const _$VerificationLevelEnumMap = {
  VerificationLevel.basic: 'basic',
  VerificationLevel.enhanced: 'enhanced',
  VerificationLevel.strict: 'strict',
};

CameraVerification _$CameraVerificationFromJson(Map<String, dynamic> json) =>
    CameraVerification(
      level: $enumDecode(_$VerificationLevelEnumMap, json['level']),
      checkpoints:
          (json['checkpoints'] as List<dynamic>?)
              ?.map(
                (e) => SessionCheckpoint.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      holdDuration: (json['holdDuration'] as num).toInt(),
      maxRetries: (json['maxRetries'] as num?)?.toInt() ?? 3,
      useFrontCamera: json['useFrontCamera'] as bool? ?? true,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$CameraVerificationToJson(CameraVerification instance) =>
    <String, dynamic>{
      'level': _$VerificationLevelEnumMap[instance.level]!,
      'checkpoints': instance.checkpoints.map((e) => e.toJson()).toList(),
      'holdDuration': instance.holdDuration,
      'maxRetries': instance.maxRetries,
      'useFrontCamera': instance.useFrontCamera,
      'type': instance.$type,
    };

InteractionVerification _$InteractionVerificationFromJson(
  Map<String, dynamic> json,
) => InteractionVerification(
  level: $enumDecode(_$VerificationLevelEnumMap, json['level']),
  checkpoints:
      (json['checkpoints'] as List<dynamic>?)
          ?.map((e) => SessionCheckpoint.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  timerDuration: (json['timerDuration'] as num?)?.toInt(),
  trackAppFocus: json['trackAppFocus'] as bool? ?? false,
  aiConfig: json['aiConfig'] == null
      ? null
      : AiValidationConfig.fromJson(json['aiConfig'] as Map<String, dynamic>),
  requiresMedia: json['requiresMedia'] as bool? ?? false,
  $type: json['type'] as String?,
);

Map<String, dynamic> _$InteractionVerificationToJson(
  InteractionVerification instance,
) => <String, dynamic>{
  'level': _$VerificationLevelEnumMap[instance.level]!,
  'checkpoints': instance.checkpoints.map((e) => e.toJson()).toList(),
  'timerDuration': instance.timerDuration,
  'trackAppFocus': instance.trackAppFocus,
  'aiConfig': instance.aiConfig?.toJson(),
  'requiresMedia': instance.requiresMedia,
  'type': instance.$type,
};

HybridVerification _$HybridVerificationFromJson(
  Map<String, dynamic> json,
) => HybridVerification(
  level: $enumDecode(_$VerificationLevelEnumMap, json['level']),
  checkpoints:
      (json['checkpoints'] as List<dynamic>?)
          ?.map((e) => SessionCheckpoint.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  duration: (json['duration'] as num).toInt(),
  maxBgSeconds: (json['maxBgSeconds'] as num?)?.toInt(),
  maxBgExits: (json['maxBgExits'] as num?)?.toInt(),
  aiConfig: json['aiConfig'] == null
      ? null
      : AiValidationConfig.fromJson(json['aiConfig'] as Map<String, dynamic>),
  includesCamera: json['includesCamera'] as bool? ?? false,
  $type: json['type'] as String?,
);

Map<String, dynamic> _$HybridVerificationToJson(HybridVerification instance) =>
    <String, dynamic>{
      'level': _$VerificationLevelEnumMap[instance.level]!,
      'checkpoints': instance.checkpoints.map((e) => e.toJson()).toList(),
      'duration': instance.duration,
      'maxBgSeconds': instance.maxBgSeconds,
      'maxBgExits': instance.maxBgExits,
      'aiConfig': instance.aiConfig?.toJson(),
      'includesCamera': instance.includesCamera,
      'type': instance.$type,
    };

_Task _$TaskFromJson(Map<String, dynamic> json) => _Task(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  category: $enumDecode(_$TaskCategoryEnumMap, json['category']),
  rewardCoins: (json['rewardCoins'] as num).toInt(),
  rewardExp: (json['rewardExp'] as num).toInt(),
  verification: Verification.fromJson(
    json['verification'] as Map<String, dynamic>,
  ),
  frequency:
      $enumDecodeNullable(_$TaskFrequencyEnumMap, json['frequency']) ??
      TaskFrequency.daily,
  icon: json['icon'] as String?,
  habitTarget: (json['habitTarget'] as num?)?.toInt(),
);

Map<String, dynamic> _$TaskToJson(_Task instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'category': _$TaskCategoryEnumMap[instance.category]!,
  'rewardCoins': instance.rewardCoins,
  'rewardExp': instance.rewardExp,
  'verification': instance.verification.toJson(),
  'frequency': _$TaskFrequencyEnumMap[instance.frequency]!,
  'icon': instance.icon,
  'habitTarget': instance.habitTarget,
};

const _$TaskCategoryEnumMap = {
  TaskCategory.focus: 'focus',
  TaskCategory.communication: 'communication',
  TaskCategory.creativity: 'creativity',
  TaskCategory.health: 'health',
  TaskCategory.family: 'family',
};

const _$TaskFrequencyEnumMap = {
  TaskFrequency.daily: 'daily',
  TaskFrequency.weekly: 'weekly',
  TaskFrequency.epic: 'epic',
  TaskFrequency.habit: 'habit',
};

_TaskProgress _$TaskProgressFromJson(Map<String, dynamic> json) =>
    _TaskProgress(
      taskId: json['taskId'] as String,
      completed: json['completed'] as bool? ?? false,
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
      lastDoneDate: json['lastDoneDate'] as String?,
      checkpointAnswers:
          (json['checkpointAnswers'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const {},
    );

Map<String, dynamic> _$TaskProgressToJson(_TaskProgress instance) =>
    <String, dynamic>{
      'taskId': instance.taskId,
      'completed': instance.completed,
      'completedAt': instance.completedAt?.toIso8601String(),
      'currentStreak': instance.currentStreak,
      'lastDoneDate': instance.lastDoneDate,
      'checkpointAnswers': instance.checkpointAnswers,
    };
