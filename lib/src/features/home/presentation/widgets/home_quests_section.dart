import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../constants/app_sizes.dart';
import '../../../../constants/app_theme.dart';
import '../../../../localization/string_hardcoded.dart';
import '../../../tasks/domain/task.dart';
import 'home_quest_card.dart';

class HomeQuestsSection extends StatelessWidget {
  const HomeQuestsSection({
    super.key,
    required this.quests,
    required this.onStartTask,
  });

  final List<Task> quests;
  final void Function(Task task) onStartTask;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Active Quests'.hardcoded,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () => context.go('/tasks'),
                child: Row(
                  children: [
                    Text(
                      'See all'.hardcoded,
                      style: const TextStyle(
                        color: AppColors.purple400,
                        fontSize: 14,
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right,
                      color: AppColors.purple400,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        gapH12,
        ...quests.map(
          (t) => Padding(
            padding: const EdgeInsets.only(
              left: Sizes.p16,
              right: Sizes.p16,
              bottom: Sizes.p8,
            ),
            child: HomeQuestCard(
              task: t,
              onStart: () => onStartTask(t),
            ),
          ),
        ),
      ],
    );
  }
}
