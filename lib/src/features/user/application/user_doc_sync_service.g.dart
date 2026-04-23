// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_doc_sync_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userDocSyncServiceHash() =>
    r'8161208a88c5aa0ca6f1105f832cd1b0a8719929';

/// See also [userDocSyncService].
@ProviderFor(userDocSyncService)
final userDocSyncServiceProvider = Provider<UserDocSyncService>.internal(
  userDocSyncService,
  name: r'userDocSyncServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$userDocSyncServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UserDocSyncServiceRef = ProviderRef<UserDocSyncService>;
String _$userDocHash() => r'f36670985acad3e6db3a2838bd7fd68a06ee56bf';

/// Holds the current user's Firestore document as reactive state.
///
/// Updated exclusively by [UserDocSyncService].
///
/// - `AsyncLoading`     → signed in, waiting for first snapshot
/// - `AsyncData(null)`  → signed out or document doesn't exist yet
/// - `AsyncData(profile)` → document loaded
/// - `AsyncError`       → Firestore error
///
/// Copied from [UserDoc].
@ProviderFor(UserDoc)
final userDocProvider =
    NotifierProvider<UserDoc, AsyncValue<UserProfile?>>.internal(
      UserDoc.new,
      name: r'userDocProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$userDocHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$UserDoc = Notifier<AsyncValue<UserProfile?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
