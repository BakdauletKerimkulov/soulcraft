// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_session_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$taskSessionNotifierHash() =>
    r'8a954b8ed1acc32260767d74b33f312b60df2351';

/// Orchestrates a single task verification session as a Riverpod Notifier.
///
/// UI watches `ref.watch(taskSessionControllerProvider)` for state updates.
/// No stream subscriptions needed — Riverpod handles lifecycle automatically.
///
/// Copied from [TaskSessionNotifier].
@ProviderFor(TaskSessionNotifier)
final taskSessionNotifierProvider =
    AutoDisposeNotifierProvider<TaskSessionNotifier, TaskSessionState>.internal(
      TaskSessionNotifier.new,
      name: r'taskSessionNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$taskSessionNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$TaskSessionNotifier = AutoDisposeNotifier<TaskSessionState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
