import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/json/timestamp_converter.dart';
import '../../character/domain/character_model.dart';
import '../../tasks/features/trust/domain/trust_score.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

// Keep old typedef for backward compatibility.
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
@freezed
abstract class UserProfile with _$UserProfile {
  const UserProfile._();

  const factory UserProfile({
    required String uid,
    String? email,
    String? displayName,
    String? photoUrl,

    @Default(false) bool testPassed,

    /// Character data (null until onboarding is complete).
    Character? character,

    @Default(TrustScore()) TrustScore trustScore,

    @Default(UserSettings()) UserSettings settings,

    String? clanId,

    @NullableTimestampConverter() DateTime? createdAt,
    @NullableTimestampConverter() DateTime? memberSince,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  // ── Derived getters ──

  bool get isOnboarded => testPassed && character != null;
  bool get hasCharacter => character != null;
}
