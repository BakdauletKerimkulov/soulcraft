import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../constants/app_theme.dart';
import '../features/onboarding/data/onboarding_repository.dart';
import '../features/tasks/data/self_report_repository.dart';
import '../features/user/application/user_doc_sync_service.dart';
import '../localization/string_hardcoded.dart';
import '../utils/shared_preferences_provider.dart';

part 'app_startup.g.dart';

/// Awaits all async providers that must be ready before the first frame.
@Riverpod(keepAlive: true)
Future<void> appStartup(Ref ref) async {
  ref.onDispose(() {
    ref.invalidate(onboardingRepositoryProvider);
  });
  // SharedPreferences must be ready before anything else reads it.
  await ref.watch(sharedPreferencesProvider.future);
  await ref.watch(onboardingRepositoryProvider.future);
  // Activate auth↔Firestore sync after async deps are ready.
  ref.watch(userDocSyncServiceProvider);
  // Fire-and-forget cleanup — no need to block the first frame.
  ref.read(selfReportRepositoryProvider).purgeStaleEntries().ignore();
}

/// Wraps the main app widget — shows loading/error until startup completes.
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
