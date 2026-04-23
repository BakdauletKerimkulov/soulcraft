import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../application/test_completion_controller.dart';
import '../application/test_flow_notifier.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/gradient_button.dart';
import 'focus_aspect_card.dart';

/// Life aspects mapped from Big Five domains to game stats.
class _Aspect {
  final String key; // stat key in game
  final String name;
  final String emoji;
  final String bigFiveDomain; // which BF domain this relates to
  final String description;
  final Color color;
  const _Aspect(this.key, this.name, this.emoji, this.bigFiveDomain,
      this.description, this.color);
}

final _aspects = [
  _Aspect('focus', 'Фокусирование'.hardcoded, '🎯', 'C',
      'Концентрация, самодисциплина и умение доводить дела до конца'.hardcoded, AppColors.primary),
  _Aspect('communication', 'Коммуникабельность'.hardcoded, '💬', 'E',
      'Общение, дружба и социальные навыки'.hardcoded, AppColors.blue500),
  _Aspect('creativity', 'Креативность'.hardcoded, '🎨', 'O',
      'Воображение, открытость новому и творчество'.hardcoded, AppColors.pink500),
  _Aspect('physical', 'Физическая активность'.hardcoded, '💪', 'N',
      'Здоровье, спорт и управление стрессом'.hardcoded, AppColors.green500),
  _Aspect('family', 'Семейные отношения'.hardcoded, '❤️', 'A',
      'Забота о близких, доверие и сочувствие'.hardcoded, AppColors.amber400),
];

class PickFocusScreen extends ConsumerStatefulWidget {
  const PickFocusScreen({super.key});
  @override
  ConsumerState<PickFocusScreen> createState() => _PickFocusScreenState();
}

class _PickFocusScreenState extends ConsumerState<PickFocusScreen> {
  String? selected;

  @override
  Widget build(BuildContext context) {
    final onboarding = ref.watch(testFlowProvider);
    final type = onboarding.personalityType;
    final pct = type?.percentages ?? {};

    final weaknessScores = <String, double>{};
    for (final a in _aspects) {
      double val = pct[a.bigFiveDomain] ?? 50;
      if (a.bigFiveDomain == 'N') val = 100 - val;
      weaknessScores[a.key] = val;
    }

    final sorted = List.of(_aspects)
      ..sort((a, b) =>
          (weaknessScores[a.key] ?? 50).compareTo(weaknessScores[b.key] ?? 50));

    final weakest = sorted.first.key;

    return Scaffold(
      body: GradientBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            gapH8,
            Text(
              'Над чем поработаем?'.hardcoded,
              style: const TextStyle(
                  color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
            ),
            gapH8,
            Text(
              'На основе теста мы определили ваши слабые стороны. '
              'Выберите одну область для фокуса — мы подберём задания именно для неё.'.hardcoded,
              style: const TextStyle(color: AppColors.purple300, fontSize: 14, height: 1.4),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.all(Sizes.p12),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb_outline,
                      color: AppColors.purple300, size: 18),
                  gapW8,
                  Expanded(
                    child: Text(
                      'Рекомендуем начать с самой слабой области'.hardcoded,
                      style: const TextStyle(color: AppColors.purple200, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            gapH16,
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: Sizes.p16),
                children: sorted.asMap().entries.map((entry) {
                  final i = entry.key;
                  final a = entry.value;
                  final isWeak = i < 2;
                  final isSelected = selected == a.key ||
                      (selected == null && a.key == weakest);
                  final score = weaknessScores[a.key] ?? 50;

                  return FocusAspectCard(
                    emoji: a.emoji,
                    name: a.name,
                    description: a.description,
                    color: a.color,
                    score: score,
                    isWeak: isWeak,
                    isSelected: isSelected,
                    onTap: () => setState(() => selected = a.key),
                  );
                }).toList(),
              ),
            ),
            GradientButton(
              onPressed: () async {
                final pick = selected ?? weakest;
                ref.read(testFlowProvider.notifier).setFocusAspect(pick);
                await ref
                    .read(testCompletionControllerProvider.notifier)
                    .complete();
                // Navigation is handled by appPhase redirect —
                // testPassed becomes true, phase transitions to characterCreation.
              },
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: Text(
                'Выбрать и продолжить'.hardcoded,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            gapH16,
          ],
        ),
      ),
    );
  }
}
