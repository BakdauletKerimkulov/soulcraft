import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/firebase/firebase_providers.dart';

import '../domain/checkpoint_result.dart';

part 'text_validation_repository.g.dart';

/// Calls the `validateText` Cloud Function and parses the response.
class TextValidationRepository {
  TextValidationRepository(this._functions);

  final FirebaseFunctions _functions;

  /// Validate a text answer via AI.
  ///
  /// Returns `null` on network/server error — caller should accept the answer
  /// to avoid blocking the user.
  Future<TextValidationResult?> validate({
    required String taskId,
    required String checkpointId,
    required String text,
    String? previousQuestion,
    String? previousAnswer,
  }) async {
    try {
      final result = await _functions
          .httpsCallable('validateText')
          .call<Map<String, dynamic>>({
            'taskId': taskId,
            'checkpointId': checkpointId,
            'text': text,
            if (previousQuestion != null) 'previousQuestion': previousQuestion,
            if (previousAnswer != null) 'previousAnswer': previousAnswer,
          });
      final data = result.data;
      return TextValidationResult(
        valid: data['valid'] as bool? ?? true,
        feedback: data['feedback'] as String? ?? '',
        requiresFollowUp: data['requiresFollowUp'] as bool? ?? false,
        followUpQuestion: data['followUpQuestion'] as String?,
      );
    } catch (_) {
      return null;
    }
  }
}

@Riverpod(keepAlive: true)
TextValidationRepository textValidationRepository(Ref ref) =>
    TextValidationRepository(FirebaseFunctions.instanceFor(region: kCloudFunctionsRegion));
