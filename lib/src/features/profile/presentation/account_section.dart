import 'package:flutter/material.dart';

import '../../../common_widgets/glass_card.dart';
import '../../../localization/string_hardcoded.dart';
import 'section_title.dart';
import 'settings_row.dart';

class AccountSection extends StatelessWidget {
  final bool isPremium;
  final VoidCallback onEditName;
  final VoidCallback onRetakeTest;

  const AccountSection({
    super.key,
    required this.isPremium,
    required this.onEditName,
    required this.onRetakeTest,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          SectionTitle('Аккаунт'.hardcoded),
          SettingsRow(
            icon: isPremium ? Icons.person_outline : Icons.lock,
            label: 'Изменить имя'.hardcoded,
            trailing: isPremium ? null : 'PRO'.hardcoded,
            onTap: onEditName,
          ),
          SettingsRow(
            icon: Icons.refresh,
            label: 'Пересдать тест личности'.hardcoded,
            onTap: onRetakeTest,
          ),
        ],
      ),
    );
  }
}
