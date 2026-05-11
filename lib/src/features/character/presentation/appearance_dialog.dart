import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/buttons.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../user/application/character_profile_controller.dart';
import '../domain/character_model.dart';

void handleAppearanceTap(
  BuildContext context,
  Character c,
  CharacterProfileController controller,
) {
  if (c.isPremium) {
    showAppearanceDialog(context, c, controller);
  } else {
    showPremiumRequiredDialog(context);
  }
}

void showPremiumRequiredDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.card,
      title: Row(
        children: [
          const Icon(Icons.lock, color: AppColors.amber400, size: 22),
          gapW8,
          Text(
            'Только для Premium'.hardcoded,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
      content: Text(
        'Изменение внешности персонажа доступно только для Premium подписчиков. '
                'Оформите подписку, чтобы менять пол, тон кожи и другие параметры.'
            .hardcoded,
        style: const TextStyle(color: AppColors.purple200, height: 1.5),
      ),
      actions: [
        AppTextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text('Закрыть'.hardcoded),
        ),
        PrimaryButton(
          expand: false,
          onPressed: () {
            Navigator.pop(ctx);
            GoRouter.of(context).go('/app/shop/subscription');
          },
          color: const Color(0xFFD97706),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.workspace_premium, size: 18),
              gapW8,
              Text('Оформить Premium'.hardcoded),
            ],
          ),
        ),
      ],
    ),
  );
}

void showAppearanceDialog(
  BuildContext context,
  Character c,
  CharacterProfileController controller,
) {
  String gender = c.gender.name;
  String tone = c.skinTone;
  showDialog(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSt) => AlertDialog(
        backgroundColor: AppColors.card,
        title: Text(
          'Изменить внешность'.hardcoded,
          style: const TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Пол'.hardcoded,
              style: const TextStyle(color: AppColors.purple300),
            ),
            gapH8,
            Row(
              children: [
                for (final g in const [('male', '👨'), ('female', '👩')])
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(Sizes.p4),
                      child: ChoiceChip(
                        label: Text(g.$2),
                        selected: gender == g.$1,
                        onSelected: (_) => setSt(() => gender = g.$1),
                        selectedColor: AppColors.primary,
                      ),
                    ),
                  ),
              ],
            ),
            gapH12,
            Text(
              'Тон кожи'.hardcoded,
              style: const TextStyle(color: AppColors.purple300),
            ),
            gapH8,
            Row(
              children:
                  const {
                        'light': Color(0xFFFFD6BA),
                        'medium': Color(0xFFD4A574),
                        'tan': Color(0xFF8D5524),
                        'dark': Color(0xFF3D2817),
                      }.entries
                      .map(
                        (e) => Padding(
                          padding: const EdgeInsets.only(right: Sizes.p10),
                          child: GestureDetector(
                            onTap: () => setSt(() => tone = e.key),
                            child: Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: e.value,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: tone == e.key
                                      ? AppColors.purple400
                                      : Colors.white24,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
            ),
          ],
        ),
        actions: [
          AppTextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Отмена'.hardcoded),
          ),
          PrimaryButton(
            expand: false,
            color: AppColors.primary,
            onPressed: () async {
              await controller.updateAppearance(
                genderStr: gender,
                skinTone: tone,
              );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: Text('Сохранить'.hardcoded),
          ),
        ],
      ),
    ),
  );
}
