// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step_tracker.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$stepTrackerHash() => r'3fdc9465be54820a9c51d2df3225f02d28865d71';

/// Reads step count from HealthKit (iOS) / Health Connect (Android).
///
/// Auto-disposes when no one watches — polling stops.
/// Requests authorization on first watch. Emits updated step count
/// every [_pollInterval] while at least one widget is subscribed.
///
/// Copied from [StepTracker].
@ProviderFor(StepTracker)
final stepTrackerProvider =
    AutoDisposeAsyncNotifierProvider<StepTracker, int>.internal(
      StepTracker.new,
      name: r'stepTrackerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$stepTrackerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$StepTracker = AutoDisposeAsyncNotifier<int>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
