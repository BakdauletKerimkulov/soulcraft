import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../common_widgets/dialogs.dart';
import '../../../localization/string_hardcoded.dart';
import 'member_card.dart';

class MembersTab extends StatelessWidget {
  const MembersTab({super.key});

  static const _members = [
    ('Александр', 'Лидер', 12, 1250, true),
    ('Мария', 'Заместитель', 10, 980, true),
    ('Иван', 'Участник', 8, 750, false),
    ('Елена', 'Участник', 9, 820, true),
    ('Дмитрий', 'Участник', 7, 640, false),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 100),
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: Sizes.p8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton.icon(
                onPressed: () =>
                    showSnack(context, 'Приглашение скопировано'.hardcoded),
                icon: const Icon(Icons.add,
                    size: 16, color: AppColors.purple300),
                label: Text('Пригласить'.hardcoded,
                    style: const TextStyle(color: AppColors.purple300)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                      color: AppColors.primary.withValues(alpha: 0.3)),
                ),
              ),
            ],
          ),
        ),
        ..._members.map((m) => MemberCard(
              name: m.$1,
              role: m.$2,
              level: m.$3,
              contribution: m.$4,
              isOnline: m.$5,
            )),
      ],
    );
  }
}
