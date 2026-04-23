import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/dialogs.dart';
import '../../../common_widgets/glass_card.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/gradient_button.dart';
import '../../../common_widgets/pill.dart';
import '../../../common_widgets/screen_header.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../user/application/user_doc_sync_service.dart';
import '../../user/application/character_profile_controller.dart';
import 'plan_selector.dart';
import 'premium_features_card.dart';

class SubscriptionScreen extends ConsumerStatefulWidget {
  const SubscriptionScreen({super.key});
  @override
  ConsumerState<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends ConsumerState<SubscriptionScreen> {
  int selectedPlan = 1;

  @override
  Widget build(BuildContext context) {
    final c = ref.watch(userDocProvider).valueOrNull?.character;
    final isPremium = c?.isPremium ?? false;
    return GradientBackground(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          ScreenHeader(
            title: 'Premium'.hardcoded,
            subtitle: 'Подписка и преимущества'.hardcoded,
            showBack: true,
          ),
          gapH12,
          Center(
            child: Pill(
              bg: AppColors.primary.withValues(alpha: 0.2),
              border: AppColors.purple400.withValues(alpha: 0.3),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.workspace_premium,
                    color: AppColors.amber400,
                    size: 18,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Premium'.hardcoded,
                    style: const TextStyle(
                      color: AppColors.purple200,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          gapH12,
          Text(
            isPremium
                ? 'Premium активен'.hardcoded
                : 'Открой все возможности'.hardcoded,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          gapH4,
          Text(
            'Прокачивай себя быстрее с Premium подпиской'.hardcoded,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.purple300),
          ),
          const SizedBox(height: 18),
          const PremiumFeaturesCard(),
          gapH16,
          if (!isPremium) ...[
            PlanSelector(
              selectedIndex: selectedPlan,
              onSelect: (i) => setState(() => selectedPlan = i),
            ),
            gapH8,
            GradientButton(
              onPressed: () async {
                final plans = PlanSelector.plans;
                final ok = await showConfirmDialog(
                  context,
                  'Оформить Premium'.hardcoded,
                  'Купить план "${plans[selectedPlan].$1}" за ₸${plans[selectedPlan].$2}/мес?'
                      .hardcoded,
                );
                if (!ok) return;
                await ref
                    .read(characterProfileControllerProvider.notifier)
                    .subscribePremium();
                if (context.mounted) {
                  showSnack(context, 'Premium активирован! +500 💎'.hardcoded);
                  context.go('/');
                }
              },
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.workspace_premium, color: Colors.white),
                  gapW8,
                  Text(
                    'Оформить Premium'.hardcoded,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ] else
            GlassCard(
              gradient: const [Color(0x4D14532D), Color(0x4D064E3B)],
              borderColor: AppColors.green500.withValues(alpha: 0.4),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: AppColors.green300),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Подписка активна. Спасибо за поддержку!'.hardcoded,
                      style: const TextStyle(color: AppColors.green300),
                    ),
                  ),
                ],
              ),
            ),
          gapH12,
          Text(
            'Подписка продлевается автоматически. Отменить можно в любой момент.'
                .hardcoded,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.purple400, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
