import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/shared_preferences_provider.dart';

part 'onboarding_repository.g.dart';

/// Tracks whether the user has seen the intro slides.
/// Uses SharedPreferences — not per-user, just per-device.
class OnboardingRepository {
  OnboardingRepository(this._prefs);

  final SharedPreferences _prefs;
  static const _key = 'onboarding_complete';

  bool isOnboardingComplete() => _prefs.getBool(_key) ?? false;

  Future<void> setOnboardingComplete() => _prefs.setBool(_key, true);
}

@Riverpod(keepAlive: true)
Future<OnboardingRepository> onboardingRepository(Ref ref) async {
  final prefs = await ref.watch(sharedPreferencesProvider.future);
  return OnboardingRepository(prefs);
}
