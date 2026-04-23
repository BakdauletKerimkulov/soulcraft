// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personality_type.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PersonalityType _$PersonalityTypeFromJson(Map<String, dynamic> json) =>
    _PersonalityType(
      code: json['code'] as String,
      variant: json['variant'] as String,
      fullCode: json['fullCode'] as String,
      nameEn: json['nameEn'] as String,
      nameRu: json['nameRu'] as String,
      group: json['group'] as String,
      groupRu: json['groupRu'] as String,
      descriptionRu: json['descriptionRu'] as String,
      emoji: json['emoji'] as String? ?? '',
      percentages:
          (json['percentages'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ) ??
          const {},
    );

Map<String, dynamic> _$PersonalityTypeToJson(_PersonalityType instance) =>
    <String, dynamic>{
      'code': instance.code,
      'variant': instance.variant,
      'fullCode': instance.fullCode,
      'nameEn': instance.nameEn,
      'nameRu': instance.nameRu,
      'group': instance.group,
      'groupRu': instance.groupRu,
      'descriptionRu': instance.descriptionRu,
      'emoji': instance.emoji,
      'percentages': instance.percentages,
    };
