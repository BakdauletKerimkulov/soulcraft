import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/gradient_button.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../user/application/user_doc_sync_service.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.watch(userDocProvider).valueOrNull?.character;
    if (c == null) return const SizedBox.shrink();

    return GradientBackground(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Магазин'.hardcoded,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  const Icon(
                    Icons.monetization_on,
                    size: 18,
                    color: AppColors.yellow400,
                  ),
                  gapW4,
                  Text(
                    '${c.coins}',
                    style: const TextStyle(
                      color: AppColors.yellow200,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          gapH24,
          const Expanded(
            child: Center(
              child: Text(
                'Магазин скоро будет доступен',
                style: TextStyle(color: AppColors.purple300, fontSize: 16),
              ),
            ),
          ),
          GradientButton(
            onPressed: () => context.go('/shop/subscription'),
            padding: const EdgeInsets.symmetric(vertical: Sizes.p14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.workspace_premium, color: Colors.white),
                gapW8,
                Text('Premium подписка'.hardcoded),
              ],
            ),
          ),
          gapH12,
        ],
      ),
    );
  }
}
