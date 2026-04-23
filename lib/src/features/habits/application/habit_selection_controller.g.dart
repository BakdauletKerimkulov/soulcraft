// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_selection_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$habitSuggestionsHash() => r'2cd2a1aec44ceef87034f8ac353189119eda83dc';

/// Loads habit suggestions from the server.
///
/// Refreshes once per mount. Re-fetch via `ref.invalidate`.
///
/// Copied from [habitSuggestions].
@ProviderFor(habitSuggestions)
final habitSuggestionsProvider =
    AutoDisposeFutureProvider<List<HabitSuggestion>>.internal(
      habitSuggestions,
      name: r'habitSuggestionsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$habitSuggestionsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef HabitSuggestionsRef =
    AutoDisposeFutureProviderRef<List<HabitSuggestion>>;
String _$habitActivationHash() => r'd9c88714f0c9464cf50a128cdf73b2aa893b5942';

/// Controller for activating a selected habit.
///
/// State tracks which task id is currently being activated so the UI can
/// show a per-row spinner.
///
/// Copied from [HabitActivation].
@ProviderFor(HabitActivation)
final habitActivationProvider =
    AutoDisposeAsyncNotifierProvider<HabitActivation, String?>.internal(
      HabitActivation.new,
      name: r'habitActivationProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$habitActivationHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$HabitActivation = AutoDisposeAsyncNotifier<String?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
