import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/media_upload_repository.dart';
import '../data/text_validation_repository.dart';
import '../domain/checkpoint_result.dart';

part 'session_verification_controller.g.dart';

/// Orchestrates checkpoint verification: text validation and photo upload.
///
/// Delegates to [TextValidationRepository] and [MediaUploadRepository].
@riverpod
class SessionVerificationController extends _$SessionVerificationController {
  @override
  void build() {}

  Future<TextValidationResult?> validateText({
    required String taskId,
    required String checkpointId,
    required String text,
    String? previousQuestion,
    String? previousAnswer,
  }) {
    return ref.read(textValidationRepositoryProvider).validate(
          taskId: taskId,
          checkpointId: checkpointId,
          text: text,
          previousQuestion: previousQuestion,
          previousAnswer: previousAnswer,
        );
  }

  Future<String?> uploadPhoto({
    required File photo,
    required String sessionId,
    required String checkpointId,
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;
    try {
      return await ref
          .read(mediaUploadRepositoryProvider)
          .uploadCheckpointPhoto(
            photo: photo,
            uid: uid,
            sessionId: sessionId,
            checkpointId: checkpointId,
          );
    } catch (_) {
      return null;
    }
  }
}
