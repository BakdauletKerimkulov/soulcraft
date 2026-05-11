import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/character/domain/hero_type.dart';

void main() {
  group('HeroType.fromPersonalityCode', () {
    test('null → warrior', () {
      expect(HeroType.fromPersonalityCode(null), HeroType.warrior);
    });

    test('code with NT → strategist', () {
      expect(HeroType.fromPersonalityCode('INTJ'), HeroType.strategist);
      expect(HeroType.fromPersonalityCode('ENTJ'), HeroType.strategist);
      expect(HeroType.fromPersonalityCode('INTP'), HeroType.strategist);
      expect(HeroType.fromPersonalityCode('ENTP'), HeroType.strategist);
    });

    test('code with NF → healer', () {
      expect(HeroType.fromPersonalityCode('INFJ'), HeroType.healer);
      expect(HeroType.fromPersonalityCode('ENFP'), HeroType.healer);
    });

    test('E + S → warrior', () {
      expect(HeroType.fromPersonalityCode('ESTJ'), HeroType.warrior);
      expect(HeroType.fromPersonalityCode('ESFJ'), HeroType.warrior);
    });

    test('I+S codes fall through to scholar (SP never adjacent in MBTI)', () {
      // In 4-letter MBTI, S is at index 1 and P at index 3 — never adjacent.
      // So contains('SP') is unreachable for standard codes.
      expect(HeroType.fromPersonalityCode('ISTP'), HeroType.scholar);
      expect(HeroType.fromPersonalityCode('ISFP'), HeroType.scholar);
      expect(HeroType.fromPersonalityCode('ISTJ'), HeroType.scholar);
      expect(HeroType.fromPersonalityCode('ISFJ'), HeroType.scholar);
    });

    test('explorer branch: only reachable with non-standard codes', () {
      // The contains('SP') branch requires SP to be adjacent
      expect(HeroType.fromPersonalityCode('SP'), HeroType.explorer);
    });
  });

  group('HeroType properties', () {
    test('every type has a title', () {
      for (final type in HeroType.values) {
        expect(type.title.isNotEmpty, true);
      }
    });

    test('every type has a description', () {
      for (final type in HeroType.values) {
        expect(type.description.isNotEmpty, true);
      }
    });

    test('every type has 3 strengths', () {
      for (final type in HeroType.values) {
        expect(type.strengths.length, 3);
      }
    });
  });
}
