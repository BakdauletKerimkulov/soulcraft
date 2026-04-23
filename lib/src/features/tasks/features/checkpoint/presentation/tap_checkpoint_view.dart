import 'package:flutter/material.dart';

import '../../../../../common_widgets/gradient_button.dart';
import '../../../../../constants/app_sizes.dart';
import '../../../../../localization/string_hardcoded.dart';
import '../domain/checkpoint_type.dart';
import '../../../domain/task.dart';
import 'checkpoint_shell.dart';

/// Simple tap / breathe checkpoint — shows a prompt and a single button.
class TapCheckpointView extends StatelessWidget {
  const TapCheckpointView({
    super.key,
    required this.checkpoint,
    required this.onSubmit,
  });

  final SessionCheckpoint checkpoint;
  final void Function(String answer) onSubmit;

  @override
  Widget build(BuildContext context) {
    final isBreathe = checkpoint.type == CheckpointType.breathe;
    return CheckpointShell(
      icon: isBreathe ? Icons.air : Icons.touch_app,
      prompt: checkpoint.prompt,
      child: GradientButton(
        onPressed: () => onSubmit(''),
        padding: const EdgeInsets.symmetric(vertical: Sizes.p16),
        child: Text(
          isBreathe ? 'Готово'.hardcoded : 'Продолжить'.hardcoded,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
