// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserSettings _$UserSettingsFromJson(Map<String, dynamic> json) =>
    _UserSettings(
      dailyNotifications: json['dailyNotifications'] as bool? ?? true,
      clanNotifications: json['clanNotifications'] as bool? ?? true,
      achievementNotifications:
          json['achievementNotifications'] as bool? ?? false,
    );

Map<String, dynamic> _$UserSettingsToJson(_UserSettings instance) =>
    <String, dynamic>{
      'dailyNotifications': instance.dailyNotifications,
      'clanNotifications': instance.clanNotifications,
      'achievementNotifications': instance.achievementNotifications,
    };

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => _UserProfile(
  uid: json['uid'] as String,
  email: json['email'] as String?,
  displayName: json['displayName'] as String?,
  photoUrl: json['photoUrl'] as String?,
  testPassed: json['testPassed'] as bool? ?? false,
  character: json['character'] == null
      ? null
      : Character.fromJson(json['character'] as Map<String, dynamic>),
  trustScore: json['trustScore'] == null
      ? const TrustScore()
      : TrustScore.fromJson(json['trustScore'] as Map<String, dynamic>),
  settings: json['settings'] == null
      ? const UserSettings()
      : UserSettings.fromJson(json['settings'] as Map<String, dynamic>),
  clanId: json['clanId'] as String?,
  memberSince: json['memberSince'] == null
      ? null
      : DateTime.parse(json['memberSince'] as String),
);

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'email': instance.email,
      'displayName': instance.displayName,
      'photoUrl': instance.photoUrl,
      'testPassed': instance.testPassed,
      'character': instance.character?.toJson(),
      'trustScore': instance.trustScore.toJson(),
      'settings': instance.settings.toJson(),
      'clanId': instance.clanId,
      'memberSince': instance.memberSince?.toIso8601String(),
    };
