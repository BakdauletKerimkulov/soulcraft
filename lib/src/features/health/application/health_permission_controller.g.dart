// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_permission_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$healthPermissionControllerHash() =>
    r'c219b270730b42c216848f27373b3aa5f5f9a903';

/// Tracks whether the user has granted HealthKit / Health Connect access.
///
/// Queries the system directly — no local persistence needed.
/// On web, health APIs are unavailable so we skip automatically.
///
/// `state == true` — permission granted or user has been asked.
/// `state == false` — not yet asked; app should route to permission screen.
///
/// Copied from [HealthPermissionController].
@ProviderFor(HealthPermissionController)
final healthPermissionControllerProvider =
    NotifierProvider<HealthPermissionController, bool>.internal(
      HealthPermissionController.new,
      name: r'healthPermissionControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$healthPermissionControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$HealthPermissionController = Notifier<bool>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
