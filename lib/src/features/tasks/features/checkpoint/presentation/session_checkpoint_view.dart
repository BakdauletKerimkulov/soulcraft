import 'package:flutter/material.dart';

import '../domain/checkpoint_type.dart';
import '../../../domain/task.dart';
import '../domain/checkpoint_result.dart';
import 'photo_checkpoint_view.dart';
import 'tap_checkpoint_view.dart';
import 'text_checkpoint_view.dart';

// Re-export data types so callers can keep a single import.
export '../domain/checkpoint_result.dart'
    show TextValidationResult, TextValidator, PhotoUploader;

/// Dispatcher that renders the appropriate checkpoint view based on
/// [SessionCheckpoint.type].
///
/// - `text` / `question` → [TextCheckpointView] (AI validation + follow-up)
/// - `photo` → [PhotoCheckpointView] (pick + upload)
/// - `tap` / `breathe` → [TapCheckpointView]
class SessionCheckpointView extends StatelessWidget {
  const SessionCheckpointView({
    super.key,
    required this.checkpoint,
    required this.textController,
    required this.onSubmit,
    this.minTextLength = 0,
    this.onValidate,
    this.onPhotoUpload,
  });

  final SessionCheckpoint checkpoint;
  final TextEditingController textController;
  final int minTextLength;
  final void Function(String answer) onSubmit;
  final TextValidator? onValidate;
  final PhotoUploader? onPhotoUpload;

  @override
  Widget build(BuildContext context) {
    switch (checkpoint.type) {
      case CheckpointType.text:
      case CheckpointType.question:
        return TextCheckpointView(
          checkpoint: checkpoint,
          textController: textController,
          minTextLength: minTextLength,
          onSubmit: onSubmit,
          onValidate: onValidate,
        );
      case CheckpointType.photo:
        return PhotoCheckpointView(
          checkpoint: checkpoint,
          onSubmit: onSubmit,
          onPhotoUpload: onPhotoUpload,
        );
      case CheckpointType.tap:
      case CheckpointType.breathe:
        return TapCheckpointView(
          checkpoint: checkpoint,
          onSubmit: onSubmit,
        );
    }
  }
}
