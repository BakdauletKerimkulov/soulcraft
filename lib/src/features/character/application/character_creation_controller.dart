import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../personality_test/application/test_flow_notifier.dart';
import '../../tasks/data/tasks_repository.dart';
import '../../user/data/user_repository.dart';
import '../domain/gender.dart';
import '../domain/skin_tone.dart';

part 'character_creation_controller.g.dart';

@riverpod
class CharacterCreationController extends _$CharacterCreationController {
  bool _mounted = true;

  @override
  FutureOr<void> build() {
    ref.onDispose(() => _mounted = false);
  }

  /// Calls the createCharacter Cloud Function via UserRepository.
  /// Returns `false` on error so the widget can show a snackbar.
  Future<bool> submit({
    required String name,
    required Gender gender,
    required SkinTone skinTone,
  }) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      final testFlow = ref.read(testFlowProvider);
      await ref.read(userRepositoryProvider).createCharacter(
            name: name,
            gender: gender.name,
            skinTone: skinTone.name,
            personalityCode: testFlow.personalityType?.fullCode,
            traitPercentages: testFlow.personalityType?.percentages,
            focusAspect: testFlow.focusAspect,
          );
    });

    if (!_mounted) return !result.hasError;
    state = result;

    if (state.hasError) {
      debugPrint('createCharacter error: ${state.error}');
      return false;
    }

    ref.read(testFlowProvider.notifier).reset();

    // Pre-generate daily tasks so they're ready when the user lands on home.
    ref.read(tasksRepositoryProvider).loadToday().ignore();

    return true;
  }
}
