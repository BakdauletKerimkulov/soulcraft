import 'package:flutter/material.dart';
import '../../../../../constants/app_sizes.dart';
import '../../../../../constants/app_theme.dart';
import '../../../../../localization/string_hardcoded.dart';
import '../../../domain/task.dart';

class SessionCompletedView extends StatelessWidget {
  final Task task;
  const SessionCompletedView({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, color: AppColors.green500, size: 80),
          gapH16,
          Text('Задание выполнено!'.hardcoded,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          gapH12,
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.monetization_on,
                  size: 20, color: AppColors.yellow400),
              gapW4,
              Text('+${task.rewardCoins}',
                  style: const TextStyle(
                      color: AppColors.yellow200,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              gapW16,
              const Icon(Icons.emoji_events,
                  size: 20, color: AppColors.purple400),
              gapW4,
              Text('+${task.rewardExp} XP',
                  style: const TextStyle(
                      color: AppColors.purple300,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}

class SessionFailedView extends StatelessWidget {
  const SessionFailedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('😔', style: TextStyle(fontSize: 64)),
          gapH16,
          Text('Задание провалено'.hardcoded,
              style: const TextStyle(
                  color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          gapH8,
          Text('Ты вышел из приложения слишком много раз'.hardcoded,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.purple300, fontSize: 15)),
          gapH24,
          Text('Попробуй в следующий раз — у тебя получится!'.hardcoded,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.purple200, fontSize: 13)),
        ],
      ),
    );
  }
}
