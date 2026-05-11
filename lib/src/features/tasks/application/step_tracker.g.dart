// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step_tracker.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$stepTrackerHash() => r'b14cb8aecca63a424275d5864afa3e9773bfb75e';

/// Reads step count from HealthKit (iOS) / Health Connect (Android).
///
/// Health permission is enforced at the app-phase level — by the time this
/// provider runs, access is guaranteed to have been granted.
/// Not supported on Web — returns 0.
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
