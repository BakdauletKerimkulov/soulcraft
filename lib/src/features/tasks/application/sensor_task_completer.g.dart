// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sensor_task_completer.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$sensorTaskCompleterHash() =>
    r'6b63d653459d1ef4612c90b64acd5d60a427c729';

/// Watches sensor data (steps) and auto-completes matching daily tasks
/// when the target is reached.
///
/// Listens to [stepTrackerProvider] and [dailyTasksProvider]. When steps
/// meet or exceed a sensor task's target, fires [completeTask] once.
///
/// Copied from [SensorTaskCompleter].
@ProviderFor(SensorTaskCompleter)
final sensorTaskCompleterProvider =
    NotifierProvider<SensorTaskCompleter, void>.internal(
      SensorTaskCompleter.new,
      name: r'sensorTaskCompleterProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$sensorTaskCompleterHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$SensorTaskCompleter = Notifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
