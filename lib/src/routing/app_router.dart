import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../common_widgets/bottom_nav.dart';
import '../constants/app_theme.dart';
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
import '../core/logging/app_logger.dart';
import 'app_phase.dart';

part 'app_router.g.dart';

/// Route path constants.
abstract final class AppRoute {
  static const home = '/';
  static const signIn = '/sign-in';
  static const healthPermission = '/health-permission';
  static const onboarding = '/onboarding';
  static const test = '/test';
  static const testResults = '/test/results';
  static const pickFocus = '/test/pick-focus';
  static const characterCreation = '/character-creation';
  static const tasks = '/tasks';
  static const taskSession = '/tasks/session';
  static const taskCamera = '/tasks/camera';
  static const shop = '/shop';
  static const clan = '/clan';
  static const character = '/character';
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final log = AppLogger('AppRouter');

  final phase = ValueNotifier<AppPhase>(ref.read(appPhaseProvider));
  ref.listen<AppPhase>(appPhaseProvider, (prev, next) {
    if (prev == next) return;
    log.fine('Phase changed: $prev → $next');
    phase.value = next;
  });
  ref.onDispose(phase.dispose);

  final router = GoRouter(
    initialLocation: AppRoute.home,
    debugLogDiagnostics: kDebugMode,
    refreshListenable: phase,
    redirect: (ctx, state) => _redirect(phase.value, state.matchedLocation),
    routes: _routes(),
    errorBuilder: (_, state) => _NotFoundScreen(uri: state.uri.toString()),
  );

  ref.onDispose(router.dispose);
  return router;
}

// ── Phase guards ──

String? _redirect(AppPhase phase, String loc) {
  return switch (phase) {
    AppPhase.intro => _ifNotAt(loc, AppRoute.onboarding),
    // loading/error: return null — AppStartupWidget handles these.
    AppPhase.loading || AppPhase.error => null,
    AppPhase.unauthenticated => _ifNotAt(loc, AppRoute.signIn),
    AppPhase.test => _ifNotStartingWith(loc, AppRoute.test),
    AppPhase.characterCreation => _ifNotAt(loc, AppRoute.characterCreation),
    AppPhase.healthPermission => _ifNotAt(loc, AppRoute.healthPermission),
    AppPhase.ready => _awayFromOnboarding(loc),
  };
}

String? _ifNotAt(String loc, String target) =>
    loc == target ? null : target;

String? _ifNotStartingWith(String loc, String prefix) =>
    loc.startsWith(prefix) ? null : prefix;

String? _awayFromOnboarding(String loc) {
  const blocked = [
    AppRoute.signIn,
    AppRoute.onboarding,
    AppRoute.characterCreation,
    AppRoute.healthPermission,
  ];
  if (blocked.contains(loc)) return AppRoute.home;
  if (loc.startsWith(AppRoute.test)) return AppRoute.home;
  return null;
}

// ── Routes ──

List<RouteBase> _routes() => [
      GoRoute(
        path: AppRoute.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoute.signIn,
        builder: (_, __) => const SignInScreen(),
      ),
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
      GoRoute(
        path: AppRoute.characterCreation,
        builder: (_, __) => const CharacterCreationScreen(),
      ),
      GoRoute(
        path: AppRoute.healthPermission,
        builder: (_, __) => const HealthPermissionScreen(),
      ),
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
                  // Type-safe extra guard.
                  redirect: (_, state) =>
                      state.extra is Task ? null : AppRoute.tasks,
                  builder: (_, state) =>
                      TaskSessionScreen(task: state.extra! as Task),
                ),
                GoRoute(
                  path: 'camera',
                  redirect: (_, state) =>
                      state.extra is CameraSessionArgs
                          ? null
                          : AppRoute.tasks,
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
    ];

class _NotFoundScreen extends StatelessWidget {
  const _NotFoundScreen({required this.uri});
  final String uri;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.white70),
              const SizedBox(height: 12),
              Text(
                'Страница не найдена: $uri',
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pushReplacementNamed('/'),
                child: const Text('На главную'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
