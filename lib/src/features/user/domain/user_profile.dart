import 'package:freezed_annotation/freezed_annotation.dart';

import '../../character/domain/character_model.dart';
import '../../tasks/features/trust/domain/trust_score.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

typedef UserID = String;

/// User settings stored in Firestore.
@freezed
abstract class UserSettings with _$UserSettings {
  const factory UserSettings({
    @Default(true) bool dailyNotifications,
    @Default(true) bool clanNotifications,
    @Default(false) bool achievementNotifications,
  }) = _UserSettings;

  factory UserSettings.fromJson(Map<String, dynamic> json) =>
      _$UserSettingsFromJson(json);
}

/// Complete user profile — maps to Firestore `/users/{uid}`.
///
/// Combines auth info, character, trust score and settings
/// into one document that is always loaded together.
@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String uid,
    String? email,
    String? displayName,
    String? photoUrl,

    /// Whether the personality test has been completed.
    @Default(false) bool testPassed,

    /// Character data (null until onboarding is complete).
    Character? character,

    /// Trust score for task verification.
    @Default(TrustScore()) TrustScore trustScore,

    /// User settings.
    @Default(UserSettings()) UserSettings settings,

    /// Clan membership.
    String? clanId,

    /// When the user first registered.
    DateTime? memberSince,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}
