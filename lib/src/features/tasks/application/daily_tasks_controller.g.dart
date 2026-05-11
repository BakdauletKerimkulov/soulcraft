// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_tasks_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$dailyTasksHash() => r'1486b1f5becba2ecc699a2a30cd2725edf33b3d4';

/// Loads today's personalised daily tasks from the server.
///
/// `keepAlive` — daily tasks persist across tab switches. The CF call
/// can take 1-3s; autoDispose would cancel it if the user switches tabs
/// before it returns.
///
/// Call `ref.invalidate(dailyTasksProvider)` to force a refresh.
///
/// Copied from [dailyTasks].
@ProviderFor(dailyTasks)
final dailyTasksProvider = FutureProvider<List<DailyTask>>.internal(
  dailyTasks,
  name: r'dailyTasksProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dailyTasksHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DailyTasksRef = FutureProviderRef<List<DailyTask>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
