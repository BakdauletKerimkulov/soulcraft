import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/gradient_button.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../application/health_permission_controller.dart';

/// Asks for HealthKit / Health Connect access.
///
/// Permission is mandatory — the app will not proceed until the user grants
/// access. Shown after character creation, persisted via SharedPreferences.
class HealthPermissionScreen extends ConsumerStatefulWidget {
  const HealthPermissionScreen({super.key});

  @override
  ConsumerState<HealthPermissionScreen> createState() =>
      _HealthPermissionScreenState();
}

class _HealthPermissionScreenState
    extends ConsumerState<HealthPermissionScreen> {
  bool _denied = false;

  Future<void> _requestPermission() async {
    final ctrl = ref.read(healthPermissionControllerProvider.notifier);
    final granted = await ctrl.request();
    if (!mounted) return;
    if (granted) {
      context.go('/');
    } else {
      setState(() => _denied = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Sizes.p24),
            child: Column(
              children: [
                const Spacer(),
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.purple400.withValues(alpha: 0.4),
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.favorite,
                    color: AppColors.purple300,
                    size: 48,
                  ),
                ),
                gapH24,
                Text(
                  'Данные о здоровье'.hardcoded,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                gapH12,
                Text(
                  'Чтобы засчитывать задания на шаги и активность, '
                          'нам нужен доступ к приложению Здоровье.'
                      .hardcoded,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.purple200,
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
                gapH24,
                const _Bullet(
                  icon: Icons.directions_walk,
                  text: 'Отслеживаем только шаги',
                ),
                gapH12,
                const _Bullet(
                  icon: Icons.lock_outline,
                  text: 'Данные не покидают устройство',
                ),
                gapH12,
                const _Bullet(
                  icon: Icons.settings_outlined,
                  text: 'Можно отключить в настройках системы',
                ),
                if (_denied) ...[
                  gapH24,
                  Text(
                    'Доступ не предоставлен. Разреши доступ к данным '
                            'Здоровья в настройках устройства и попробуй снова.'
                        .hardcoded,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.orange400,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ],
                const Spacer(),
                GradientButton(
                  onPressed: _requestPermission,
                  padding: const EdgeInsets.symmetric(vertical: Sizes.p16),
                  child: Text(
                    'Разрешить доступ'.hardcoded,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                gapH16,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.purple300, size: 20),
        gapW12,
        Expanded(
          child: Text(
            text.hardcoded,
            style: const TextStyle(color: AppColors.purple200, fontSize: 14),
          ),
        ),
      ],
    );
  }
}
