import 'package:flutter/material.dart';
import '../../../../../constants/app_sizes.dart';
import '../../../../../constants/app_theme.dart';
import '../../../../../localization/string_hardcoded.dart';
import '../../../domain/task.dart';

class SessionTimerView extends StatelessWidget {
  final double progress;
  final int? secondsRemaining;
  final bool isPaused;
  final Verification verification;
  const SessionTimerView({
    super.key,
    required this.progress,
    this.secondsRemaining,
    required this.isPaused,
    required this.verification,
  });

  @override
  Widget build(BuildContext context) {
    final minutes = (secondsRemaining ?? 0) ~/ 60;
    final seconds = (secondsRemaining ?? 0) % 60;
    final timeStr =
        '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 200,
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 200,
                  height: 200,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 8,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                    valueColor:
                        const AlwaysStoppedAnimation(AppColors.primary),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(timeStr,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.w300,
                            fontFeatures: [FontFeature.tabularFigures()])),
                    if (isPaused)
                      Text('ПАУЗА'.hardcoded,
                          style: TextStyle(
                              color: AppColors.orange400,
                              fontSize: 14,
                              fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          gapH32,
          Text(
            _hint(),
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.purple300, fontSize: 14),
          ),
        ],
      ),
    );
  }

  String _hint() {
    return switch (verification) {
      CameraVerification() => 'Камера отслеживает позу'.hardcoded,
      PassiveVerification() => 'Оставайся в приложении'.hardcoded,
      HybridVerification() => 'Оставайся в приложении'.hardcoded,
      InteractionVerification() => 'Следуй инструкциям'.hardcoded,
    };
  }
}
