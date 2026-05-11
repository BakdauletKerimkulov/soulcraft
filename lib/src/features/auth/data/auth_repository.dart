import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/errors/firebase_error_mapper.dart';
import '../../../core/logging/app_logger.dart';
import '../domain/app_user.dart';
import 'auth_service.dart';

/// Composes auth + Firestore operations that must happen together.
///
/// Example: [signUp] creates auth user AND Firestore user document.
/// If Firestore write fails, rolls back auth user.
class AuthRepository {
  AuthRepository({
    required AuthService authService,
    required FirebaseFirestore firestore,
    required FirebaseErrorMapper errorMapper,
  })  : _auth = authService,
        _firestore = firestore,
        _errorMapper = errorMapper;

  final AuthService _auth;
  final FirebaseFirestore _firestore;
  final FirebaseErrorMapper _errorMapper;
  final _log = AppLogger('AuthRepository');

  // ── Sign up ──

  Future<AppUser> signUp({
    required String email,
    required String password,
  }) async {
    final user = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    try {
      await _createUserDocument(user.uid);
      _log.info('signUp completed', data: {'uid': user.uid});
      return user;
    } catch (e, st) {
      _log.error(
        'Failed to create user doc, rolling back auth user',
        error: e,
        stackTrace: st,
        data: {'uid': user.uid},
      );
      try {
        await _auth.signOut();
      } catch (_) { /* best-effort sign-out during error recovery */ }
      throw _errorMapper.mapUnknown(e, st);
    }
  }

  // ── Sign in ──

  Future<AppUser> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final user = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    await _ensureUserDocument(user.uid);
    return user;
  }

  Future<AppUser> signInWithGoogle() async {
    final user = await _auth.signInWithGoogle();
    await _ensureUserDocument(user.uid);
    return user;
  }

  // ── Other ──

  Future<void> signOut() => _auth.signOut();

  Future<void> sendPasswordResetEmail(String email) =>
      _auth.sendPasswordResetEmail(email);

  Stream<AppUser?> authStateChanges() => _auth.authStateChanges();

  /// Sync access to current user (without custom claims).
  /// Prefer [currentUserIdProvider] in new code.
  AppUser? get currentUser => _auth.currentUserSync;

  Future<AppUser?> refreshClaims() => _auth.refreshClaims();

  // ── Internal ──

  Future<void> _createUserDocument(UserId uid) async {
    try {
      await _firestore.doc('users/$uid').set({
        'uid': uid,
        'testPassed': false,
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } on FirebaseException catch (e, st) {
      throw _errorMapper.mapFirestore(e, st);
    }
  }

  Future<void> _ensureUserDocument(UserId uid) async {
    try {
      final snap = await _firestore.doc('users/$uid').get();
      if (!snap.exists) {
        _log.warning('User doc missing for $uid, creating');
        await _createUserDocument(uid);
      }
    } on FirebaseException catch (e, st) {
      throw _errorMapper.mapFirestore(e, st);
    }
  }
}
