import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:soulcraft/src/features/onboarding/data/onboarding_repository.dart';

void main() {
  group('OnboardingRepository', () {
    late OnboardingRepository repo;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      repo = OnboardingRepository(prefs);
    });

    test('initially not complete', () {
      expect(repo.isOnboardingComplete(), false);
    });

    test('setOnboardingComplete marks as done', () async {
      await repo.setOnboardingComplete();
      expect(repo.isOnboardingComplete(), true);
    });

    test('persists across instances', () async {
      await repo.setOnboardingComplete();
      final prefs = await SharedPreferences.getInstance();
      final repo2 = OnboardingRepository(prefs);
      expect(repo2.isOnboardingComplete(), true);
    });
  });
}
