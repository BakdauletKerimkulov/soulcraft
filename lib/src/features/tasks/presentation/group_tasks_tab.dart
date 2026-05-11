import 'package:flutter/material.dart';

import '../../../common_widgets/buttons.dart';
import '../../../common_widgets/dialogs.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';

class GroupTasksTab extends StatelessWidget {
  const GroupTasksTab({super.key});

  // TODO: хардкод
  static const _groupTasks = [
    ('Захват Северных земель', 65, 'Драконы Севера', 500, 12),
    ('Общий марафон: 1000 км', 43, 'Драконы Севера', 300, 8),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 100),
      children: [
        // Info banner
        Container(
          padding: const EdgeInsets.all(Sizes.p16),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A2E),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.blue500.withValues(alpha: 0.25),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.groups, color: AppColors.blue500, size: 18),
                  gapW8,
                  Text(
                    'Помоги своему клану!'.hardcoded,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              gapH4,
              Text(
                'Выполняйте задания вместе и получайте бонусные награды'
                    .hardcoded,
                style: const TextStyle(color: AppColors.slate400, fontSize: 12),
              ),
            ],
          ),
        ),
        gapH8,
        // Group task cards
        ..._groupTasks.map(
          (t) => Padding(
            padding: const EdgeInsets.only(bottom: Sizes.p8),
            child: Container(
              padding: const EdgeInsets.all(Sizes.p16),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              t.$1,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            gapH4,
                            Text(
                              t.$3,
                              style: const TextStyle(
                                color: AppColors.slate400,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '👥 ${t.$5}',
                        style: const TextStyle(
                          color: AppColors.slate400,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  gapH12,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Прогресс'.hardcoded,
                        style: const TextStyle(
                          color: AppColors.slate400,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        '${t.$2}%',
                        style: const TextStyle(
                          color: AppColors.slate400,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  gapH8,
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: t.$2 / 100,
                      minHeight: 6,
                      backgroundColor: Colors.white.withValues(alpha: 0.1),
                      valueColor: const AlwaysStoppedAnimation(
                        AppColors.yellow400,
                      ),
                    ),
                  ),
                  gapH12,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Sizes.p8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.yellow400.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '+${t.$4} 🪙',
                          style: const TextStyle(
                            color: AppColors.yellow400,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      PrimaryButton(
                        expand: false,
                        onPressed: () => showSnack(
                          context,
                          'Вы участвуете в задании'.hardcoded,
                        ),
                        child: Text('Участвовать'.hardcoded),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
