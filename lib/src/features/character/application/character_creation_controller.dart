import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/logging/app_logger.dart';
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

  Future<bool> submit({
    required String name,
    required Gender gender,
    required SkinTone skinTone,
  }) async {
    final log = AppLogger('CharacterCreationController');

    // Client-side validation.
    final trimmedName = name.trim();
    if (trimmedName.isEmpty || trimmedName.length > 32) {
      state = AsyncError(
        const ValidationException('Имя должно быть от 1 до 32 символов'),
        StackTrace.current,
      );
      return false;
    }

    final testFlow = ref.read(testFlowProvider);
    if (testFlow.personalityType == null) {
      state = AsyncError(
        const ValidationException('Сначала пройди тест личности'),
        StackTrace.current,
      );
      return false;
    }

    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      await ref.read(userRepositoryProvider).createCharacter(
            name: trimmedName,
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
      log.warning('createCharacter failed', error: state.error);
      return false;
    }

    ref.read(testFlowProvider.notifier).reset();

    // Pre-generate daily tasks.
    ref.read(tasksRepositoryProvider).loadToday().ignore();

    return true;
  }
}
