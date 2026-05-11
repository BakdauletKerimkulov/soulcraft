import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/character/domain/character_model.dart';
import 'package:soulcraft/src/features/character/domain/gender.dart';
import 'package:soulcraft/src/features/character/domain/hero_type.dart';

void main() {
  group('Stats', () {
    test('default values are all 10', () {
      const stats = Stats();
      expect(stats.focus, 10);
      expect(stats.communication, 10);
      expect(stats.creativity, 10);
      expect(stats.physical, 10);
      expect(stats.family, 10);
    });

    test('fromJson/toJson round-trip', () {
      const stats = Stats(focus: 15, communication: 20);
      final json = stats.toJson();
      final parsed = Stats.fromJson(json);
      expect(parsed.focus, 15);
      expect(parsed.communication, 20);
      expect(parsed.creativity, 10);
    });
  });

  group('Character', () {
    const char = Character(name: 'TestHero');

    test('defaults', () {
      expect(char.level, 1);
      expect(char.exp, 0);
      expect(char.coins, 100);
      expect(char.premiumCoins, 0);
      expect(char.isPremium, false);
      expect(char.gender, Gender.male);
      expect(char.heroType, HeroType.warrior);
      expect(char.skinTone, 'light');
    });

    test('expToNext = level * 100', () {
      expect(char.expToNext, 100);
      expect(
        const Character(name: 'A', level: 5).expToNext,
        500,
      );
    });

    test('expProgress clamped 0..1', () {
      expect(char.expProgress, 0.0);

      const halfWay = Character(name: 'A', level: 1, exp: 50);
      expect(halfWay.expProgress, 0.5);

      // Over max exp → clamped to 1.0
      const overMax = Character(name: 'A', level: 1, exp: 200);
      expect(overMax.expProgress, 1.0);
    });

    test('heroTitle returns hero type title', () {
      expect(char.heroTitle, 'Воин');
      expect(
        const Character(name: 'A', heroType: HeroType.healer).heroTitle,
        'Целитель',
      );
    });

    test('avatarEmoji depends on gender', () {
      expect(char.avatarEmoji, '🧙‍♂️');
      expect(
        const Character(name: 'A', gender: Gender.female).avatarEmoji,
        '🧙‍♀️',
      );
    });

    test('memberSinceOrNow returns memberSince if set', () {
      const withMember = Character(name: 'A', memberSince: 'Январь 2025');
      expect(withMember.memberSinceOrNow, 'Январь 2025');
    });

    test('memberSinceOrNow returns current month/year if not set', () {
      final now = DateTime.now();
      final result = char.memberSinceOrNow;
      expect(result, contains('${now.year}'));
    });

    test('fromJson/toJson round-trip', () {
      const original = Character(
        name: 'Hero',
        level: 5,
        exp: 300,
        coins: 500,
        heroType: HeroType.strategist,
        gender: Gender.female,
      );
      final json = original.toJson();
      final parsed = Character.fromJson(json);
      expect(parsed.name, 'Hero');
      expect(parsed.level, 5);
      expect(parsed.exp, 300);
      expect(parsed.heroType, HeroType.strategist);
      expect(parsed.gender, Gender.female);
    });
  });
}
