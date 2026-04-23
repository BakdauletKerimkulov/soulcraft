// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Stats {

 int get focus; int get communication; int get creativity; int get physical; int get family;
/// Create a copy of Stats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsCopyWith<Stats> get copyWith => _$StatsCopyWithImpl<Stats>(this as Stats, _$identity);

  /// Serializes this Stats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Stats&&(identical(other.focus, focus) || other.focus == focus)&&(identical(other.communication, communication) || other.communication == communication)&&(identical(other.creativity, creativity) || other.creativity == creativity)&&(identical(other.physical, physical) || other.physical == physical)&&(identical(other.family, family) || other.family == family));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,focus,communication,creativity,physical,family);

@override
String toString() {
  return 'Stats(focus: $focus, communication: $communication, creativity: $creativity, physical: $physical, family: $family)';
}


}

/// @nodoc
abstract mixin class $StatsCopyWith<$Res>  {
  factory $StatsCopyWith(Stats value, $Res Function(Stats) _then) = _$StatsCopyWithImpl;
@useResult
$Res call({
 int focus, int communication, int creativity, int physical, int family
});




}
/// @nodoc
class _$StatsCopyWithImpl<$Res>
    implements $StatsCopyWith<$Res> {
  _$StatsCopyWithImpl(this._self, this._then);

  final Stats _self;
  final $Res Function(Stats) _then;

/// Create a copy of Stats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? focus = null,Object? communication = null,Object? creativity = null,Object? physical = null,Object? family = null,}) {
  return _then(_self.copyWith(
focus: null == focus ? _self.focus : focus // ignore: cast_nullable_to_non_nullable
as int,communication: null == communication ? _self.communication : communication // ignore: cast_nullable_to_non_nullable
as int,creativity: null == creativity ? _self.creativity : creativity // ignore: cast_nullable_to_non_nullable
as int,physical: null == physical ? _self.physical : physical // ignore: cast_nullable_to_non_nullable
as int,family: null == family ? _self.family : family // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Stats].
extension StatsPatterns on Stats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Stats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Stats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Stats value)  $default,){
final _that = this;
switch (_that) {
case _Stats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Stats value)?  $default,){
final _that = this;
switch (_that) {
case _Stats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int focus,  int communication,  int creativity,  int physical,  int family)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Stats() when $default != null:
return $default(_that.focus,_that.communication,_that.creativity,_that.physical,_that.family);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int focus,  int communication,  int creativity,  int physical,  int family)  $default,) {final _that = this;
switch (_that) {
case _Stats():
return $default(_that.focus,_that.communication,_that.creativity,_that.physical,_that.family);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int focus,  int communication,  int creativity,  int physical,  int family)?  $default,) {final _that = this;
switch (_that) {
case _Stats() when $default != null:
return $default(_that.focus,_that.communication,_that.creativity,_that.physical,_that.family);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Stats implements Stats {
  const _Stats({this.focus = 10, this.communication = 10, this.creativity = 10, this.physical = 10, this.family = 10});
  factory _Stats.fromJson(Map<String, dynamic> json) => _$StatsFromJson(json);

@override@JsonKey() final  int focus;
@override@JsonKey() final  int communication;
@override@JsonKey() final  int creativity;
@override@JsonKey() final  int physical;
@override@JsonKey() final  int family;

/// Create a copy of Stats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsCopyWith<_Stats> get copyWith => __$StatsCopyWithImpl<_Stats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Stats&&(identical(other.focus, focus) || other.focus == focus)&&(identical(other.communication, communication) || other.communication == communication)&&(identical(other.creativity, creativity) || other.creativity == creativity)&&(identical(other.physical, physical) || other.physical == physical)&&(identical(other.family, family) || other.family == family));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,focus,communication,creativity,physical,family);

@override
String toString() {
  return 'Stats(focus: $focus, communication: $communication, creativity: $creativity, physical: $physical, family: $family)';
}


}

/// @nodoc
abstract mixin class _$StatsCopyWith<$Res> implements $StatsCopyWith<$Res> {
  factory _$StatsCopyWith(_Stats value, $Res Function(_Stats) _then) = __$StatsCopyWithImpl;
@override @useResult
$Res call({
 int focus, int communication, int creativity, int physical, int family
});




}
/// @nodoc
class __$StatsCopyWithImpl<$Res>
    implements _$StatsCopyWith<$Res> {
  __$StatsCopyWithImpl(this._self, this._then);

  final _Stats _self;
  final $Res Function(_Stats) _then;

/// Create a copy of Stats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? focus = null,Object? communication = null,Object? creativity = null,Object? physical = null,Object? family = null,}) {
  return _then(_Stats(
focus: null == focus ? _self.focus : focus // ignore: cast_nullable_to_non_nullable
as int,communication: null == communication ? _self.communication : communication // ignore: cast_nullable_to_non_nullable
as int,creativity: null == creativity ? _self.creativity : creativity // ignore: cast_nullable_to_non_nullable
as int,physical: null == physical ? _self.physical : physical // ignore: cast_nullable_to_non_nullable
as int,family: null == family ? _self.family : family // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Character {

 String get name; Gender get gender; HeroType get heroType; String get skinTone; int get level; int get exp; int get coins; int get premiumCoins; bool get isPremium; String? get equippedSkin; Stats get stats; String? get memberSince; String? get personalityCode; Map<String, double>? get traitPercentages; String? get focusAspect;
/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterCopyWith<Character> get copyWith => _$CharacterCopyWithImpl<Character>(this as Character, _$identity);

  /// Serializes this Character to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Character&&(identical(other.name, name) || other.name == name)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.heroType, heroType) || other.heroType == heroType)&&(identical(other.skinTone, skinTone) || other.skinTone == skinTone)&&(identical(other.level, level) || other.level == level)&&(identical(other.exp, exp) || other.exp == exp)&&(identical(other.coins, coins) || other.coins == coins)&&(identical(other.premiumCoins, premiumCoins) || other.premiumCoins == premiumCoins)&&(identical(other.isPremium, isPremium) || other.isPremium == isPremium)&&(identical(other.equippedSkin, equippedSkin) || other.equippedSkin == equippedSkin)&&(identical(other.stats, stats) || other.stats == stats)&&(identical(other.memberSince, memberSince) || other.memberSince == memberSince)&&(identical(other.personalityCode, personalityCode) || other.personalityCode == personalityCode)&&const DeepCollectionEquality().equals(other.traitPercentages, traitPercentages)&&(identical(other.focusAspect, focusAspect) || other.focusAspect == focusAspect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,gender,heroType,skinTone,level,exp,coins,premiumCoins,isPremium,equippedSkin,stats,memberSince,personalityCode,const DeepCollectionEquality().hash(traitPercentages),focusAspect);

@override
String toString() {
  return 'Character(name: $name, gender: $gender, heroType: $heroType, skinTone: $skinTone, level: $level, exp: $exp, coins: $coins, premiumCoins: $premiumCoins, isPremium: $isPremium, equippedSkin: $equippedSkin, stats: $stats, memberSince: $memberSince, personalityCode: $personalityCode, traitPercentages: $traitPercentages, focusAspect: $focusAspect)';
}


}

/// @nodoc
abstract mixin class $CharacterCopyWith<$Res>  {
  factory $CharacterCopyWith(Character value, $Res Function(Character) _then) = _$CharacterCopyWithImpl;
@useResult
$Res call({
 String name, Gender gender, HeroType heroType, String skinTone, int level, int exp, int coins, int premiumCoins, bool isPremium, String? equippedSkin, Stats stats, String? memberSince, String? personalityCode, Map<String, double>? traitPercentages, String? focusAspect
});


$StatsCopyWith<$Res> get stats;

}
/// @nodoc
class _$CharacterCopyWithImpl<$Res>
    implements $CharacterCopyWith<$Res> {
  _$CharacterCopyWithImpl(this._self, this._then);

  final Character _self;
  final $Res Function(Character) _then;

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? gender = null,Object? heroType = null,Object? skinTone = null,Object? level = null,Object? exp = null,Object? coins = null,Object? premiumCoins = null,Object? isPremium = null,Object? equippedSkin = freezed,Object? stats = null,Object? memberSince = freezed,Object? personalityCode = freezed,Object? traitPercentages = freezed,Object? focusAspect = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as Gender,heroType: null == heroType ? _self.heroType : heroType // ignore: cast_nullable_to_non_nullable
as HeroType,skinTone: null == skinTone ? _self.skinTone : skinTone // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,exp: null == exp ? _self.exp : exp // ignore: cast_nullable_to_non_nullable
as int,coins: null == coins ? _self.coins : coins // ignore: cast_nullable_to_non_nullable
as int,premiumCoins: null == premiumCoins ? _self.premiumCoins : premiumCoins // ignore: cast_nullable_to_non_nullable
as int,isPremium: null == isPremium ? _self.isPremium : isPremium // ignore: cast_nullable_to_non_nullable
as bool,equippedSkin: freezed == equippedSkin ? _self.equippedSkin : equippedSkin // ignore: cast_nullable_to_non_nullable
as String?,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as Stats,memberSince: freezed == memberSince ? _self.memberSince : memberSince // ignore: cast_nullable_to_non_nullable
as String?,personalityCode: freezed == personalityCode ? _self.personalityCode : personalityCode // ignore: cast_nullable_to_non_nullable
as String?,traitPercentages: freezed == traitPercentages ? _self.traitPercentages : traitPercentages // ignore: cast_nullable_to_non_nullable
as Map<String, double>?,focusAspect: freezed == focusAspect ? _self.focusAspect : focusAspect // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatsCopyWith<$Res> get stats {
  
  return $StatsCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [Character].
extension CharacterPatterns on Character {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Character value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Character() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Character value)  $default,){
final _that = this;
switch (_that) {
case _Character():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Character value)?  $default,){
final _that = this;
switch (_that) {
case _Character() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  Gender gender,  HeroType heroType,  String skinTone,  int level,  int exp,  int coins,  int premiumCoins,  bool isPremium,  String? equippedSkin,  Stats stats,  String? memberSince,  String? personalityCode,  Map<String, double>? traitPercentages,  String? focusAspect)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Character() when $default != null:
return $default(_that.name,_that.gender,_that.heroType,_that.skinTone,_that.level,_that.exp,_that.coins,_that.premiumCoins,_that.isPremium,_that.equippedSkin,_that.stats,_that.memberSince,_that.personalityCode,_that.traitPercentages,_that.focusAspect);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  Gender gender,  HeroType heroType,  String skinTone,  int level,  int exp,  int coins,  int premiumCoins,  bool isPremium,  String? equippedSkin,  Stats stats,  String? memberSince,  String? personalityCode,  Map<String, double>? traitPercentages,  String? focusAspect)  $default,) {final _that = this;
switch (_that) {
case _Character():
return $default(_that.name,_that.gender,_that.heroType,_that.skinTone,_that.level,_that.exp,_that.coins,_that.premiumCoins,_that.isPremium,_that.equippedSkin,_that.stats,_that.memberSince,_that.personalityCode,_that.traitPercentages,_that.focusAspect);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  Gender gender,  HeroType heroType,  String skinTone,  int level,  int exp,  int coins,  int premiumCoins,  bool isPremium,  String? equippedSkin,  Stats stats,  String? memberSince,  String? personalityCode,  Map<String, double>? traitPercentages,  String? focusAspect)?  $default,) {final _that = this;
switch (_that) {
case _Character() when $default != null:
return $default(_that.name,_that.gender,_that.heroType,_that.skinTone,_that.level,_that.exp,_that.coins,_that.premiumCoins,_that.isPremium,_that.equippedSkin,_that.stats,_that.memberSince,_that.personalityCode,_that.traitPercentages,_that.focusAspect);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Character extends Character {
  const _Character({required this.name, this.gender = Gender.male, this.heroType = HeroType.warrior, this.skinTone = 'light', this.level = 1, this.exp = 0, this.coins = 100, this.premiumCoins = 0, this.isPremium = false, this.equippedSkin, this.stats = const Stats(), this.memberSince, this.personalityCode, final  Map<String, double>? traitPercentages, this.focusAspect}): _traitPercentages = traitPercentages,super._();
  factory _Character.fromJson(Map<String, dynamic> json) => _$CharacterFromJson(json);

@override final  String name;
@override@JsonKey() final  Gender gender;
@override@JsonKey() final  HeroType heroType;
@override@JsonKey() final  String skinTone;
@override@JsonKey() final  int level;
@override@JsonKey() final  int exp;
@override@JsonKey() final  int coins;
@override@JsonKey() final  int premiumCoins;
@override@JsonKey() final  bool isPremium;
@override final  String? equippedSkin;
@override@JsonKey() final  Stats stats;
@override final  String? memberSince;
@override final  String? personalityCode;
 final  Map<String, double>? _traitPercentages;
@override Map<String, double>? get traitPercentages {
  final value = _traitPercentages;
  if (value == null) return null;
  if (_traitPercentages is EqualUnmodifiableMapView) return _traitPercentages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  String? focusAspect;

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterCopyWith<_Character> get copyWith => __$CharacterCopyWithImpl<_Character>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CharacterToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Character&&(identical(other.name, name) || other.name == name)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.heroType, heroType) || other.heroType == heroType)&&(identical(other.skinTone, skinTone) || other.skinTone == skinTone)&&(identical(other.level, level) || other.level == level)&&(identical(other.exp, exp) || other.exp == exp)&&(identical(other.coins, coins) || other.coins == coins)&&(identical(other.premiumCoins, premiumCoins) || other.premiumCoins == premiumCoins)&&(identical(other.isPremium, isPremium) || other.isPremium == isPremium)&&(identical(other.equippedSkin, equippedSkin) || other.equippedSkin == equippedSkin)&&(identical(other.stats, stats) || other.stats == stats)&&(identical(other.memberSince, memberSince) || other.memberSince == memberSince)&&(identical(other.personalityCode, personalityCode) || other.personalityCode == personalityCode)&&const DeepCollectionEquality().equals(other._traitPercentages, _traitPercentages)&&(identical(other.focusAspect, focusAspect) || other.focusAspect == focusAspect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,gender,heroType,skinTone,level,exp,coins,premiumCoins,isPremium,equippedSkin,stats,memberSince,personalityCode,const DeepCollectionEquality().hash(_traitPercentages),focusAspect);

@override
String toString() {
  return 'Character(name: $name, gender: $gender, heroType: $heroType, skinTone: $skinTone, level: $level, exp: $exp, coins: $coins, premiumCoins: $premiumCoins, isPremium: $isPremium, equippedSkin: $equippedSkin, stats: $stats, memberSince: $memberSince, personalityCode: $personalityCode, traitPercentages: $traitPercentages, focusAspect: $focusAspect)';
}


}

/// @nodoc
abstract mixin class _$CharacterCopyWith<$Res> implements $CharacterCopyWith<$Res> {
  factory _$CharacterCopyWith(_Character value, $Res Function(_Character) _then) = __$CharacterCopyWithImpl;
@override @useResult
$Res call({
 String name, Gender gender, HeroType heroType, String skinTone, int level, int exp, int coins, int premiumCoins, bool isPremium, String? equippedSkin, Stats stats, String? memberSince, String? personalityCode, Map<String, double>? traitPercentages, String? focusAspect
});


@override $StatsCopyWith<$Res> get stats;

}
/// @nodoc
class __$CharacterCopyWithImpl<$Res>
    implements _$CharacterCopyWith<$Res> {
  __$CharacterCopyWithImpl(this._self, this._then);

  final _Character _self;
  final $Res Function(_Character) _then;

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? gender = null,Object? heroType = null,Object? skinTone = null,Object? level = null,Object? exp = null,Object? coins = null,Object? premiumCoins = null,Object? isPremium = null,Object? equippedSkin = freezed,Object? stats = null,Object? memberSince = freezed,Object? personalityCode = freezed,Object? traitPercentages = freezed,Object? focusAspect = freezed,}) {
  return _then(_Character(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as Gender,heroType: null == heroType ? _self.heroType : heroType // ignore: cast_nullable_to_non_nullable
as HeroType,skinTone: null == skinTone ? _self.skinTone : skinTone // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,exp: null == exp ? _self.exp : exp // ignore: cast_nullable_to_non_nullable
as int,coins: null == coins ? _self.coins : coins // ignore: cast_nullable_to_non_nullable
as int,premiumCoins: null == premiumCoins ? _self.premiumCoins : premiumCoins // ignore: cast_nullable_to_non_nullable
as int,isPremium: null == isPremium ? _self.isPremium : isPremium // ignore: cast_nullable_to_non_nullable
as bool,equippedSkin: freezed == equippedSkin ? _self.equippedSkin : equippedSkin // ignore: cast_nullable_to_non_nullable
as String?,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as Stats,memberSince: freezed == memberSince ? _self.memberSince : memberSince // ignore: cast_nullable_to_non_nullable
as String?,personalityCode: freezed == personalityCode ? _self.personalityCode : personalityCode // ignore: cast_nullable_to_non_nullable
as String?,traitPercentages: freezed == traitPercentages ? _self._traitPercentages : traitPercentages // ignore: cast_nullable_to_non_nullable
as Map<String, double>?,focusAspect: freezed == focusAspect ? _self.focusAspect : focusAspect // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatsCopyWith<$Res> get stats {
  
  return $StatsCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}

// dart format on
