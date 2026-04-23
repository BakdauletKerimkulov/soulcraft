import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../application/test_flow_notifier.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../features/personality_test/domain/bigfive.dart';
import '../../../localization/string_hardcoded.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/glass_card.dart';
import '../../../common_widgets/progress_bar.dart';

class PersonalityTestScreen extends ConsumerStatefulWidget {
  const PersonalityTestScreen({super.key});
  @override
  ConsumerState<PersonalityTestScreen> createState() => _PersonalityTestScreenState();
}

class _PersonalityTestScreenState extends ConsumerState<PersonalityTestScreen> {
  int current = 0;
  final List<BFAnswer> answers = [];

  void answer(int score, BFQuestion q) {
    answers.add(BFAnswer(domain: q.domain, facet: q.facet, score: score));
    if (current < shortQuestions.length - 1) {
      setState(() => current++);
    } else {
      final scores = processAnswers(answers);
      final type = derivePersonalityType(scores);
      ref.read(testFlowProvider.notifier).setPersonality(type, scores);
      context.go('/test/results');
    }
  }

  void back() {
    if (current > 0) {
      answers.removeLast();
      setState(() => current--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = shortQuestions[current];
    final total = shortQuestions.length;
    final progress = (current + 1) / total;

    return Scaffold(
      body: GradientBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            gapH8,
            Row(
              children: [
                if (current > 0)
                  IconButton(
                    onPressed: back,
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  )
                else
                  const SizedBox(width: 48),
                Expanded(
                  child: Text('Тест личности'.hardcoded,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 48),
              ],
            ),
            gapH12,
            ProgressBar(value: progress),
            gapH4,
            Center(
              child: Text('${current + 1} / $total',
                  style: const TextStyle(color: AppColors.purple300, fontSize: 13)),
            ),
            gapH24,
            Expanded(
              child: Center(
                child: GlassCard(
                  padding: const EdgeInsets.all(Sizes.p24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(q.text,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              height: 1.4)),
                      gapH24,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(5, (i) {
                          final score = i + 1;
                          final size = 52.0 + (i == 2 ? 8 : 0);
                          final (bg, fg) = switch (score) {
                            1 => (const Color(0xFFEF4444), Colors.white),
                            2 => (const Color(0xFFF97316), Colors.white),
                            3 => (AppColors.purple400, Colors.white),
                            4 => (const Color(0xFF22D3EE), Colors.white),
                            _ => (const Color(0xFF22C55E), Colors.white),
                          };
                          return GestureDetector(
                            onTap: () => answer(score, q),
                            child: Container(
                              width: size,
                              height: size,
                              decoration: BoxDecoration(
                                color: bg.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                                border: Border.all(color: bg, width: 2),
                              ),
                              child: Center(
                                child: Text('$score',
                                    style: TextStyle(
                                        color: fg,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16)),
                              ),
                            ),
                          );
                        }),
                      ),
                      gapH12,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Не согласен'.hardcoded,
                              style: const TextStyle(
                                  color: AppColors.purple400, fontSize: 11)),
                          Text('Согласен'.hardcoded,
                              style: const TextStyle(
                                  color: AppColors.purple400, fontSize: 11)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
