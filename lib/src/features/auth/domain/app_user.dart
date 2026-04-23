typedef UserID = String;

/// App user model — thin wrapper around Firebase User.
class AppUser {
  const AppUser({
    required this.uid,
    this.email,
    this.displayName,
    this.photoUrl,
    this.emailVerified = false,
  });

  final UserID uid;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final bool emailVerified;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppUser && other.uid == uid && other.email == email;

  @override
  int get hashCode => uid.hashCode ^ email.hashCode;

  @override
  String toString() => 'AppUser(uid: $uid, email: $email)';
}
