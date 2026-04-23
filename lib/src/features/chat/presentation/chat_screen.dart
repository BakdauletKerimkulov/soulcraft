import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/screen_header.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';

class ChatScreen extends ConsumerWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GradientBackground(
      padding: const EdgeInsets.only(left: Sizes.p24, right: Sizes.p24, top: Sizes.p16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ScreenHeader(
            title: 'Сообщество'.hardcoded,
            subtitle: 'Общайся и получай поддержку'.hardcoded,
            showBack: true,
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Чат скоро будет доступен',
                style: TextStyle(color: AppColors.purple300, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
