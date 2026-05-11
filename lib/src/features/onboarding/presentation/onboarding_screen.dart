import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/gradient_button.dart';
import '../../../localization/string_hardcoded.dart';
import '../../../routing/app_phase.dart';
import '../data/onboarding_repository.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finishIntro();
    }
  }

  void _finishIntro() {
    ref.read(onboardingRepositoryProvider).requireValue.setOnboardingComplete();
    ref.invalidate(appPhaseProvider);
    context.go('/test');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(top: Sizes.p8, right: Sizes.p16),
                child: TextButton(
                  onPressed: _finishIntro,
                  child: Text(
                    'Пропустить'.hardcoded,
                    style: const TextStyle(
                      color: AppColors.slate400,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),

            // Pages
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (_, i) => _OnboardingPage(data: _pages[i]),
              ),
            ),

            // Dots
            Padding(
              padding: const EdgeInsets.only(bottom: Sizes.p24),
              child: _DotsIndicator(
                count: _pages.length,
                current: _page,
              ),
            ),

            // Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Sizes.p24),
              child: GradientButton(
                onPressed: _next,
                padding: const EdgeInsets.symmetric(vertical: Sizes.p20),
                child: Text(
                  _page < _pages.length - 1
                      ? 'Далее'.hardcoded
                      : 'Начать тест'.hardcoded,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: Sizes.p32),
          ],
        ),
      ),
    );
  }
}

// ── Page data ──

class _PageData {
  final IconData icon;
  final String title;
  final String subtitle;
  final List<String> features;

  const _PageData({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.features = const [],
  });
}

final _pages = [
  _PageData(
    icon: Icons.shield_moon,
    title: 'Мир Героев'.hardcoded,
    subtitle: 'Прокачай себя в реальной жизни\nчерез игру'.hardcoded,
    features: [
      'Узнай свой тип личности'.hardcoded,
      'Создай уникального героя'.hardcoded,
      'Выполняй задания и расти'.hardcoded,
    ],
  ),
  _PageData(
    icon: Icons.psychology,
    title: 'Познай себя'.hardcoded,
    subtitle: 'Пройди тест личности и получи\nперсональные рекомендации'.hardcoded,
    features: [
      '12 вопросов — занимает 2 минуты'.hardcoded,
      'Основан на научной модели Big Five'.hardcoded,
      'Определяет твой уникальный тип'.hardcoded,
    ],
  ),
  _PageData(
    icon: Icons.rocket_launch,
    title: 'Стань лучше'.hardcoded,
    subtitle: 'Задания подстраиваются под тебя\nи помогают расти каждый день'.hardcoded,
    features: [
      'Персональные задания на каждый день'.hardcoded,
      'Прокачивай навыки и зарабатывай монеты'.hardcoded,
      'Объединяйся в кланы с друзьями'.hardcoded,
    ],
  ),
];

class _DotsIndicator extends StatelessWidget {
  const _DotsIndicator({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (i) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: Sizes.p4),
          width: i == current ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: i == current
                ? AppColors.primary
                : AppColors.primary.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}

// ── Page widget ──

class _OnboardingPage extends StatelessWidget {
  final _PageData data;
  const _OnboardingPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Sizes.p24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: Sizes.p96,
            height: Sizes.p96,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.indigoDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.5),
                  blurRadius: 30,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Icon(data.icon, size: Sizes.iconXl, color: Colors.white),
          ),
          const SizedBox(height: Sizes.p28),
          Text(
            data.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          gapH12,
          Text(
            data.subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.purple200,
              fontSize: 16,
            ),
          ),
          gapH32,
          ...data.features.map(
            (f) => Padding(
              padding: const EdgeInsets.only(bottom: Sizes.p12),
              child: Container(
                padding: const EdgeInsets.all(Sizes.p14),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome,
                      color: AppColors.purple400,
                      size: 20,
                    ),
                    gapW12,
                    Expanded(
                      child: Text(
                        f,
                        style: const TextStyle(
                          color: AppColors.purple100,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
