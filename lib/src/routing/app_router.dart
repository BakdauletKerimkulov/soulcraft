import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../common_widgets/bottom_nav.dart';
import '../features/auth/presentation/sign_in_screen.dart';
import '../features/character/presentation/character_creation_screen.dart';
import '../features/character/presentation/character_screen.dart';
import '../features/chat/presentation/chat_screen.dart';
import '../features/clan/presentation/clan_screen.dart';
import '../features/health/presentation/health_permission_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/personality_test/presentation/personality_test_screen.dart';
import '../features/personality_test/presentation/pick_focus_screen.dart';
import '../features/personality_test/presentation/test_results_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/shop/presentation/shop_screen.dart';
import '../features/subscription/presentation/subscription_screen.dart';
import '../features/tasks/features/camera/presentation/camera_session_screen.dart';
import '../features/tasks/domain/task.dart';
import '../features/tasks/presentation/tasks_screen.dart';
import '../features/tasks/features/session/presentation/task_session_screen.dart';
import 'app_phase.dart';
import 'phase_gate_screen.dart';

part 'app_router.g.dart';

/// Route path constants — no magic strings at call sites.
abstract final class AppRoute {
  static const home = '/';
  static const signIn = '/sign-in';
  static const healthPermission = '/health-permission';
  static const onboarding = '/onboarding';
  static const test = '/test';
  static const characterCreation = '/character-creation';
  static const tasks = '/tasks';
  static const shop = '/shop';
  static const clan = '/clan';
  static const character = '/character';
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  // Mirror Riverpod phase into a ValueNotifier that GoRouter reads
  // synchronously — eliminates the race between ref.listen and ref.read.
  final phaseListenable = ValueNotifier<AppPhase>(ref.read(appPhaseProvider));
  ref.listen<AppPhase>(appPhaseProvider, (_, next) {
    phaseListenable.value = next;
  });
  ref.onDispose(phaseListenable.dispose);

  final router = GoRouter(
    initialLocation: AppRoute.home,
    debugLogDiagnostics: kDebugMode,
    refreshListenable: phaseListenable,
    redirect: (ctx, state) {
      final phase = phaseListenable.value;
      final loc = state.matchedLocation;

      return switch (phase) {
        AppPhase.intro => _guardIntro(loc),
        AppPhase.loading => _guardLoading(loc),
        AppPhase.error => _guardError(loc),
        AppPhase.unauthenticated => _guardUnauthenticated(loc),
        AppPhase.test => _guardTest(loc),
        AppPhase.characterCreation => _guardCharacterCreation(loc),
        AppPhase.healthPermission => _guardHealthPermission(loc),
        AppPhase.ready => _guardReady(loc),
      };
    },
    routes: [
      // Phase-gate screens
      GoRoute(
        path: '/__loading',
        builder: (_, __) => const PhaseGateScreen.loading(),
      ),
      GoRoute(
        path: '/__error',
        builder: (_, __) => const PhaseGateScreen.error(),
      ),

      // Intro (onboarding slides)
      GoRoute(
        path: AppRoute.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),

      // Auth
      GoRoute(
        path: AppRoute.signIn,
        builder: (_, __) => const SignInScreen(),
      ),

      // Personality test flow
      GoRoute(
        path: AppRoute.test,
        builder: (_, __) => const PersonalityTestScreen(),
        routes: [
          GoRoute(
            path: 'results',
            builder: (_, __) => const TestResultsScreen(),
          ),
          GoRoute(
            path: 'pick-focus',
            builder: (_, __) => const PickFocusScreen(),
          ),
        ],
      ),

      // Character creation
      GoRoute(
        path: AppRoute.characterCreation,
        builder: (_, __) => const CharacterCreationScreen(),
      ),

      // Health permission
      GoRoute(
        path: AppRoute.healthPermission,
        builder: (_, __) => const HealthPermissionScreen(),
      ),

      // Main app — StatefulShellRoute preserves per-tab state.
      StatefulShellRoute.indexedStack(
        builder: (ctx, state, navShell) =>
            AppShell(navigationShell: navShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoute.home,
              pageBuilder: (_, __) =>
                  const NoTransitionPage(child: HomeScreen()),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoute.tasks,
              pageBuilder: (_, __) =>
                  const NoTransitionPage(child: TasksScreen()),
              routes: [
                GoRoute(
                  path: 'session',
                  redirect: (_, state) =>
                      state.extra == null ? AppRoute.tasks : null,
                  builder: (_, state) =>
                      TaskSessionScreen(task: state.extra! as Task),
                ),
                GoRoute(
                  path: 'camera',
                  redirect: (_, state) =>
                      state.extra == null ? AppRoute.tasks : null,
                  builder: (_, state) {
                    final args = state.extra! as CameraSessionArgs;
                    return CameraSessionScreen(
                      taskTitle: args.taskTitle,
                      holdSeconds: args.holdSeconds,
                      threshold: args.threshold,
                    );
                  },
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoute.shop,
              pageBuilder: (_, __) =>
                  const NoTransitionPage(child: ShopScreen()),
              routes: [
                GoRoute(
                  path: 'subscription',
                  builder: (_, __) => const SubscriptionScreen(),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoute.clan,
              pageBuilder: (_, __) =>
                  const NoTransitionPage(child: ClanScreen()),
              routes: [
                GoRoute(
                  path: 'chat',
                  builder: (_, __) => const ChatScreen(),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoute.character,
              pageBuilder: (_, __) =>
                  const NoTransitionPage(child: CharacterScreen()),
              routes: [
                GoRoute(
                  path: 'profile',
                  builder: (_, __) => const ProfileScreen(),
                ),
              ],
            ),
          ]),
        ],
      ),
    ],
    errorBuilder: (_, state) => Scaffold(
      body: Center(child: Text('Route not found: ${state.uri}')),
    ),
  );

  ref.onDispose(router.dispose);
  return router;
}

// ── Per-phase guards ──

String? _guardIntro(String loc) =>
    loc == AppRoute.onboarding ? null : AppRoute.onboarding;

String? _guardLoading(String loc) =>
    loc == '/__loading' ? null : '/__loading';

String? _guardError(String loc) =>
    loc == '/__error' ? null : '/__error';

String? _guardUnauthenticated(String loc) =>
    loc == AppRoute.signIn ? null : AppRoute.signIn;

String? _guardTest(String loc) =>
    loc.startsWith(AppRoute.test) ? null : AppRoute.test;

String? _guardCharacterCreation(String loc) =>
    loc == AppRoute.characterCreation ? null : AppRoute.characterCreation;

String? _guardHealthPermission(String loc) =>
    loc == AppRoute.healthPermission ? null : AppRoute.healthPermission;

String? _guardReady(String loc) {
  if (loc == AppRoute.signIn) return AppRoute.home;
  if (loc == AppRoute.onboarding) return AppRoute.home;
  if (loc.startsWith(AppRoute.test)) return AppRoute.home;
  if (loc == AppRoute.characterCreation) return AppRoute.home;
  if (loc == AppRoute.healthPermission) return AppRoute.home;
  if (loc.startsWith('/__')) return AppRoute.home;
  return null;
}
