import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'constants/app_theme.dart';
import 'routing/app_router.dart';
import 'routing/app_startup.dart';

class SoulcraftApp extends ConsumerWidget {
  const SoulcraftApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppStartupWidget(
      onLoaded: (_) {
        final router = ref.watch(appRouterProvider);
        return MaterialApp.router(
          title: 'Мир Героев',
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(),
          routerConfig: router,
        );
      },
    );
  }
}
