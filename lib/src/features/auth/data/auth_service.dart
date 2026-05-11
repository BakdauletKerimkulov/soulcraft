import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:google_sign_in/google_sign_in.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/errors/firebase_error_mapper.dart';
import '../../../core/logging/app_logger.dart';
import '../domain/app_user.dart';
import '../domain/auth_exceptions.dart';

/// Thin wrapper around [fb.FirebaseAuth] and [GoogleSignIn].
///
/// Exposes only domain types ([AppUser]) and domain exceptions.
/// SDK types never leak out.
class AuthService {
  AuthService({
    required fb.FirebaseAuth auth,
    required FirebaseErrorMapper errorMapper,
    GoogleSignIn? googleSignIn,
  })  : _auth = auth,
        _errorMapper = errorMapper,
        _googleSignIn = googleSignIn ?? GoogleSignIn();

  final fb.FirebaseAuth _auth;
  final FirebaseErrorMapper _errorMapper;
  final GoogleSignIn _googleSignIn;
  final _log = AppLogger('AuthService');

  // ── Current user ──

  Stream<AppUser?> authStateChanges() {
    return _auth.authStateChanges().asyncMap(_convert);
  }

  Future<AppUser?> currentUser() async {
    return _convert(_auth.currentUser);
  }

  /// Sync access without custom claims resolution.
  /// Use [currentUser] for the full async version with isAdmin.
  AppUser? get currentUserSync {
    final user = _auth.currentUser;
    if (user == null) return null;
    return AppUser.fromFirebase(user, isAdmin: false);
  }

  Future<AppUser?> refreshClaims() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    await user.getIdToken(true);
    return _convert(user);
  }

  // ── Email / Password ──

  Future<AppUser> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      _log.info('signInWithEmailAndPassword', data: {'email': _maskEmail(email)});
      final cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = await _convert(cred.user);
      if (user == null) {
        throw const UnknownException('Sign in returned null user');
      }
      return user;
    } on fb.FirebaseAuthException catch (e, st) {
      throw _errorMapper.mapAuth(e, st);
    } on AppException {
      rethrow;
    } catch (e, st) {
      throw _errorMapper.mapUnknown(e, st);
    }
  }

  Future<AppUser> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      _log.info('createUserWithEmailAndPassword', data: {'email': _maskEmail(email)});
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = await _convert(cred.user);
      if (user == null) {
        throw const UnknownException('Sign up returned null user');
      }
      return user;
    } on fb.FirebaseAuthException catch (e, st) {
      throw _errorMapper.mapAuth(e, st);
    } on AppException {
      rethrow;
    } catch (e, st) {
      throw _errorMapper.mapUnknown(e, st);
    }
  }

  // ── Google Sign-In ──

  Future<AppUser> signInWithGoogle() async {
    try {
      _log.info('signInWithGoogle: starting');
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw const AuthCancelledException();
      }

      final googleAuth = await googleUser.authentication;
      final credential = fb.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final cred = await _auth.signInWithCredential(credential);
      final user = await _convert(cred.user);
      if (user == null) {
        throw const UnknownException('Google sign-in returned null user');
      }
      return user;
    } on fb.FirebaseAuthException catch (e, st) {
      throw _errorMapper.mapAuth(e, st);
    } on AppException {
      rethrow;
    } catch (e, st) {
      throw _errorMapper.mapUnknown(e, st);
    }
  }

  // ── Sign Out ──

  Future<void> signOut() async {
    _log.info('signOut');
    try {
      await _googleSignIn.signOut();
    } catch (e) {
      _log.warning('Google sign-out failed (ignored)', error: e);
    }
    try {
      await _auth.signOut();
    } on fb.FirebaseAuthException catch (e, st) {
      throw _errorMapper.mapAuth(e, st);
    }
  }

  // ── Password reset ──

  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on fb.FirebaseAuthException catch (e, st) {
      throw _errorMapper.mapAuth(e, st);
    }
  }

  // ── Internal ──

  Future<AppUser?> _convert(fb.User? user) async {
    if (user == null) return null;
    try {
      final tokenResult = await user.getIdTokenResult();
      final isAdmin = tokenResult.claims?['admin'] == true;
      return AppUser.fromFirebase(user, isAdmin: isAdmin);
    } on fb.FirebaseAuthException catch (e) {
      // Cached token for a deleted user — sign out gracefully.
      _log.warning('Token refresh failed (${e.code}), signing out');
      await _auth.signOut();
      return null;
    }
  }

  String _maskEmail(String email) {
    final at = email.indexOf('@');
    if (at <= 1) return '***';
    return '${email[0]}***${email.substring(at)}';
  }
}
