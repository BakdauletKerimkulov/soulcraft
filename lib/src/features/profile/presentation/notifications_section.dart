import 'package:flutter/material.dart';

import '../../../common_widgets/glass_card.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import 'section_title.dart';

class NotificationToggle {
  final String key;
  final String label;
  final bool value;
  const NotificationToggle({
    required this.key,
    required this.label,
    required this.value,
  });
}

class NotificationsSection extends StatelessWidget {
  final List<NotificationToggle> toggles;
  final void Function(String key, bool value) onChanged;

  const NotificationsSection({
    super.key,
    required this.toggles,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          SectionTitle('Уведомления'.hardcoded),
          ...toggles.map(
            (t) => _ToggleRow(
              toggle: t,
              onChanged: (v) => onChanged(t.key, v),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.toggle,
    required this.onChanged,
  });

  final NotificationToggle toggle;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Sizes.p16,
        vertical: Sizes.p8,
      ),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0x33A855F7))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              toggle.label,
              style: const TextStyle(color: AppColors.purple100),
            ),
          ),
          Switch(
            value: toggle.value,
            onChanged: onChanged,
            activeThumbColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
