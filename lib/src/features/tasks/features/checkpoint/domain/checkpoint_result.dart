import 'dart:io';

/// Result of AI text validation.
///
/// When [requiresFollowUp] is true, the client should show
/// [followUpQuestion] to the user and call the validator a second time
/// with the follow-up answer plus the original text (via
/// `previousQuestion` / `previousAnswer`).
class TextValidationResult {
  final bool valid;
  final String feedback;
  final bool requiresFollowUp;
  final String? followUpQuestion;

  const TextValidationResult({
    required this.valid,
    required this.feedback,
    this.requiresFollowUp = false,
    this.followUpQuestion,
  });
}

/// Callback type for AI validation. Returns null if no validation needed
/// (e.g. network error — caller accepts to unblock the user).
///
/// [previousQuestion] and [previousAnswer] are set on the second pass of
/// an `askFollowUp` interaction so the server can evaluate the full thread.
typedef TextValidator = Future<TextValidationResult?> Function(
  String checkpointId,
  String text, {
  String? previousQuestion,
  String? previousAnswer,
});

/// Uploads a photo checkpoint file and returns the Storage path (or null
/// on failure — caller falls back to the local file path).
typedef PhotoUploader = Future<String?> Function(
  File photo,
  String checkpointId,
);
