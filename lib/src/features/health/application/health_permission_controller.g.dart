// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_permission_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$healthPermissionControllerHash() =>
    r'7b7ac3b697decc40504c88278b9c0f1cd1204bff';

/// Tracks whether the user has **granted** HealthKit / Health Connect access.
///
/// Permission is mandatory — the app will not proceed past the health
/// permission screen until access is granted. The granted state is persisted
/// in SharedPreferences so the dialog is only shown once.
///
/// On web, health APIs are unavailable so we return granted automatically.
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
