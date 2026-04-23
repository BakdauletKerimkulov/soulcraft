import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../constants/app_theme.dart';
import '../core/logging/app_logger.dart';
import '../features/onboarding/data/onboarding_repository.dart';
import '../features/tasks/data/self_report_repository.dart';
import '../features/user/application/user_doc_sync_service.dart';
import '../localization/string_hardcoded.dart';
import '../utils/shared_preferences_provider.dart';

part 'app_startup.g.dart';

/// Awaits providers that must be resolved before the first UI frame.
///
/// Blocking: SharedPreferences, OnboardingRepository.
/// Fire-and-forget: UserDocSyncService.
/// Deferred: SelfReport purge (post-first-frame, rate-limited 24h).
@Riverpod(keepAlive: true)
Future<void> appStartup(Ref ref) async {
  final log = AppLogger('AppStartup');
  log.info('Starting app initialization');

  ref.onDispose(() {
    ref.invalidate(onboardingRepositoryProvider);
  });

  // Blocking.
  await ref.watch(sharedPreferencesProvider.future);
  await ref.watch(onboardingRepositoryProvider.future);

  // Fire-and-forget — activates auth↔Firestore sync.
  ref.watch(userDocSyncServiceProvider);

  // Deferred purge — post-first-frame, at most once per 24h.
  _schedulePurge(ref);

  log.info('App initialization complete');
}

void _schedulePurge(Ref ref) {
  SchedulerBinding.instance.addPostFrameCallback((_) async {
    final log = AppLogger('SelfReportPurge');
    try {
      final prefs = await ref.read(sharedPreferencesProvider.future);
      const key = 'last_self_report_purge';
      final last = prefs.getInt(key) ?? 0;
      final now = DateTime.now().millisecondsSinceEpoch;
      const dayMs = 24 * 3600 * 1000;

      if (now - last < dayMs) {
        log.fine('Skipping purge — ran within 24h');
        return;
      }

      log.info('Running stale entry purge');
      await ref.read(selfReportRepositoryProvider).purgeStaleEntries();
      await prefs.setInt(key, now);
    } catch (e, st) {
      log.warning('Purge failed (soft)', error: e, stackTrace: st);
    }
  });
}

/// Shows loading/error until [appStartupProvider] resolves.
class AppStartupWidget extends ConsumerWidget {
  const AppStartupWidget({super.key, required this.onLoaded});
  final WidgetBuilder onLoaded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appStartupProvider);
    return state.when(
      data: (_) => onLoaded(context),
      loading: () => const _LoadingScreen(),
      error: (e, _) => _ErrorScreen(
        message: e.toString(),
        onRetry: () => ref.invalidate(appStartupProvider),
      ),
    );
  }
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      ),
    );
  }
}

class _ErrorScreen extends StatelessWidget {
  const _ErrorScreen({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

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
              const Icon(Icons.cloud_off, color: Colors.white70, size: 48),
              const SizedBox(height: 16),
              Text(
                'Не удалось запустить приложение'.hardcoded,
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: onRetry,
                child: Text('Повторить'.hardcoded),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
