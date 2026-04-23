// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_tasks_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$dailyTasksHash() => r'2ce5b668cf5715b14bd5d0e3d164404953ca907a';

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
