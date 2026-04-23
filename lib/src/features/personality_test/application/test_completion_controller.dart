import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/application/auth_providers.dart';
import '../../user/data/user_repository.dart';

part 'test_completion_controller.g.dart';

@riverpod
class TestCompletionController extends _$TestCompletionController {
  bool _mounted = true;

  @override
  FutureOr<void> build() {
    ref.onDispose(() => _mounted = false);
  }

  /// Marks the personality test as passed in Firestore.
  /// Called after the user picks a focus aspect.
  Future<bool> complete() async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      final uid = ref.read(authRepositoryProvider).currentUser!.uid;
      await ref.read(userRepositoryProvider).markTestPassed(uid);
    });
    // The Firestore stream may trigger a phase change that disposes this
    // controller before guard() returns.
    if (_mounted) state = result;
    return !result.hasError;
  }
}
