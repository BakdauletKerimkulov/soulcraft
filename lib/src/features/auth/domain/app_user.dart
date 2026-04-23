import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';

typedef UserId = String;

// Keep old typedef for backward compatibility during migration.
typedef UserID = String;

/// Domain representation of an authenticated user.
@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required UserId uid,
    String? email,
    String? displayName,
    String? photoUrl,
    @Default(false) bool emailVerified,
    @Default(false) bool isAdmin,
  }) = _AppUser;

  /// Construct from a Firebase [fb.User] plus decoded ID token claims.
  factory AppUser.fromFirebase(fb.User user, {required bool isAdmin}) {
    return AppUser(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoURL,
      emailVerified: user.emailVerified,
      isAdmin: isAdmin,
    );
  }
}
