// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HabitProgress _$HabitProgressFromJson(Map<String, dynamic> json) =>
    _HabitProgress(
      taskId: json['taskId'] as String,
      title: json['title'] as String,
      icon: json['icon'] as String?,
      category: $enumDecode(_$TaskCategoryEnumMap, json['category']),
      status:
          $enumDecodeNullable(_$HabitStatusEnumMap, json['status']) ??
          HabitStatus.active,
      currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
      bestStreak: (json['bestStreak'] as num?)?.toInt() ?? 0,
      target: (json['target'] as num).toInt(),
      completedDays: (json['completedDays'] as num?)?.toInt() ?? 0,
      lastDoneDate: json['lastDoneDate'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$HabitProgressToJson(_HabitProgress instance) =>
    <String, dynamic>{
      'taskId': instance.taskId,
      'title': instance.title,
      'icon': instance.icon,
      'category': _$TaskCategoryEnumMap[instance.category]!,
      'status': _$HabitStatusEnumMap[instance.status]!,
      'currentStreak': instance.currentStreak,
      'bestStreak': instance.bestStreak,
      'target': instance.target,
      'completedDays': instance.completedDays,
      'lastDoneDate': instance.lastDoneDate,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

const _$TaskCategoryEnumMap = {
  TaskCategory.focus: 'focus',
  TaskCategory.communication: 'communication',
  TaskCategory.creativity: 'creativity',
  TaskCategory.health: 'health',
  TaskCategory.family: 'family',
};

const _$HabitStatusEnumMap = {
  HabitStatus.active: 'active',
  HabitStatus.completed: 'completed',
};
