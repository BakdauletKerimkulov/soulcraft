// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_completion_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$taskCompletionControllerHash() =>
    r'c651e2eac24b60f5ef26879c65fcf995c6f65b6c';

/// Orchestrates server-side task completion.
///
/// Sends session evidence + answers to `completeTask` cloud function.
/// The authoritative state (coins, exp, trust, etc.) lives in Firestore
/// and is streamed to the UI via [userDocProvider].
///
/// Copied from [TaskCompletionController].
@ProviderFor(TaskCompletionController)
final taskCompletionControllerProvider =
    AutoDisposeAsyncNotifierProvider<TaskCompletionController, void>.internal(
      TaskCompletionController.new,
      name: r'taskCompletionControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$taskCompletionControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$TaskCompletionController = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
