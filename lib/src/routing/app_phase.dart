import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/auth/application/auth_providers.dart';
import '../features/health/application/health_permission_controller.dart';
import '../features/onboarding/data/onboarding_repository.dart';
import '../features/user/application/user_doc_sync_service.dart';

part 'app_phase.g.dart';

enum AppPhase {
  /// Very first launch — user hasn't seen the intro slides yet.
  intro,

  /// Streams still loading (auth or user document).
  loading,

  /// Intro seen, but not signed in.
  unauthenticated,

  /// Signed in, personality test not yet passed.
  test,

  /// Test passed, character not yet created.
  characterCreation,

  /// Character exists, health permission not yet requested.
  healthPermission,

  /// Fully initialized. Main app.
  ready,

  /// Unrecoverable error (Firestore unreachable, etc.).
  error,
}

@Riverpod(keepAlive: true)
AppPhase appPhase(Ref ref) {
  // 1. Intro — safe to use .requireValue because appStartupProvider
  //    guarantees onboardingRepositoryProvider is resolved before this runs.
  final onboardingRepo = ref.watch(onboardingRepositoryProvider).requireValue;
  if (!onboardingRepo.isOnboardingComplete()) return AppPhase.intro;

  // 2. Auth
  final authAsync = ref.watch(authStateChangesProvider);
  if (authAsync.isLoading) return AppPhase.loading;
  if (authAsync.hasError) return AppPhase.error;

  final isLoggedIn = authAsync.valueOrNull != null;
  if (!isLoggedIn) return AppPhase.unauthenticated;

  // 3. User document (testPassed + character) from Firestore stream.
  final userDocAsync = ref.watch(userDocProvider);
  if (userDocAsync.isLoading) return AppPhase.loading;
  if (userDocAsync.hasError) return AppPhase.error;

  final profile = userDocAsync.valueOrNull;
  // Document may not exist yet (trigger hasn't fired or propagated).
  if (profile == null) return AppPhase.loading;

  // 4. Test
  if (!profile.testPassed) return AppPhase.test;

  // 5. Character
  if (profile.character == null) return AppPhase.characterCreation;

  // 6. Health permission
  final hasAskedHealth = ref.watch(healthPermissionControllerProvider);
  if (!hasAskedHealth) return AppPhase.healthPermission;

  // 7. Ready
  return AppPhase.ready;
}
