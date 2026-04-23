// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_completion_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$taskCompletionControllerHash() =>
    r'f5b8a9a9a15418f200884abb9a12b18a11ac48c2';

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
