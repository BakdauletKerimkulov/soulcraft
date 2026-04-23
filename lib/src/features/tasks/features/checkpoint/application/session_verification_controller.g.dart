// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_verification_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$sessionVerificationControllerHash() =>
    r'f38b1e8f2c623118d2b81feeeb7b3cb6b49ab7bf';

/// Orchestrates checkpoint verification: text validation and photo upload.
///
/// Delegates to [TextValidationRepository] and [MediaUploadRepository].
///
/// Copied from [SessionVerificationController].
@ProviderFor(SessionVerificationController)
final sessionVerificationControllerProvider =
    AutoDisposeNotifierProvider<SessionVerificationController, void>.internal(
      SessionVerificationController.new,
      name: r'sessionVerificationControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$sessionVerificationControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$SessionVerificationController = AutoDisposeNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
