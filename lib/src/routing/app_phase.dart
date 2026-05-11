import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/auth/application/auth_providers.dart';
import '../features/health/application/health_permission_controller.dart';
import '../features/health/data/health_permission_repository.dart';
import '../features/onboarding/data/onboarding_repository.dart';
import '../features/user/application/user_doc_sync_service.dart';

part 'app_phase.g.dart';

enum AppPhase {
  intro,
  loading,
  unauthenticated,
  test,
  characterCreation,
  healthPermission,
  ready,
  error,
}

@Riverpod(keepAlive: true)
AppPhase appPhase(Ref ref) {
  // 1. Onboarding — check alongside auth so we can skip intro for
  //    already-authenticated users (web localStorage may be lost on
  //    port change, but Firebase Auth persists in indexedDB).
  final onboardingAsync = ref.watch(onboardingRepositoryProvider);
  if (onboardingAsync.isLoading) return AppPhase.loading;
  if (onboardingAsync.hasError) return AppPhase.error;

  // 2. Auth
  final authAsync = ref.watch(authStateChangesProvider);
  if (authAsync.isLoading) return AppPhase.loading;
  if (authAsync.hasError) return AppPhase.error;

  final isLoggedIn = authAsync.valueOrNull != null;

  // Show intro only if onboarding not complete AND user is not logged in.
  if (!onboardingAsync.requireValue.isOnboardingComplete() && !isLoggedIn) {
    return AppPhase.intro;
  }

  if (!isLoggedIn) return AppPhase.unauthenticated;

  // 3. User profile
  final profileAsync = ref.watch(userDocProvider);
  if (profileAsync.isLoading) return AppPhase.loading;
  if (profileAsync.hasError) return AppPhase.error;

  final profile = profileAsync.valueOrNull;
  if (profile == null) return AppPhase.loading;

  // 4. Test
  if (!profile.testPassed) return AppPhase.test;

  // 5. Character
  if (!profile.hasCharacter) return AppPhase.characterCreation;

  // 6. Health permission — wait for SharedPreferences before deciding
  final healthRepoAsync = ref.watch(healthPermissionRepositoryProvider);
  if (healthRepoAsync.isLoading) return AppPhase.loading;
  final healthGranted = ref.watch(healthPermissionControllerProvider);
  if (!healthGranted) return AppPhase.healthPermission;

  return AppPhase.ready;
}
