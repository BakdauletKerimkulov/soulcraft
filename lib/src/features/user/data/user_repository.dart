import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../character/domain/character_model.dart';
import '../domain/user_profile.dart';

part 'user_repository.g.dart';

/// Repository for user profile data.
///
/// Server-first: all user data lives in Firestore, streamed via [watchUserDoc].
/// SharedPreferences is only used for the "has seen onboarding" flag.
class UserRepository {
  UserRepository(this._firestore, this._functions);

  final FirebaseFirestore _firestore;
  final FirebaseFunctions _functions;

  static String usersPath() => 'users';
  static String userPath(UserID uid) => 'users/$uid';

  // ── User document stream ──

  Stream<UserProfile?> watchUserDoc(String uid) {
    return _userRef(uid).snapshots().map((u) => u.data());
  }

  // ── Writes (partial updates — only touch the specified fields) ──

  Future<void> saveCharacter(Character c, UserID uid) {
    return _rawDoc(uid).set({'character': c.toJson()}, SetOptions(merge: true));
  }

  Future<void> markTestPassed(UserID uid) {
    return _rawDoc(uid).set({'testPassed': true}, SetOptions(merge: true));
  }

  Future<void> saveSettings(UserSettings settings, UserID uid) {
    return _rawDoc(uid).set(
      {'settings': settings.toJson()},
      SetOptions(merge: true),
    );
  }

  /// Calls the `createCharacter` Cloud Function.
  /// Server computes heroType, stats, memberSince.
  Future<void> createCharacter({
    required String name,
    required String gender,
    required String skinTone,
    String? personalityCode,
    Map<String, double>? traitPercentages,
    String? focusAspect,
  }) async {
    await _functions.httpsCallable('createCharacter').call({
      'name': name,
      'gender': gender,
      'skinTone': skinTone,
      'personalityCode': personalityCode,
      'traitPercentages': traitPercentages,
      'focusAspect': focusAspect,
    });
  }

  /// Typed reference for reads (stream deserialization).
  DocumentReference<UserProfile> _userRef(UserID uid) => _firestore
      .doc(userPath(uid))
      .withConverter(
        fromFirestore: (doc, _) => UserProfile.fromJson(doc.data()!),
        toFirestore: (UserProfile prof, _) => prof.toJson(),
      );

  /// Raw reference for partial writes (avoids serializing default fields).
  DocumentReference<Map<String, dynamic>> _rawDoc(UserID uid) =>
      _firestore.doc(userPath(uid));
}

/// Singleton provider for [UserRepository].
@Riverpod(keepAlive: true)
UserRepository userRepository(Ref ref) {
  return UserRepository(
    FirebaseFirestore.instance,
    FirebaseFunctions.instanceFor(region: 'asia-south1'),
  );
}
