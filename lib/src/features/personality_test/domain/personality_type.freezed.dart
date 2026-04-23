// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'personality_type.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PersonalityType {

 String get code;// e.g. "INTJ"
 String get variant;// "A" or "T"
 String get fullCode;// e.g. "INTJ-T"
 String get nameEn; String get nameRu; String get group;// Analyst / Diplomat / Sentinel / Explorer
 String get groupRu; String get descriptionRu; String get emoji; Map<String, double> get percentages;
/// Create a copy of PersonalityType
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalityTypeCopyWith<PersonalityType> get copyWith => _$PersonalityTypeCopyWithImpl<PersonalityType>(this as PersonalityType, _$identity);

  /// Serializes this PersonalityType to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalityType&&(identical(other.code, code) || other.code == code)&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.fullCode, fullCode) || other.fullCode == fullCode)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameRu, nameRu) || other.nameRu == nameRu)&&(identical(other.group, group) || other.group == group)&&(identical(other.groupRu, groupRu) || other.groupRu == groupRu)&&(identical(other.descriptionRu, descriptionRu) || other.descriptionRu == descriptionRu)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&const DeepCollectionEquality().equals(other.percentages, percentages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,variant,fullCode,nameEn,nameRu,group,groupRu,descriptionRu,emoji,const DeepCollectionEquality().hash(percentages));

@override
String toString() {
  return 'PersonalityType(code: $code, variant: $variant, fullCode: $fullCode, nameEn: $nameEn, nameRu: $nameRu, group: $group, groupRu: $groupRu, descriptionRu: $descriptionRu, emoji: $emoji, percentages: $percentages)';
}


}

/// @nodoc
abstract mixin class $PersonalityTypeCopyWith<$Res>  {
  factory $PersonalityTypeCopyWith(PersonalityType value, $Res Function(PersonalityType) _then) = _$PersonalityTypeCopyWithImpl;
@useResult
$Res call({
 String code, String variant, String fullCode, String nameEn, String nameRu, String group, String groupRu, String descriptionRu, String emoji, Map<String, double> percentages
});




}
/// @nodoc
class _$PersonalityTypeCopyWithImpl<$Res>
    implements $PersonalityTypeCopyWith<$Res> {
  _$PersonalityTypeCopyWithImpl(this._self, this._then);

  final PersonalityType _self;
  final $Res Function(PersonalityType) _then;

/// Create a copy of PersonalityType
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? variant = null,Object? fullCode = null,Object? nameEn = null,Object? nameRu = null,Object? group = null,Object? groupRu = null,Object? descriptionRu = null,Object? emoji = null,Object? percentages = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,fullCode: null == fullCode ? _self.fullCode : fullCode // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameRu: null == nameRu ? _self.nameRu : nameRu // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,groupRu: null == groupRu ? _self.groupRu : groupRu // ignore: cast_nullable_to_non_nullable
as String,descriptionRu: null == descriptionRu ? _self.descriptionRu : descriptionRu // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,percentages: null == percentages ? _self.percentages : percentages // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonalityType].
extension PersonalityTypePatterns on PersonalityType {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonalityType value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonalityType() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonalityType value)  $default,){
final _that = this;
switch (_that) {
case _PersonalityType():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonalityType value)?  $default,){
final _that = this;
switch (_that) {
case _PersonalityType() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String variant,  String fullCode,  String nameEn,  String nameRu,  String group,  String groupRu,  String descriptionRu,  String emoji,  Map<String, double> percentages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonalityType() when $default != null:
return $default(_that.code,_that.variant,_that.fullCode,_that.nameEn,_that.nameRu,_that.group,_that.groupRu,_that.descriptionRu,_that.emoji,_that.percentages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String variant,  String fullCode,  String nameEn,  String nameRu,  String group,  String groupRu,  String descriptionRu,  String emoji,  Map<String, double> percentages)  $default,) {final _that = this;
switch (_that) {
case _PersonalityType():
return $default(_that.code,_that.variant,_that.fullCode,_that.nameEn,_that.nameRu,_that.group,_that.groupRu,_that.descriptionRu,_that.emoji,_that.percentages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String variant,  String fullCode,  String nameEn,  String nameRu,  String group,  String groupRu,  String descriptionRu,  String emoji,  Map<String, double> percentages)?  $default,) {final _that = this;
switch (_that) {
case _PersonalityType() when $default != null:
return $default(_that.code,_that.variant,_that.fullCode,_that.nameEn,_that.nameRu,_that.group,_that.groupRu,_that.descriptionRu,_that.emoji,_that.percentages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PersonalityType implements PersonalityType {
  const _PersonalityType({required this.code, required this.variant, required this.fullCode, required this.nameEn, required this.nameRu, required this.group, required this.groupRu, required this.descriptionRu, this.emoji = '', final  Map<String, double> percentages = const {}}): _percentages = percentages;
  factory _PersonalityType.fromJson(Map<String, dynamic> json) => _$PersonalityTypeFromJson(json);

@override final  String code;
// e.g. "INTJ"
@override final  String variant;
// "A" or "T"
@override final  String fullCode;
// e.g. "INTJ-T"
@override final  String nameEn;
@override final  String nameRu;
@override final  String group;
// Analyst / Diplomat / Sentinel / Explorer
@override final  String groupRu;
@override final  String descriptionRu;
@override@JsonKey() final  String emoji;
 final  Map<String, double> _percentages;
@override@JsonKey() Map<String, double> get percentages {
  if (_percentages is EqualUnmodifiableMapView) return _percentages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_percentages);
}


/// Create a copy of PersonalityType
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonalityTypeCopyWith<_PersonalityType> get copyWith => __$PersonalityTypeCopyWithImpl<_PersonalityType>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalityTypeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonalityType&&(identical(other.code, code) || other.code == code)&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.fullCode, fullCode) || other.fullCode == fullCode)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameRu, nameRu) || other.nameRu == nameRu)&&(identical(other.group, group) || other.group == group)&&(identical(other.groupRu, groupRu) || other.groupRu == groupRu)&&(identical(other.descriptionRu, descriptionRu) || other.descriptionRu == descriptionRu)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&const DeepCollectionEquality().equals(other._percentages, _percentages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,variant,fullCode,nameEn,nameRu,group,groupRu,descriptionRu,emoji,const DeepCollectionEquality().hash(_percentages));

@override
String toString() {
  return 'PersonalityType(code: $code, variant: $variant, fullCode: $fullCode, nameEn: $nameEn, nameRu: $nameRu, group: $group, groupRu: $groupRu, descriptionRu: $descriptionRu, emoji: $emoji, percentages: $percentages)';
}


}

/// @nodoc
abstract mixin class _$PersonalityTypeCopyWith<$Res> implements $PersonalityTypeCopyWith<$Res> {
  factory _$PersonalityTypeCopyWith(_PersonalityType value, $Res Function(_PersonalityType) _then) = __$PersonalityTypeCopyWithImpl;
@override @useResult
$Res call({
 String code, String variant, String fullCode, String nameEn, String nameRu, String group, String groupRu, String descriptionRu, String emoji, Map<String, double> percentages
});




}
/// @nodoc
class __$PersonalityTypeCopyWithImpl<$Res>
    implements _$PersonalityTypeCopyWith<$Res> {
  __$PersonalityTypeCopyWithImpl(this._self, this._then);

  final _PersonalityType _self;
  final $Res Function(_PersonalityType) _then;

/// Create a copy of PersonalityType
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? variant = null,Object? fullCode = null,Object? nameEn = null,Object? nameRu = null,Object? group = null,Object? groupRu = null,Object? descriptionRu = null,Object? emoji = null,Object? percentages = null,}) {
  return _then(_PersonalityType(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,fullCode: null == fullCode ? _self.fullCode : fullCode // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameRu: null == nameRu ? _self.nameRu : nameRu // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,groupRu: null == groupRu ? _self.groupRu : groupRu // ignore: cast_nullable_to_non_nullable
as String,descriptionRu: null == descriptionRu ? _self.descriptionRu : descriptionRu // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,percentages: null == percentages ? _self._percentages : percentages // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}


}

// dart format on
