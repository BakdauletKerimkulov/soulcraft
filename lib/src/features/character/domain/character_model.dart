import 'package:freezed_annotation/freezed_annotation.dart';

import 'gender.dart';
import 'hero_type.dart';

part 'character_model.freezed.dart';
part 'character_model.g.dart';

@freezed
abstract class Stats with _$Stats {
  const factory Stats({
    @Default(10) int focus,
    @Default(10) int communication,
    @Default(10) int creativity,
    @Default(10) int physical,
    @Default(10) int family,
  }) = _Stats;

  factory Stats.fromJson(Map<String, dynamic> json) => _$StatsFromJson(json);
}

@freezed
abstract class Character with _$Character {
  const Character._();

  const factory Character({
    required String name,
    @Default(Gender.male) Gender gender,
    @Default(HeroType.warrior) HeroType heroType,
    @Default('light') String skinTone,
    @Default(1) int level,
    @Default(0) int exp,
    @Default(100) int coins,
    @Default(0) int premiumCoins,
    @Default(false) bool isPremium,
    String? equippedSkin,
    @Default(Stats()) Stats stats,
    String? memberSince,
    String? personalityCode,
    Map<String, double>? traitPercentages,
    String? focusAspect,
  }) = _Character;

  factory Character.fromJson(Map<String, dynamic> json) =>
      _$CharacterFromJson(json);

  String get memberSinceOrNow =>
      memberSince ?? _formatMonthYear(DateTime.now());

  static String _formatMonthYear(DateTime d) {
    const months = [
      'Январь',
      'Февраль',
      'Март',
      'Апрель',
      'Май',
      'Июнь',
      'Июль',
      'Август',
      'Сентябрь',
      'Октябрь',
      'Ноябрь',
      'Декабрь',
    ];
    return '${months[d.month - 1]} ${d.year}';
  }

  String get heroTitle => heroType.title;

  String get avatarEmoji => gender == Gender.female ? '🧙‍♀️' : '🧙‍♂️';

  int get expToNext => level * 100;
  double get expProgress => (exp / expToNext).clamp(0.0, 1.0);
}
