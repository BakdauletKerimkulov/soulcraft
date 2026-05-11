import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/buttons.dart';
import '../../../common_widgets/dialogs.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/screen_header.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../auth/application/auth_providers.dart';
import '../../user/application/character_profile_controller.dart';
import '../../user/application/user_doc_sync_service.dart';
import '../../user/data/user_repository.dart';
import '../../user/domain/user_profile.dart';
import 'account_section.dart';
import 'notifications_section.dart';
import 'profile_card.dart';
import 'stats_grid.dart';
import 'trust_indicator_card.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.watch(userDocProvider).valueOrNull?.character;
    if (c == null) return const SizedBox.shrink();

    final profileCtrl = ref.read(characterProfileControllerProvider.notifier);
    final settings =
        ref.watch(userDocProvider).valueOrNull?.settings ??
        const UserSettings();

    return GradientBackground(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          ScreenHeader(
            title: 'Профиль'.hardcoded,
            subtitle: 'Управление аккаунтом'.hardcoded,
            showBack: true,
          ),
          const SizedBox(height: 14),
          ProfileCard(
            personalityCode:
                c.personalityCode?.replaceAll(RegExp(r'-[AT]$'), '') ?? 'INTJ',
            gender: c.gender.name,
            skinTone: c.skinTone,
            name: c.name,
            heroTitle: c.heroTitle,
            memberSince: c.memberSinceOrNow,
            isPremium: c.isPremium,
            onPremiumTap: () => context.go('/app/shop/subscription'),
          ),
          gapH16,
          StatsGrid(
            stats: [
              ('Уровень'.hardcoded, '${c.level}'),
              ('Монет'.hardcoded, '${c.coins}'),
            ],
          ),
          gapH16,
          const TrustIndicatorCard(),
          gapH16,
          AccountSection(
            isPremium: c.isPremium,
            onEditName: () {
              if (c.isPremium) {
                showEditNameDialog(context, profileCtrl, c.name);
              } else {
                showPremiumLockDialog(context);
              }
            },
            onRetakeTest: () => context.go('/test'),
          ),
          gapH16,
          NotificationsSection(
            toggles: [
              NotificationToggle(
                key: 'daily',
                label: 'Ежедневные задания'.hardcoded,
                value: settings.dailyNotifications,
              ),
              NotificationToggle(
                key: 'clan',
                label: 'Активность клана'.hardcoded,
                value: settings.clanNotifications,
              ),
              NotificationToggle(
                key: 'achievements',
                label: 'Достижения'.hardcoded,
                value: settings.achievementNotifications,
              ),
            ],
            onChanged: (key, value) {
              final updated = settings.copyWith(
                dailyNotifications: key == 'daily'
                    ? value
                    : settings.dailyNotifications,
                clanNotifications: key == 'clan'
                    ? value
                    : settings.clanNotifications,
                achievementNotifications: key == 'achievements'
                    ? value
                    : settings.achievementNotifications,
              );
              final uid = ref.read(authRepositoryProvider).currentUser!.uid;
              ref.read(userRepositoryProvider).saveSettings(updated, uid);
            },
          ),
          gapH16,
          OutlinedButton.icon(
            onPressed: () async {
              final logout = await showConfirmDialog(
                context,
                'Выйти?'.hardcoded,
                'Вы выйдете из аккаунта.'.hardcoded,
              );
              if (logout == true) {
                await ref.read(authRepositoryProvider).signOut();
              }
              // Redirect handled by appPhase → unauthenticated.
            },
            icon: const Icon(Icons.logout, color: AppColors.red400),
            label: Text(
              'Выйти из аккаунта'.hardcoded,
              style: const TextStyle(color: AppColors.red400),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: Sizes.p14),
              side: BorderSide(color: AppColors.red400.withValues(alpha: 0.3)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          gapH12,
          Text(
            'Версия 1.0.0'.hardcoded,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.purple400, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

/// Dialog to rename the character.
Future<void> showEditNameDialog(
  BuildContext context,
  CharacterProfileController controller,
  String currentName,
) async {
  final ctrl = TextEditingController(text: currentName);
  final r = await showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.card,
      title: Text(
        'Имя героя'.hardcoded,
        style: const TextStyle(color: Colors.white),
      ),
      content: TextField(
        controller: ctrl,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: 'Имя'.hardcoded,
          labelStyle: const TextStyle(color: AppColors.purple300),
        ),
      ),
      actions: [
        AppTextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text('Отмена'.hardcoded),
        ),
        PrimaryButton(
          expand: false,
          onPressed: () => Navigator.pop(ctx, ctrl.text),
          color: AppColors.primary,
          child: Text('Сохранить'.hardcoded),
        ),
      ],
    ),
  );
  if (r != null && r.trim().isNotEmpty) {
    await controller.rename(r);
  }
}

/// Dialog shown when a non-premium user taps a premium-only feature.
void showPremiumLockDialog(BuildContext context) {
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
        'Эта функция доступна только для Premium подписчиков.'.hardcoded,
        style: const TextStyle(color: AppColors.purple200),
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
            context.go('/shop/subscription');
          },
          color: const Color(0xFFD97706),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.workspace_premium, size: 18),
              gapW8,
              Text('Premium'.hardcoded),
            ],
          ),
        ),
      ],
    ),
  );
}
