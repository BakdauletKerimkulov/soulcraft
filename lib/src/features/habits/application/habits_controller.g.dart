// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habits_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$activeHabitsHash() => r'f90d09bd3915adff35fddd791752b73590dea564';

/// Streams the current user's active habits from Firestore, transforms
/// documents into [ActiveHabit] models, and exposes them to the UI.
///
/// Copied from [activeHabits].
@ProviderFor(activeHabits)
final activeHabitsProvider =
    AutoDisposeStreamProvider<List<ActiveHabit>>.internal(
      activeHabits,
      name: r'activeHabitsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$activeHabitsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ActiveHabitsRef = AutoDisposeStreamProviderRef<List<ActiveHabit>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
