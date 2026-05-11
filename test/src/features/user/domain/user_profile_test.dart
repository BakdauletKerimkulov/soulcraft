import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/character/domain/character_model.dart';
import 'package:soulcraft/src/features/user/domain/user_profile.dart';

void main() {
  group('UserProfile.isOnboarded', () {
    test('false when testPassed=false and no character', () {
      const profile = UserProfile(uid: 'u1');
      expect(profile.isOnboarded, false);
    });

    test('false when testPassed=true but no character', () {
      const profile = UserProfile(uid: 'u1', testPassed: true);
      expect(profile.isOnboarded, false);
    });

    test('false when has character but testPassed=false', () {
      const profile = UserProfile(
        uid: 'u1',
        character: Character(name: 'Hero'),
      );
      expect(profile.isOnboarded, false);
    });

    test('true when testPassed=true and has character', () {
      const profile = UserProfile(
        uid: 'u1',
        testPassed: true,
        character: Character(name: 'Hero'),
      );
      expect(profile.isOnboarded, true);
    });
  });

  group('UserProfile.hasCharacter', () {
    test('false when character is null', () {
      const profile = UserProfile(uid: 'u1');
      expect(profile.hasCharacter, false);
    });

    test('true when character is set', () {
      const profile = UserProfile(
        uid: 'u1',
        character: Character(name: 'Hero'),
      );
      expect(profile.hasCharacter, true);
    });
  });

  group('UserProfile defaults', () {
    test('default values', () {
      const profile = UserProfile(uid: 'u1');
      expect(profile.email, isNull);
      expect(profile.displayName, isNull);
      expect(profile.photoUrl, isNull);
      expect(profile.testPassed, false);
      expect(profile.character, isNull);
      expect(profile.trustScore.score, 0.5);
      expect(profile.settings.dailyNotifications, true);
      expect(profile.settings.clanNotifications, true);
      expect(profile.settings.achievementNotifications, false);
      expect(profile.clanId, isNull);
    });
  });

  group('UserSettings', () {
    test('defaults', () {
      const settings = UserSettings();
      expect(settings.dailyNotifications, true);
      expect(settings.clanNotifications, true);
      expect(settings.achievementNotifications, false);
    });

    test('fromJson/toJson round-trip', () {
      const settings = UserSettings(
        dailyNotifications: false,
        achievementNotifications: true,
      );
      final json = settings.toJson();
      final parsed = UserSettings.fromJson(json);
      expect(parsed.dailyNotifications, false);
      expect(parsed.achievementNotifications, true);
    });
  });
}
