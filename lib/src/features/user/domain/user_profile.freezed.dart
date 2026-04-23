// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserSettings {

 bool get dailyNotifications; bool get clanNotifications; bool get achievementNotifications;
/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSettingsCopyWith<UserSettings> get copyWith => _$UserSettingsCopyWithImpl<UserSettings>(this as UserSettings, _$identity);

  /// Serializes this UserSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSettings&&(identical(other.dailyNotifications, dailyNotifications) || other.dailyNotifications == dailyNotifications)&&(identical(other.clanNotifications, clanNotifications) || other.clanNotifications == clanNotifications)&&(identical(other.achievementNotifications, achievementNotifications) || other.achievementNotifications == achievementNotifications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dailyNotifications,clanNotifications,achievementNotifications);

@override
String toString() {
  return 'UserSettings(dailyNotifications: $dailyNotifications, clanNotifications: $clanNotifications, achievementNotifications: $achievementNotifications)';
}


}

/// @nodoc
abstract mixin class $UserSettingsCopyWith<$Res>  {
  factory $UserSettingsCopyWith(UserSettings value, $Res Function(UserSettings) _then) = _$UserSettingsCopyWithImpl;
@useResult
$Res call({
 bool dailyNotifications, bool clanNotifications, bool achievementNotifications
});




}
/// @nodoc
class _$UserSettingsCopyWithImpl<$Res>
    implements $UserSettingsCopyWith<$Res> {
  _$UserSettingsCopyWithImpl(this._self, this._then);

  final UserSettings _self;
  final $Res Function(UserSettings) _then;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dailyNotifications = null,Object? clanNotifications = null,Object? achievementNotifications = null,}) {
  return _then(_self.copyWith(
dailyNotifications: null == dailyNotifications ? _self.dailyNotifications : dailyNotifications // ignore: cast_nullable_to_non_nullable
as bool,clanNotifications: null == clanNotifications ? _self.clanNotifications : clanNotifications // ignore: cast_nullable_to_non_nullable
as bool,achievementNotifications: null == achievementNotifications ? _self.achievementNotifications : achievementNotifications // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UserSettings].
extension UserSettingsPatterns on UserSettings {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSettings value)  $default,){
final _that = this;
switch (_that) {
case _UserSettings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSettings value)?  $default,){
final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool dailyNotifications,  bool clanNotifications,  bool achievementNotifications)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that.dailyNotifications,_that.clanNotifications,_that.achievementNotifications);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool dailyNotifications,  bool clanNotifications,  bool achievementNotifications)  $default,) {final _that = this;
switch (_that) {
case _UserSettings():
return $default(_that.dailyNotifications,_that.clanNotifications,_that.achievementNotifications);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool dailyNotifications,  bool clanNotifications,  bool achievementNotifications)?  $default,) {final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that.dailyNotifications,_that.clanNotifications,_that.achievementNotifications);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserSettings implements UserSettings {
  const _UserSettings({this.dailyNotifications = true, this.clanNotifications = true, this.achievementNotifications = false});
  factory _UserSettings.fromJson(Map<String, dynamic> json) => _$UserSettingsFromJson(json);

@override@JsonKey() final  bool dailyNotifications;
@override@JsonKey() final  bool clanNotifications;
@override@JsonKey() final  bool achievementNotifications;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSettingsCopyWith<_UserSettings> get copyWith => __$UserSettingsCopyWithImpl<_UserSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSettings&&(identical(other.dailyNotifications, dailyNotifications) || other.dailyNotifications == dailyNotifications)&&(identical(other.clanNotifications, clanNotifications) || other.clanNotifications == clanNotifications)&&(identical(other.achievementNotifications, achievementNotifications) || other.achievementNotifications == achievementNotifications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dailyNotifications,clanNotifications,achievementNotifications);

@override
String toString() {
  return 'UserSettings(dailyNotifications: $dailyNotifications, clanNotifications: $clanNotifications, achievementNotifications: $achievementNotifications)';
}


}

/// @nodoc
abstract mixin class _$UserSettingsCopyWith<$Res> implements $UserSettingsCopyWith<$Res> {
  factory _$UserSettingsCopyWith(_UserSettings value, $Res Function(_UserSettings) _then) = __$UserSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool dailyNotifications, bool clanNotifications, bool achievementNotifications
});




}
/// @nodoc
class __$UserSettingsCopyWithImpl<$Res>
    implements _$UserSettingsCopyWith<$Res> {
  __$UserSettingsCopyWithImpl(this._self, this._then);

  final _UserSettings _self;
  final $Res Function(_UserSettings) _then;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dailyNotifications = null,Object? clanNotifications = null,Object? achievementNotifications = null,}) {
  return _then(_UserSettings(
dailyNotifications: null == dailyNotifications ? _self.dailyNotifications : dailyNotifications // ignore: cast_nullable_to_non_nullable
as bool,clanNotifications: null == clanNotifications ? _self.clanNotifications : clanNotifications // ignore: cast_nullable_to_non_nullable
as bool,achievementNotifications: null == achievementNotifications ? _self.achievementNotifications : achievementNotifications // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$UserProfile {

 String get uid; String? get email; String? get displayName; String? get photoUrl; bool get testPassed;/// Character data (null until onboarding is complete).
 Character? get character; TrustScore get trustScore; UserSettings get settings; String? get clanId;@NullableTimestampConverter() DateTime? get createdAt;@NullableTimestampConverter() DateTime? get memberSince;
/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProfileCopyWith<UserProfile> get copyWith => _$UserProfileCopyWithImpl<UserProfile>(this as UserProfile, _$identity);

  /// Serializes this UserProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProfile&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.email, email) || other.email == email)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.testPassed, testPassed) || other.testPassed == testPassed)&&(identical(other.character, character) || other.character == character)&&(identical(other.trustScore, trustScore) || other.trustScore == trustScore)&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.clanId, clanId) || other.clanId == clanId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.memberSince, memberSince) || other.memberSince == memberSince));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uid,email,displayName,photoUrl,testPassed,character,trustScore,settings,clanId,createdAt,memberSince);

@override
String toString() {
  return 'UserProfile(uid: $uid, email: $email, displayName: $displayName, photoUrl: $photoUrl, testPassed: $testPassed, character: $character, trustScore: $trustScore, settings: $settings, clanId: $clanId, createdAt: $createdAt, memberSince: $memberSince)';
}


}

/// @nodoc
abstract mixin class $UserProfileCopyWith<$Res>  {
  factory $UserProfileCopyWith(UserProfile value, $Res Function(UserProfile) _then) = _$UserProfileCopyWithImpl;
@useResult
$Res call({
 String uid, String? email, String? displayName, String? photoUrl, bool testPassed, Character? character, TrustScore trustScore, UserSettings settings, String? clanId,@NullableTimestampConverter() DateTime? createdAt,@NullableTimestampConverter() DateTime? memberSince
});


$CharacterCopyWith<$Res>? get character;$TrustScoreCopyWith<$Res> get trustScore;$UserSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$UserProfileCopyWithImpl<$Res>
    implements $UserProfileCopyWith<$Res> {
  _$UserProfileCopyWithImpl(this._self, this._then);

  final UserProfile _self;
  final $Res Function(UserProfile) _then;

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uid = null,Object? email = freezed,Object? displayName = freezed,Object? photoUrl = freezed,Object? testPassed = null,Object? character = freezed,Object? trustScore = null,Object? settings = null,Object? clanId = freezed,Object? createdAt = freezed,Object? memberSince = freezed,}) {
  return _then(_self.copyWith(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,testPassed: null == testPassed ? _self.testPassed : testPassed // ignore: cast_nullable_to_non_nullable
as bool,character: freezed == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as Character?,trustScore: null == trustScore ? _self.trustScore : trustScore // ignore: cast_nullable_to_non_nullable
as TrustScore,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as UserSettings,clanId: freezed == clanId ? _self.clanId : clanId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,memberSince: freezed == memberSince ? _self.memberSince : memberSince // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterCopyWith<$Res>? get character {
    if (_self.character == null) {
    return null;
  }

  return $CharacterCopyWith<$Res>(_self.character!, (value) {
    return _then(_self.copyWith(character: value));
  });
}/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrustScoreCopyWith<$Res> get trustScore {
  
  return $TrustScoreCopyWith<$Res>(_self.trustScore, (value) {
    return _then(_self.copyWith(trustScore: value));
  });
}/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserSettingsCopyWith<$Res> get settings {
  
  return $UserSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserProfile].
extension UserProfilePatterns on UserProfile {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProfile value)  $default,){
final _that = this;
switch (_that) {
case _UserProfile():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProfile value)?  $default,){
final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uid,  String? email,  String? displayName,  String? photoUrl,  bool testPassed,  Character? character,  TrustScore trustScore,  UserSettings settings,  String? clanId, @NullableTimestampConverter()  DateTime? createdAt, @NullableTimestampConverter()  DateTime? memberSince)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
return $default(_that.uid,_that.email,_that.displayName,_that.photoUrl,_that.testPassed,_that.character,_that.trustScore,_that.settings,_that.clanId,_that.createdAt,_that.memberSince);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uid,  String? email,  String? displayName,  String? photoUrl,  bool testPassed,  Character? character,  TrustScore trustScore,  UserSettings settings,  String? clanId, @NullableTimestampConverter()  DateTime? createdAt, @NullableTimestampConverter()  DateTime? memberSince)  $default,) {final _that = this;
switch (_that) {
case _UserProfile():
return $default(_that.uid,_that.email,_that.displayName,_that.photoUrl,_that.testPassed,_that.character,_that.trustScore,_that.settings,_that.clanId,_that.createdAt,_that.memberSince);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uid,  String? email,  String? displayName,  String? photoUrl,  bool testPassed,  Character? character,  TrustScore trustScore,  UserSettings settings,  String? clanId, @NullableTimestampConverter()  DateTime? createdAt, @NullableTimestampConverter()  DateTime? memberSince)?  $default,) {final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
return $default(_that.uid,_that.email,_that.displayName,_that.photoUrl,_that.testPassed,_that.character,_that.trustScore,_that.settings,_that.clanId,_that.createdAt,_that.memberSince);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserProfile extends UserProfile {
  const _UserProfile({required this.uid, this.email, this.displayName, this.photoUrl, this.testPassed = false, this.character, this.trustScore = const TrustScore(), this.settings = const UserSettings(), this.clanId, @NullableTimestampConverter() this.createdAt, @NullableTimestampConverter() this.memberSince}): super._();
  factory _UserProfile.fromJson(Map<String, dynamic> json) => _$UserProfileFromJson(json);

@override final  String uid;
@override final  String? email;
@override final  String? displayName;
@override final  String? photoUrl;
@override@JsonKey() final  bool testPassed;
/// Character data (null until onboarding is complete).
@override final  Character? character;
@override@JsonKey() final  TrustScore trustScore;
@override@JsonKey() final  UserSettings settings;
@override final  String? clanId;
@override@NullableTimestampConverter() final  DateTime? createdAt;
@override@NullableTimestampConverter() final  DateTime? memberSince;

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProfileCopyWith<_UserProfile> get copyWith => __$UserProfileCopyWithImpl<_UserProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProfile&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.email, email) || other.email == email)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.testPassed, testPassed) || other.testPassed == testPassed)&&(identical(other.character, character) || other.character == character)&&(identical(other.trustScore, trustScore) || other.trustScore == trustScore)&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.clanId, clanId) || other.clanId == clanId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.memberSince, memberSince) || other.memberSince == memberSince));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uid,email,displayName,photoUrl,testPassed,character,trustScore,settings,clanId,createdAt,memberSince);

@override
String toString() {
  return 'UserProfile(uid: $uid, email: $email, displayName: $displayName, photoUrl: $photoUrl, testPassed: $testPassed, character: $character, trustScore: $trustScore, settings: $settings, clanId: $clanId, createdAt: $createdAt, memberSince: $memberSince)';
}


}

/// @nodoc
abstract mixin class _$UserProfileCopyWith<$Res> implements $UserProfileCopyWith<$Res> {
  factory _$UserProfileCopyWith(_UserProfile value, $Res Function(_UserProfile) _then) = __$UserProfileCopyWithImpl;
@override @useResult
$Res call({
 String uid, String? email, String? displayName, String? photoUrl, bool testPassed, Character? character, TrustScore trustScore, UserSettings settings, String? clanId,@NullableTimestampConverter() DateTime? createdAt,@NullableTimestampConverter() DateTime? memberSince
});


@override $CharacterCopyWith<$Res>? get character;@override $TrustScoreCopyWith<$Res> get trustScore;@override $UserSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$UserProfileCopyWithImpl<$Res>
    implements _$UserProfileCopyWith<$Res> {
  __$UserProfileCopyWithImpl(this._self, this._then);

  final _UserProfile _self;
  final $Res Function(_UserProfile) _then;

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uid = null,Object? email = freezed,Object? displayName = freezed,Object? photoUrl = freezed,Object? testPassed = null,Object? character = freezed,Object? trustScore = null,Object? settings = null,Object? clanId = freezed,Object? createdAt = freezed,Object? memberSince = freezed,}) {
  return _then(_UserProfile(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,testPassed: null == testPassed ? _self.testPassed : testPassed // ignore: cast_nullable_to_non_nullable
as bool,character: freezed == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as Character?,trustScore: null == trustScore ? _self.trustScore : trustScore // ignore: cast_nullable_to_non_nullable
as TrustScore,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as UserSettings,clanId: freezed == clanId ? _self.clanId : clanId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,memberSince: freezed == memberSince ? _self.memberSince : memberSince // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterCopyWith<$Res>? get character {
    if (_self.character == null) {
    return null;
  }

  return $CharacterCopyWith<$Res>(_self.character!, (value) {
    return _then(_self.copyWith(character: value));
  });
}/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrustScoreCopyWith<$Res> get trustScore {
  
  return $TrustScoreCopyWith<$Res>(_self.trustScore, (value) {
    return _then(_self.copyWith(trustScore: value));
  });
}/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserSettingsCopyWith<$Res> get settings {
  
  return $UserSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
