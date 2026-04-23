import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/auth/application/auth_providers.dart';
import '../features/health/application/health_permission_controller.dart';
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
  // 1. Onboarding — safe AsyncValue read, no requireValue.
  final onboardingAsync = ref.watch(onboardingRepositoryProvider);
  if (onboardingAsync.isLoading) return AppPhase.loading;
  if (onboardingAsync.hasError) return AppPhase.error;
  if (!onboardingAsync.requireValue.isOnboardingComplete()) {
    return AppPhase.intro;
  }

  // 2. Auth
  final authAsync = ref.watch(authStateChangesProvider);
  if (authAsync.isLoading) return AppPhase.loading;
  if (authAsync.hasError) return AppPhase.error;
  if (authAsync.valueOrNull == null) return AppPhase.unauthenticated;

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

  // 6. Health permission
  final hasAskedHealth = ref.watch(healthPermissionControllerProvider);
  if (!hasAskedHealth) return AppPhase.healthPermission;

  return AppPhase.ready;
}
