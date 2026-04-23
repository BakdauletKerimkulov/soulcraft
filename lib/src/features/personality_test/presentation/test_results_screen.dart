import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../application/test_flow_notifier.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/gradient_button.dart';
import '../../../constants/app_sizes.dart';
import '../../../localization/string_hardcoded.dart';
import 'personality_type_header.dart';
import 'traits_card.dart';
import 'type_description_card.dart';
import 'variant_info_card.dart';

class TestResultsScreen extends ConsumerWidget {
  const TestResultsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onboarding = ref.watch(testFlowProvider);
    // User is always logged in at this point in the new flow.
    final type = onboarding.personalityType;
    final scores = onboarding.scores;
    if (type == null || scores == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final pct = type.percentages;

    return Scaffold(
      body: GradientBackground(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              gapH8,
              PersonalityTypeHeader(
                code: type.code,
                fullCode: type.fullCode,
                nameRu: type.nameRu,
                groupRu: type.groupRu,
                group: type.group,
              ),
              gapH24,
              TraitsCard(pct: pct),
              const SizedBox(height: 18),
              TypeDescriptionCard(
                emoji: type.emoji,
                nameRu: type.nameRu,
                code: type.code,
                descriptionRu: type.descriptionRu,
                scores: scores,
                pct: pct,
              ),
              const SizedBox(height: 18),
              VariantInfoCard(variant: type.variant),
              gapH24,
              GradientButton(
                onPressed: () => context.go(
                  '/test/pick-focus',
                ),
                padding: const EdgeInsets.symmetric(vertical: 18),
                child: Text(
                  'Далее'.hardcoded,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              gapH24,
            ],
          ),
        ),
      ),
    );
  }
}
