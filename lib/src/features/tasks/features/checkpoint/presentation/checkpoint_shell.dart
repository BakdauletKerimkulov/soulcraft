import 'package:flutter/material.dart';

import '../../../../../common_widgets/glass_card.dart';
import '../../../../../constants/app_sizes.dart';
import '../../../../../constants/app_theme.dart';
import '../../../../../localization/string_hardcoded.dart';

/// Outer card shared by all three checkpoint flavours (text, photo, tap).
///
/// Renders an icon, optional follow-up banner + quote of the original
/// answer, the prompt text, and the caller-supplied input area as
/// [child].
class CheckpointShell extends StatelessWidget {
  const CheckpointShell({
    super.key,
    required this.icon,
    required this.prompt,
    required this.child,
    this.iconColor = AppColors.primary,
    this.followUpQuote,
  });

  final IconData icon;
  final Color iconColor;
  final String prompt;
  final Widget child;

  /// Non-null when the user is answering an AI-generated follow-up
  /// question. Renders the caption + quoted original answer above the
  /// prompt.
  final String? followUpQuote;

  @override
  Widget build(BuildContext context) {
    final inFollowUp = followUpQuote != null;

    return SingleChildScrollView(
      child: Center(
        child: GlassCard(
        padding: const EdgeInsets.all(Sizes.p24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: iconColor, size: 48),
            gapH16,
            if (inFollowUp) ...[
              Text(
                'Уточняющий вопрос'.hardcoded,
                style: const TextStyle(
                  color: AppColors.amber400,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
              gapH8,
            ],
            Text(
              prompt,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (inFollowUp) ...[
              gapH16,
              _OriginalAnswerQuote(text: followUpQuote!),
            ],
            gapH24,
            child,
          ],
        ),
        ),
      ),
    );
  }
}

class _OriginalAnswerQuote extends StatelessWidget {
  const _OriginalAnswerQuote({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(Sizes.p12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(Sizes.p8),
        border: const Border(
          left: BorderSide(color: AppColors.purple400, width: 3),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.slate400,
          fontSize: 13,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}
