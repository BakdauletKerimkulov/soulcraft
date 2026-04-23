import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_theme.dart';
import 'app_phase.dart';

/// Neutral screen shown during [AppPhase.loading] and [AppPhase.error].
class PhaseGateScreen extends ConsumerWidget {
  const PhaseGateScreen.loading({super.key}) : _isError = false;
  const PhaseGateScreen.error({super.key}) : _isError = true;

  final bool _isError;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: _isError
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_off, color: Colors.white70, size: 48),
                  const SizedBox(height: 16),
                  const Text(
                    'Не удалось подключиться',
                    style: TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => ref.invalidate(appPhaseProvider),
                    child: const Text('Повторить'),
                  ),
                ],
              )
            : const CircularProgressIndicator(color: AppColors.primary),
      ),
    );
  }
}
