import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/errors/firebase_error_mapper.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../../../core/logging/app_logger.dart';
import '../../character/domain/character_model.dart';
import '../domain/user_profile.dart';

part 'user_repository.g.dart';

/// Repository for user profile data.
///
/// ## Reads
/// Use [watchUserDoc] for streams. [getProfile] for one-shot reads.
///
/// ## Writes
/// Only client-allowed fields: [markTestPassed], [saveSettings].
/// Server-owned fields (coins, exp, level, trustScore, character)
/// are written by Cloud Functions only.
class UserRepository {
  UserRepository(this._firestore, this._functions, this._errorMapper);

  final FirebaseFirestore _firestore;
  final FirebaseFunctions _functions;
  final FirebaseErrorMapper _errorMapper;
  final _log = AppLogger('UserRepository');

  // ── Reads ──

  Stream<UserProfile?> watchUserDoc(String uid) {
    return _userRef(uid).snapshots().map((snap) => snap.data()).handleError(
      (Object e, StackTrace st) {
        if (e is FirebaseException) throw _errorMapper.mapFirestore(e, st);
        throw _errorMapper.mapUnknown(e, st);
      },
    );
  }

  Future<UserProfile?> getProfile(String uid) async {
    try {
      final snap = await _userRef(uid).get();
      return snap.data();
    } on FirebaseException catch (e, st) {
      throw _errorMapper.mapFirestore(e, st);
    }
  }

  // ── Writes (client-allowed only) ──

  Future<void> markTestPassed(UserID uid) async {
    _log.info('markTestPassed', data: {'uid': uid});
    try {
      await _rawDoc(uid).update({'testPassed': true});
    } on FirebaseException catch (e, st) {
      throw _errorMapper.mapFirestore(e, st);
    }
  }

  Future<void> saveSettings(UserSettings settings, UserID uid) async {
    _log.info('saveSettings', data: {'uid': uid});
    try {
      await _rawDoc(uid).update({'settings': settings.toJson()});
    } on FirebaseException catch (e, st) {
      throw _errorMapper.mapFirestore(e, st);
    }
  }

  /// Partial update of character fields (e.g. rename, equip skin).
  /// Server-owned fields (coins, exp, level, stats) should not be
  /// written from client — security rules will reject them.
  Future<void> saveCharacter(Character c, UserID uid) async {
    try {
      await _rawDoc(uid).set(
        {'character': c.toJson()},
        SetOptions(merge: true),
      );
    } on FirebaseException catch (e, st) {
      throw _errorMapper.mapFirestore(e, st);
    }
  }

  /// Calls the `createCharacter` Cloud Function.
  Future<void> createCharacter({
    required String name,
    required String gender,
    required String skinTone,
    String? personalityCode,
    Map<String, double>? traitPercentages,
    String? focusAspect,
  }) async {
    try {
      await _functions.httpsCallable('createCharacter').call({
        'name': name,
        'gender': gender,
        'skinTone': skinTone,
        if (personalityCode != null) 'personalityCode': personalityCode,
        if (traitPercentages != null) 'traitPercentages': traitPercentages,
        if (focusAspect != null) 'focusAspect': focusAspect,
      });
    } on FirebaseFunctionsException catch (e, st) {
      throw _errorMapper.mapFunctions(e, st);
    }
  }

  // ── Refs ──

  DocumentReference<UserProfile> _userRef(UserID uid) => _firestore
      .doc('users/$uid')
      .withConverter(
        fromFirestore: (doc, _) => UserProfile.fromJson(doc.data()!),
        toFirestore: (UserProfile prof, _) => prof.toJson(),
      );

  DocumentReference<Map<String, dynamic>> _rawDoc(UserID uid) =>
      _firestore.doc('users/$uid');
}

@Riverpod(keepAlive: true)
UserRepository userRepository(Ref ref) {
  return UserRepository(
    ref.watch(firestoreProvider),
    ref.watch(firebaseFunctionsProvider),
    ref.watch(firebaseErrorMapperProvider),
  );
}
