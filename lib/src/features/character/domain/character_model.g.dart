// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Stats _$StatsFromJson(Map<String, dynamic> json) => _Stats(
  focus: (json['focus'] as num?)?.toInt() ?? 10,
  communication: (json['communication'] as num?)?.toInt() ?? 10,
  creativity: (json['creativity'] as num?)?.toInt() ?? 10,
  physical: (json['physical'] as num?)?.toInt() ?? 10,
  family: (json['family'] as num?)?.toInt() ?? 10,
);

Map<String, dynamic> _$StatsToJson(_Stats instance) => <String, dynamic>{
  'focus': instance.focus,
  'communication': instance.communication,
  'creativity': instance.creativity,
  'physical': instance.physical,
  'family': instance.family,
};

_Character _$CharacterFromJson(Map<String, dynamic> json) => _Character(
  name: json['name'] as String,
  gender: $enumDecodeNullable(_$GenderEnumMap, json['gender']) ?? Gender.male,
  heroType:
      $enumDecodeNullable(_$HeroTypeEnumMap, json['heroType']) ??
      HeroType.warrior,
  skinTone: json['skinTone'] as String? ?? 'light',
  level: (json['level'] as num?)?.toInt() ?? 1,
  exp: (json['exp'] as num?)?.toInt() ?? 0,
  coins: (json['coins'] as num?)?.toInt() ?? 100,
  premiumCoins: (json['premiumCoins'] as num?)?.toInt() ?? 0,
  isPremium: json['isPremium'] as bool? ?? false,
  equippedSkin: json['equippedSkin'] as String?,
  stats: json['stats'] == null
      ? const Stats()
      : Stats.fromJson(json['stats'] as Map<String, dynamic>),
  memberSince: json['memberSince'] as String?,
  personalityCode: json['personalityCode'] as String?,
  traitPercentages: (json['traitPercentages'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, (e as num).toDouble()),
  ),
  focusAspect: json['focusAspect'] as String?,
);

Map<String, dynamic> _$CharacterToJson(_Character instance) =>
    <String, dynamic>{
      'name': instance.name,
      'gender': _$GenderEnumMap[instance.gender]!,
      'heroType': _$HeroTypeEnumMap[instance.heroType]!,
      'skinTone': instance.skinTone,
      'level': instance.level,
      'exp': instance.exp,
      'coins': instance.coins,
      'premiumCoins': instance.premiumCoins,
      'isPremium': instance.isPremium,
      'equippedSkin': instance.equippedSkin,
      'stats': instance.stats.toJson(),
      'memberSince': instance.memberSince,
      'personalityCode': instance.personalityCode,
      'traitPercentages': instance.traitPercentages,
      'focusAspect': instance.focusAspect,
    };

const _$GenderEnumMap = {Gender.male: 'male', Gender.female: 'female'};

const _$HeroTypeEnumMap = {
  HeroType.warrior: 'warrior',
  HeroType.strategist: 'strategist',
  HeroType.healer: 'healer',
  HeroType.explorer: 'explorer',
  HeroType.scholar: 'scholar',
};
