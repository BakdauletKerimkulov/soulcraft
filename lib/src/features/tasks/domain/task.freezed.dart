// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SessionCheckpoint {

 String get id; CheckpointType get type;/// When to show (fraction 0.0–1.0). Null = standalone (interaction-only).
 double? get atProgress;/// Prompt text shown to user.
 String get prompt;
/// Create a copy of SessionCheckpoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionCheckpointCopyWith<SessionCheckpoint> get copyWith => _$SessionCheckpointCopyWithImpl<SessionCheckpoint>(this as SessionCheckpoint, _$identity);

  /// Serializes this SessionCheckpoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionCheckpoint&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.atProgress, atProgress) || other.atProgress == atProgress)&&(identical(other.prompt, prompt) || other.prompt == prompt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,atProgress,prompt);

@override
String toString() {
  return 'SessionCheckpoint(id: $id, type: $type, atProgress: $atProgress, prompt: $prompt)';
}


}

/// @nodoc
abstract mixin class $SessionCheckpointCopyWith<$Res>  {
  factory $SessionCheckpointCopyWith(SessionCheckpoint value, $Res Function(SessionCheckpoint) _then) = _$SessionCheckpointCopyWithImpl;
@useResult
$Res call({
 String id, CheckpointType type, double? atProgress, String prompt
});




}
/// @nodoc
class _$SessionCheckpointCopyWithImpl<$Res>
    implements $SessionCheckpointCopyWith<$Res> {
  _$SessionCheckpointCopyWithImpl(this._self, this._then);

  final SessionCheckpoint _self;
  final $Res Function(SessionCheckpoint) _then;

/// Create a copy of SessionCheckpoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? atProgress = freezed,Object? prompt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CheckpointType,atProgress: freezed == atProgress ? _self.atProgress : atProgress // ignore: cast_nullable_to_non_nullable
as double?,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionCheckpoint].
extension SessionCheckpointPatterns on SessionCheckpoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionCheckpoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionCheckpoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionCheckpoint value)  $default,){
final _that = this;
switch (_that) {
case _SessionCheckpoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionCheckpoint value)?  $default,){
final _that = this;
switch (_that) {
case _SessionCheckpoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  CheckpointType type,  double? atProgress,  String prompt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionCheckpoint() when $default != null:
return $default(_that.id,_that.type,_that.atProgress,_that.prompt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  CheckpointType type,  double? atProgress,  String prompt)  $default,) {final _that = this;
switch (_that) {
case _SessionCheckpoint():
return $default(_that.id,_that.type,_that.atProgress,_that.prompt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  CheckpointType type,  double? atProgress,  String prompt)?  $default,) {final _that = this;
switch (_that) {
case _SessionCheckpoint() when $default != null:
return $default(_that.id,_that.type,_that.atProgress,_that.prompt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionCheckpoint implements SessionCheckpoint {
  const _SessionCheckpoint({required this.id, required this.type, this.atProgress, required this.prompt}): assert(atProgress == null || (atProgress >= 0 && atProgress <= 1));
  factory _SessionCheckpoint.fromJson(Map<String, dynamic> json) => _$SessionCheckpointFromJson(json);

@override final  String id;
@override final  CheckpointType type;
/// When to show (fraction 0.0–1.0). Null = standalone (interaction-only).
@override final  double? atProgress;
/// Prompt text shown to user.
@override final  String prompt;

/// Create a copy of SessionCheckpoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionCheckpointCopyWith<_SessionCheckpoint> get copyWith => __$SessionCheckpointCopyWithImpl<_SessionCheckpoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionCheckpointToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionCheckpoint&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.atProgress, atProgress) || other.atProgress == atProgress)&&(identical(other.prompt, prompt) || other.prompt == prompt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,atProgress,prompt);

@override
String toString() {
  return 'SessionCheckpoint(id: $id, type: $type, atProgress: $atProgress, prompt: $prompt)';
}


}

/// @nodoc
abstract mixin class _$SessionCheckpointCopyWith<$Res> implements $SessionCheckpointCopyWith<$Res> {
  factory _$SessionCheckpointCopyWith(_SessionCheckpoint value, $Res Function(_SessionCheckpoint) _then) = __$SessionCheckpointCopyWithImpl;
@override @useResult
$Res call({
 String id, CheckpointType type, double? atProgress, String prompt
});




}
/// @nodoc
class __$SessionCheckpointCopyWithImpl<$Res>
    implements _$SessionCheckpointCopyWith<$Res> {
  __$SessionCheckpointCopyWithImpl(this._self, this._then);

  final _SessionCheckpoint _self;
  final $Res Function(_SessionCheckpoint) _then;

/// Create a copy of SessionCheckpoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? atProgress = freezed,Object? prompt = null,}) {
  return _then(_SessionCheckpoint(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CheckpointType,atProgress: freezed == atProgress ? _self.atProgress : atProgress // ignore: cast_nullable_to_non_nullable
as double?,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SensorConfig {

/// 'steps' | 'sleep' | 'heartRate'
 String get metric; int get target; int get checkIntervalMinutes;
/// Create a copy of SensorConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SensorConfigCopyWith<SensorConfig> get copyWith => _$SensorConfigCopyWithImpl<SensorConfig>(this as SensorConfig, _$identity);

  /// Serializes this SensorConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SensorConfig&&(identical(other.metric, metric) || other.metric == metric)&&(identical(other.target, target) || other.target == target)&&(identical(other.checkIntervalMinutes, checkIntervalMinutes) || other.checkIntervalMinutes == checkIntervalMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,metric,target,checkIntervalMinutes);

@override
String toString() {
  return 'SensorConfig(metric: $metric, target: $target, checkIntervalMinutes: $checkIntervalMinutes)';
}


}

/// @nodoc
abstract mixin class $SensorConfigCopyWith<$Res>  {
  factory $SensorConfigCopyWith(SensorConfig value, $Res Function(SensorConfig) _then) = _$SensorConfigCopyWithImpl;
@useResult
$Res call({
 String metric, int target, int checkIntervalMinutes
});




}
/// @nodoc
class _$SensorConfigCopyWithImpl<$Res>
    implements $SensorConfigCopyWith<$Res> {
  _$SensorConfigCopyWithImpl(this._self, this._then);

  final SensorConfig _self;
  final $Res Function(SensorConfig) _then;

/// Create a copy of SensorConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? metric = null,Object? target = null,Object? checkIntervalMinutes = null,}) {
  return _then(_self.copyWith(
metric: null == metric ? _self.metric : metric // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as int,checkIntervalMinutes: null == checkIntervalMinutes ? _self.checkIntervalMinutes : checkIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SensorConfig].
extension SensorConfigPatterns on SensorConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SensorConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SensorConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SensorConfig value)  $default,){
final _that = this;
switch (_that) {
case _SensorConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SensorConfig value)?  $default,){
final _that = this;
switch (_that) {
case _SensorConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String metric,  int target,  int checkIntervalMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SensorConfig() when $default != null:
return $default(_that.metric,_that.target,_that.checkIntervalMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String metric,  int target,  int checkIntervalMinutes)  $default,) {final _that = this;
switch (_that) {
case _SensorConfig():
return $default(_that.metric,_that.target,_that.checkIntervalMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String metric,  int target,  int checkIntervalMinutes)?  $default,) {final _that = this;
switch (_that) {
case _SensorConfig() when $default != null:
return $default(_that.metric,_that.target,_that.checkIntervalMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SensorConfig implements SensorConfig {
  const _SensorConfig({required this.metric, required this.target, this.checkIntervalMinutes = 0});
  factory _SensorConfig.fromJson(Map<String, dynamic> json) => _$SensorConfigFromJson(json);

/// 'steps' | 'sleep' | 'heartRate'
@override final  String metric;
@override final  int target;
@override@JsonKey() final  int checkIntervalMinutes;

/// Create a copy of SensorConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SensorConfigCopyWith<_SensorConfig> get copyWith => __$SensorConfigCopyWithImpl<_SensorConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SensorConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SensorConfig&&(identical(other.metric, metric) || other.metric == metric)&&(identical(other.target, target) || other.target == target)&&(identical(other.checkIntervalMinutes, checkIntervalMinutes) || other.checkIntervalMinutes == checkIntervalMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,metric,target,checkIntervalMinutes);

@override
String toString() {
  return 'SensorConfig(metric: $metric, target: $target, checkIntervalMinutes: $checkIntervalMinutes)';
}


}

/// @nodoc
abstract mixin class _$SensorConfigCopyWith<$Res> implements $SensorConfigCopyWith<$Res> {
  factory _$SensorConfigCopyWith(_SensorConfig value, $Res Function(_SensorConfig) _then) = __$SensorConfigCopyWithImpl;
@override @useResult
$Res call({
 String metric, int target, int checkIntervalMinutes
});




}
/// @nodoc
class __$SensorConfigCopyWithImpl<$Res>
    implements _$SensorConfigCopyWith<$Res> {
  __$SensorConfigCopyWithImpl(this._self, this._then);

  final _SensorConfig _self;
  final $Res Function(_SensorConfig) _then;

/// Create a copy of SensorConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? metric = null,Object? target = null,Object? checkIntervalMinutes = null,}) {
  return _then(_SensorConfig(
metric: null == metric ? _self.metric : metric // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as int,checkIntervalMinutes: null == checkIntervalMinutes ? _self.checkIntervalMinutes : checkIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SelfReportConfig {

 int get cooldownSeconds; double get trustWeight; String get prompt; int get targetCount;
/// Create a copy of SelfReportConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelfReportConfigCopyWith<SelfReportConfig> get copyWith => _$SelfReportConfigCopyWithImpl<SelfReportConfig>(this as SelfReportConfig, _$identity);

  /// Serializes this SelfReportConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelfReportConfig&&(identical(other.cooldownSeconds, cooldownSeconds) || other.cooldownSeconds == cooldownSeconds)&&(identical(other.trustWeight, trustWeight) || other.trustWeight == trustWeight)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.targetCount, targetCount) || other.targetCount == targetCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cooldownSeconds,trustWeight,prompt,targetCount);

@override
String toString() {
  return 'SelfReportConfig(cooldownSeconds: $cooldownSeconds, trustWeight: $trustWeight, prompt: $prompt, targetCount: $targetCount)';
}


}

/// @nodoc
abstract mixin class $SelfReportConfigCopyWith<$Res>  {
  factory $SelfReportConfigCopyWith(SelfReportConfig value, $Res Function(SelfReportConfig) _then) = _$SelfReportConfigCopyWithImpl;
@useResult
$Res call({
 int cooldownSeconds, double trustWeight, String prompt, int targetCount
});




}
/// @nodoc
class _$SelfReportConfigCopyWithImpl<$Res>
    implements $SelfReportConfigCopyWith<$Res> {
  _$SelfReportConfigCopyWithImpl(this._self, this._then);

  final SelfReportConfig _self;
  final $Res Function(SelfReportConfig) _then;

/// Create a copy of SelfReportConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cooldownSeconds = null,Object? trustWeight = null,Object? prompt = null,Object? targetCount = null,}) {
  return _then(_self.copyWith(
cooldownSeconds: null == cooldownSeconds ? _self.cooldownSeconds : cooldownSeconds // ignore: cast_nullable_to_non_nullable
as int,trustWeight: null == trustWeight ? _self.trustWeight : trustWeight // ignore: cast_nullable_to_non_nullable
as double,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,targetCount: null == targetCount ? _self.targetCount : targetCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SelfReportConfig].
extension SelfReportConfigPatterns on SelfReportConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SelfReportConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SelfReportConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SelfReportConfig value)  $default,){
final _that = this;
switch (_that) {
case _SelfReportConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SelfReportConfig value)?  $default,){
final _that = this;
switch (_that) {
case _SelfReportConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int cooldownSeconds,  double trustWeight,  String prompt,  int targetCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SelfReportConfig() when $default != null:
return $default(_that.cooldownSeconds,_that.trustWeight,_that.prompt,_that.targetCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int cooldownSeconds,  double trustWeight,  String prompt,  int targetCount)  $default,) {final _that = this;
switch (_that) {
case _SelfReportConfig():
return $default(_that.cooldownSeconds,_that.trustWeight,_that.prompt,_that.targetCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int cooldownSeconds,  double trustWeight,  String prompt,  int targetCount)?  $default,) {final _that = this;
switch (_that) {
case _SelfReportConfig() when $default != null:
return $default(_that.cooldownSeconds,_that.trustWeight,_that.prompt,_that.targetCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SelfReportConfig implements SelfReportConfig {
  const _SelfReportConfig({this.cooldownSeconds = 0, this.trustWeight = 0.5, required this.prompt, this.targetCount = 1});
  factory _SelfReportConfig.fromJson(Map<String, dynamic> json) => _$SelfReportConfigFromJson(json);

@override@JsonKey() final  int cooldownSeconds;
@override@JsonKey() final  double trustWeight;
@override final  String prompt;
@override@JsonKey() final  int targetCount;

/// Create a copy of SelfReportConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelfReportConfigCopyWith<_SelfReportConfig> get copyWith => __$SelfReportConfigCopyWithImpl<_SelfReportConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SelfReportConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelfReportConfig&&(identical(other.cooldownSeconds, cooldownSeconds) || other.cooldownSeconds == cooldownSeconds)&&(identical(other.trustWeight, trustWeight) || other.trustWeight == trustWeight)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.targetCount, targetCount) || other.targetCount == targetCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cooldownSeconds,trustWeight,prompt,targetCount);

@override
String toString() {
  return 'SelfReportConfig(cooldownSeconds: $cooldownSeconds, trustWeight: $trustWeight, prompt: $prompt, targetCount: $targetCount)';
}


}

/// @nodoc
abstract mixin class _$SelfReportConfigCopyWith<$Res> implements $SelfReportConfigCopyWith<$Res> {
  factory _$SelfReportConfigCopyWith(_SelfReportConfig value, $Res Function(_SelfReportConfig) _then) = __$SelfReportConfigCopyWithImpl;
@override @useResult
$Res call({
 int cooldownSeconds, double trustWeight, String prompt, int targetCount
});




}
/// @nodoc
class __$SelfReportConfigCopyWithImpl<$Res>
    implements _$SelfReportConfigCopyWith<$Res> {
  __$SelfReportConfigCopyWithImpl(this._self, this._then);

  final _SelfReportConfig _self;
  final $Res Function(_SelfReportConfig) _then;

/// Create a copy of SelfReportConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cooldownSeconds = null,Object? trustWeight = null,Object? prompt = null,Object? targetCount = null,}) {
  return _then(_SelfReportConfig(
cooldownSeconds: null == cooldownSeconds ? _self.cooldownSeconds : cooldownSeconds // ignore: cast_nullable_to_non_nullable
as int,trustWeight: null == trustWeight ? _self.trustWeight : trustWeight // ignore: cast_nullable_to_non_nullable
as double,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,targetCount: null == targetCount ? _self.targetCount : targetCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AiValidationConfig {

 String get systemPrompt; int get minTextLength; int? get expectedItemCount; bool get askFollowUp;
/// Create a copy of AiValidationConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiValidationConfigCopyWith<AiValidationConfig> get copyWith => _$AiValidationConfigCopyWithImpl<AiValidationConfig>(this as AiValidationConfig, _$identity);

  /// Serializes this AiValidationConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiValidationConfig&&(identical(other.systemPrompt, systemPrompt) || other.systemPrompt == systemPrompt)&&(identical(other.minTextLength, minTextLength) || other.minTextLength == minTextLength)&&(identical(other.expectedItemCount, expectedItemCount) || other.expectedItemCount == expectedItemCount)&&(identical(other.askFollowUp, askFollowUp) || other.askFollowUp == askFollowUp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,systemPrompt,minTextLength,expectedItemCount,askFollowUp);

@override
String toString() {
  return 'AiValidationConfig(systemPrompt: $systemPrompt, minTextLength: $minTextLength, expectedItemCount: $expectedItemCount, askFollowUp: $askFollowUp)';
}


}

/// @nodoc
abstract mixin class $AiValidationConfigCopyWith<$Res>  {
  factory $AiValidationConfigCopyWith(AiValidationConfig value, $Res Function(AiValidationConfig) _then) = _$AiValidationConfigCopyWithImpl;
@useResult
$Res call({
 String systemPrompt, int minTextLength, int? expectedItemCount, bool askFollowUp
});




}
/// @nodoc
class _$AiValidationConfigCopyWithImpl<$Res>
    implements $AiValidationConfigCopyWith<$Res> {
  _$AiValidationConfigCopyWithImpl(this._self, this._then);

  final AiValidationConfig _self;
  final $Res Function(AiValidationConfig) _then;

/// Create a copy of AiValidationConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? systemPrompt = null,Object? minTextLength = null,Object? expectedItemCount = freezed,Object? askFollowUp = null,}) {
  return _then(_self.copyWith(
systemPrompt: null == systemPrompt ? _self.systemPrompt : systemPrompt // ignore: cast_nullable_to_non_nullable
as String,minTextLength: null == minTextLength ? _self.minTextLength : minTextLength // ignore: cast_nullable_to_non_nullable
as int,expectedItemCount: freezed == expectedItemCount ? _self.expectedItemCount : expectedItemCount // ignore: cast_nullable_to_non_nullable
as int?,askFollowUp: null == askFollowUp ? _self.askFollowUp : askFollowUp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AiValidationConfig].
extension AiValidationConfigPatterns on AiValidationConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiValidationConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiValidationConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiValidationConfig value)  $default,){
final _that = this;
switch (_that) {
case _AiValidationConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiValidationConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AiValidationConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String systemPrompt,  int minTextLength,  int? expectedItemCount,  bool askFollowUp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiValidationConfig() when $default != null:
return $default(_that.systemPrompt,_that.minTextLength,_that.expectedItemCount,_that.askFollowUp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String systemPrompt,  int minTextLength,  int? expectedItemCount,  bool askFollowUp)  $default,) {final _that = this;
switch (_that) {
case _AiValidationConfig():
return $default(_that.systemPrompt,_that.minTextLength,_that.expectedItemCount,_that.askFollowUp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String systemPrompt,  int minTextLength,  int? expectedItemCount,  bool askFollowUp)?  $default,) {final _that = this;
switch (_that) {
case _AiValidationConfig() when $default != null:
return $default(_that.systemPrompt,_that.minTextLength,_that.expectedItemCount,_that.askFollowUp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiValidationConfig implements AiValidationConfig {
  const _AiValidationConfig({required this.systemPrompt, this.minTextLength = 10, this.expectedItemCount, this.askFollowUp = false});
  factory _AiValidationConfig.fromJson(Map<String, dynamic> json) => _$AiValidationConfigFromJson(json);

@override final  String systemPrompt;
@override@JsonKey() final  int minTextLength;
@override final  int? expectedItemCount;
@override@JsonKey() final  bool askFollowUp;

/// Create a copy of AiValidationConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiValidationConfigCopyWith<_AiValidationConfig> get copyWith => __$AiValidationConfigCopyWithImpl<_AiValidationConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiValidationConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiValidationConfig&&(identical(other.systemPrompt, systemPrompt) || other.systemPrompt == systemPrompt)&&(identical(other.minTextLength, minTextLength) || other.minTextLength == minTextLength)&&(identical(other.expectedItemCount, expectedItemCount) || other.expectedItemCount == expectedItemCount)&&(identical(other.askFollowUp, askFollowUp) || other.askFollowUp == askFollowUp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,systemPrompt,minTextLength,expectedItemCount,askFollowUp);

@override
String toString() {
  return 'AiValidationConfig(systemPrompt: $systemPrompt, minTextLength: $minTextLength, expectedItemCount: $expectedItemCount, askFollowUp: $askFollowUp)';
}


}

/// @nodoc
abstract mixin class _$AiValidationConfigCopyWith<$Res> implements $AiValidationConfigCopyWith<$Res> {
  factory _$AiValidationConfigCopyWith(_AiValidationConfig value, $Res Function(_AiValidationConfig) _then) = __$AiValidationConfigCopyWithImpl;
@override @useResult
$Res call({
 String systemPrompt, int minTextLength, int? expectedItemCount, bool askFollowUp
});




}
/// @nodoc
class __$AiValidationConfigCopyWithImpl<$Res>
    implements _$AiValidationConfigCopyWith<$Res> {
  __$AiValidationConfigCopyWithImpl(this._self, this._then);

  final _AiValidationConfig _self;
  final $Res Function(_AiValidationConfig) _then;

/// Create a copy of AiValidationConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? systemPrompt = null,Object? minTextLength = null,Object? expectedItemCount = freezed,Object? askFollowUp = null,}) {
  return _then(_AiValidationConfig(
systemPrompt: null == systemPrompt ? _self.systemPrompt : systemPrompt // ignore: cast_nullable_to_non_nullable
as String,minTextLength: null == minTextLength ? _self.minTextLength : minTextLength // ignore: cast_nullable_to_non_nullable
as int,expectedItemCount: freezed == expectedItemCount ? _self.expectedItemCount : expectedItemCount // ignore: cast_nullable_to_non_nullable
as int?,askFollowUp: null == askFollowUp ? _self.askFollowUp : askFollowUp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

Verification _$VerificationFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'passive':
          return PassiveVerification.fromJson(
            json
          );
                case 'camera':
          return CameraVerification.fromJson(
            json
          );
                case 'interaction':
          return InteractionVerification.fromJson(
            json
          );
                case 'hybrid':
          return HybridVerification.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'Verification',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$Verification {

 VerificationLevel get level; List<SessionCheckpoint> get checkpoints;
/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerificationCopyWith<Verification> get copyWith => _$VerificationCopyWithImpl<Verification>(this as Verification, _$identity);

  /// Serializes this Verification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Verification&&(identical(other.level, level) || other.level == level)&&const DeepCollectionEquality().equals(other.checkpoints, checkpoints));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,level,const DeepCollectionEquality().hash(checkpoints));

@override
String toString() {
  return 'Verification(level: $level, checkpoints: $checkpoints)';
}


}

/// @nodoc
abstract mixin class $VerificationCopyWith<$Res>  {
  factory $VerificationCopyWith(Verification value, $Res Function(Verification) _then) = _$VerificationCopyWithImpl;
@useResult
$Res call({
 VerificationLevel level, List<SessionCheckpoint> checkpoints
});




}
/// @nodoc
class _$VerificationCopyWithImpl<$Res>
    implements $VerificationCopyWith<$Res> {
  _$VerificationCopyWithImpl(this._self, this._then);

  final Verification _self;
  final $Res Function(Verification) _then;

/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,Object? checkpoints = null,}) {
  return _then(_self.copyWith(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VerificationLevel,checkpoints: null == checkpoints ? _self.checkpoints : checkpoints // ignore: cast_nullable_to_non_nullable
as List<SessionCheckpoint>,
  ));
}

}


/// Adds pattern-matching-related methods to [Verification].
extension VerificationPatterns on Verification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PassiveVerification value)?  passive,TResult Function( CameraVerification value)?  camera,TResult Function( InteractionVerification value)?  interaction,TResult Function( HybridVerification value)?  hybrid,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PassiveVerification() when passive != null:
return passive(_that);case CameraVerification() when camera != null:
return camera(_that);case InteractionVerification() when interaction != null:
return interaction(_that);case HybridVerification() when hybrid != null:
return hybrid(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PassiveVerification value)  passive,required TResult Function( CameraVerification value)  camera,required TResult Function( InteractionVerification value)  interaction,required TResult Function( HybridVerification value)  hybrid,}){
final _that = this;
switch (_that) {
case PassiveVerification():
return passive(_that);case CameraVerification():
return camera(_that);case InteractionVerification():
return interaction(_that);case HybridVerification():
return hybrid(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PassiveVerification value)?  passive,TResult? Function( CameraVerification value)?  camera,TResult? Function( InteractionVerification value)?  interaction,TResult? Function( HybridVerification value)?  hybrid,}){
final _that = this;
switch (_that) {
case PassiveVerification() when passive != null:
return passive(_that);case CameraVerification() when camera != null:
return camera(_that);case InteractionVerification() when interaction != null:
return interaction(_that);case HybridVerification() when hybrid != null:
return hybrid(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VerificationLevel level,  List<SessionCheckpoint> checkpoints,  int duration,  int? maxBgSeconds,  int? maxBgExits,  bool hasAudio,  SensorConfig? sensorConfig,  SelfReportConfig? selfReportConfig)?  passive,TResult Function( VerificationLevel level,  List<SessionCheckpoint> checkpoints,  int holdDuration,  int maxRetries,  bool useFrontCamera)?  camera,TResult Function( VerificationLevel level,  List<SessionCheckpoint> checkpoints,  int? timerDuration,  bool trackAppFocus,  AiValidationConfig? aiConfig,  bool requiresMedia)?  interaction,TResult Function( VerificationLevel level,  List<SessionCheckpoint> checkpoints,  int duration,  int? maxBgSeconds,  int? maxBgExits,  AiValidationConfig? aiConfig,  bool includesCamera)?  hybrid,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PassiveVerification() when passive != null:
return passive(_that.level,_that.checkpoints,_that.duration,_that.maxBgSeconds,_that.maxBgExits,_that.hasAudio,_that.sensorConfig,_that.selfReportConfig);case CameraVerification() when camera != null:
return camera(_that.level,_that.checkpoints,_that.holdDuration,_that.maxRetries,_that.useFrontCamera);case InteractionVerification() when interaction != null:
return interaction(_that.level,_that.checkpoints,_that.timerDuration,_that.trackAppFocus,_that.aiConfig,_that.requiresMedia);case HybridVerification() when hybrid != null:
return hybrid(_that.level,_that.checkpoints,_that.duration,_that.maxBgSeconds,_that.maxBgExits,_that.aiConfig,_that.includesCamera);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VerificationLevel level,  List<SessionCheckpoint> checkpoints,  int duration,  int? maxBgSeconds,  int? maxBgExits,  bool hasAudio,  SensorConfig? sensorConfig,  SelfReportConfig? selfReportConfig)  passive,required TResult Function( VerificationLevel level,  List<SessionCheckpoint> checkpoints,  int holdDuration,  int maxRetries,  bool useFrontCamera)  camera,required TResult Function( VerificationLevel level,  List<SessionCheckpoint> checkpoints,  int? timerDuration,  bool trackAppFocus,  AiValidationConfig? aiConfig,  bool requiresMedia)  interaction,required TResult Function( VerificationLevel level,  List<SessionCheckpoint> checkpoints,  int duration,  int? maxBgSeconds,  int? maxBgExits,  AiValidationConfig? aiConfig,  bool includesCamera)  hybrid,}) {final _that = this;
switch (_that) {
case PassiveVerification():
return passive(_that.level,_that.checkpoints,_that.duration,_that.maxBgSeconds,_that.maxBgExits,_that.hasAudio,_that.sensorConfig,_that.selfReportConfig);case CameraVerification():
return camera(_that.level,_that.checkpoints,_that.holdDuration,_that.maxRetries,_that.useFrontCamera);case InteractionVerification():
return interaction(_that.level,_that.checkpoints,_that.timerDuration,_that.trackAppFocus,_that.aiConfig,_that.requiresMedia);case HybridVerification():
return hybrid(_that.level,_that.checkpoints,_that.duration,_that.maxBgSeconds,_that.maxBgExits,_that.aiConfig,_that.includesCamera);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VerificationLevel level,  List<SessionCheckpoint> checkpoints,  int duration,  int? maxBgSeconds,  int? maxBgExits,  bool hasAudio,  SensorConfig? sensorConfig,  SelfReportConfig? selfReportConfig)?  passive,TResult? Function( VerificationLevel level,  List<SessionCheckpoint> checkpoints,  int holdDuration,  int maxRetries,  bool useFrontCamera)?  camera,TResult? Function( VerificationLevel level,  List<SessionCheckpoint> checkpoints,  int? timerDuration,  bool trackAppFocus,  AiValidationConfig? aiConfig,  bool requiresMedia)?  interaction,TResult? Function( VerificationLevel level,  List<SessionCheckpoint> checkpoints,  int duration,  int? maxBgSeconds,  int? maxBgExits,  AiValidationConfig? aiConfig,  bool includesCamera)?  hybrid,}) {final _that = this;
switch (_that) {
case PassiveVerification() when passive != null:
return passive(_that.level,_that.checkpoints,_that.duration,_that.maxBgSeconds,_that.maxBgExits,_that.hasAudio,_that.sensorConfig,_that.selfReportConfig);case CameraVerification() when camera != null:
return camera(_that.level,_that.checkpoints,_that.holdDuration,_that.maxRetries,_that.useFrontCamera);case InteractionVerification() when interaction != null:
return interaction(_that.level,_that.checkpoints,_that.timerDuration,_that.trackAppFocus,_that.aiConfig,_that.requiresMedia);case HybridVerification() when hybrid != null:
return hybrid(_that.level,_that.checkpoints,_that.duration,_that.maxBgSeconds,_that.maxBgExits,_that.aiConfig,_that.includesCamera);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class PassiveVerification extends Verification {
  const PassiveVerification({required this.level, final  List<SessionCheckpoint> checkpoints = const [], required this.duration, this.maxBgSeconds, this.maxBgExits, this.hasAudio = false, this.sensorConfig, this.selfReportConfig, final  String? $type}): _checkpoints = checkpoints,$type = $type ?? 'passive',super._();
  factory PassiveVerification.fromJson(Map<String, dynamic> json) => _$PassiveVerificationFromJson(json);

@override final  VerificationLevel level;
 final  List<SessionCheckpoint> _checkpoints;
@override@JsonKey() List<SessionCheckpoint> get checkpoints {
  if (_checkpoints is EqualUnmodifiableListView) return _checkpoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_checkpoints);
}

 final  int duration;
 final  int? maxBgSeconds;
 final  int? maxBgExits;
@JsonKey() final  bool hasAudio;
 final  SensorConfig? sensorConfig;
 final  SelfReportConfig? selfReportConfig;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PassiveVerificationCopyWith<PassiveVerification> get copyWith => _$PassiveVerificationCopyWithImpl<PassiveVerification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PassiveVerificationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PassiveVerification&&(identical(other.level, level) || other.level == level)&&const DeepCollectionEquality().equals(other._checkpoints, _checkpoints)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.maxBgSeconds, maxBgSeconds) || other.maxBgSeconds == maxBgSeconds)&&(identical(other.maxBgExits, maxBgExits) || other.maxBgExits == maxBgExits)&&(identical(other.hasAudio, hasAudio) || other.hasAudio == hasAudio)&&(identical(other.sensorConfig, sensorConfig) || other.sensorConfig == sensorConfig)&&(identical(other.selfReportConfig, selfReportConfig) || other.selfReportConfig == selfReportConfig));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,level,const DeepCollectionEquality().hash(_checkpoints),duration,maxBgSeconds,maxBgExits,hasAudio,sensorConfig,selfReportConfig);

@override
String toString() {
  return 'Verification.passive(level: $level, checkpoints: $checkpoints, duration: $duration, maxBgSeconds: $maxBgSeconds, maxBgExits: $maxBgExits, hasAudio: $hasAudio, sensorConfig: $sensorConfig, selfReportConfig: $selfReportConfig)';
}


}

/// @nodoc
abstract mixin class $PassiveVerificationCopyWith<$Res> implements $VerificationCopyWith<$Res> {
  factory $PassiveVerificationCopyWith(PassiveVerification value, $Res Function(PassiveVerification) _then) = _$PassiveVerificationCopyWithImpl;
@override @useResult
$Res call({
 VerificationLevel level, List<SessionCheckpoint> checkpoints, int duration, int? maxBgSeconds, int? maxBgExits, bool hasAudio, SensorConfig? sensorConfig, SelfReportConfig? selfReportConfig
});


$SensorConfigCopyWith<$Res>? get sensorConfig;$SelfReportConfigCopyWith<$Res>? get selfReportConfig;

}
/// @nodoc
class _$PassiveVerificationCopyWithImpl<$Res>
    implements $PassiveVerificationCopyWith<$Res> {
  _$PassiveVerificationCopyWithImpl(this._self, this._then);

  final PassiveVerification _self;
  final $Res Function(PassiveVerification) _then;

/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? checkpoints = null,Object? duration = null,Object? maxBgSeconds = freezed,Object? maxBgExits = freezed,Object? hasAudio = null,Object? sensorConfig = freezed,Object? selfReportConfig = freezed,}) {
  return _then(PassiveVerification(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VerificationLevel,checkpoints: null == checkpoints ? _self._checkpoints : checkpoints // ignore: cast_nullable_to_non_nullable
as List<SessionCheckpoint>,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,maxBgSeconds: freezed == maxBgSeconds ? _self.maxBgSeconds : maxBgSeconds // ignore: cast_nullable_to_non_nullable
as int?,maxBgExits: freezed == maxBgExits ? _self.maxBgExits : maxBgExits // ignore: cast_nullable_to_non_nullable
as int?,hasAudio: null == hasAudio ? _self.hasAudio : hasAudio // ignore: cast_nullable_to_non_nullable
as bool,sensorConfig: freezed == sensorConfig ? _self.sensorConfig : sensorConfig // ignore: cast_nullable_to_non_nullable
as SensorConfig?,selfReportConfig: freezed == selfReportConfig ? _self.selfReportConfig : selfReportConfig // ignore: cast_nullable_to_non_nullable
as SelfReportConfig?,
  ));
}

/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SensorConfigCopyWith<$Res>? get sensorConfig {
    if (_self.sensorConfig == null) {
    return null;
  }

  return $SensorConfigCopyWith<$Res>(_self.sensorConfig!, (value) {
    return _then(_self.copyWith(sensorConfig: value));
  });
}/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SelfReportConfigCopyWith<$Res>? get selfReportConfig {
    if (_self.selfReportConfig == null) {
    return null;
  }

  return $SelfReportConfigCopyWith<$Res>(_self.selfReportConfig!, (value) {
    return _then(_self.copyWith(selfReportConfig: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class CameraVerification extends Verification {
  const CameraVerification({required this.level, final  List<SessionCheckpoint> checkpoints = const [], required this.holdDuration, this.maxRetries = 3, this.useFrontCamera = true, final  String? $type}): _checkpoints = checkpoints,$type = $type ?? 'camera',super._();
  factory CameraVerification.fromJson(Map<String, dynamic> json) => _$CameraVerificationFromJson(json);

@override final  VerificationLevel level;
 final  List<SessionCheckpoint> _checkpoints;
@override@JsonKey() List<SessionCheckpoint> get checkpoints {
  if (_checkpoints is EqualUnmodifiableListView) return _checkpoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_checkpoints);
}

 final  int holdDuration;
@JsonKey() final  int maxRetries;
@JsonKey() final  bool useFrontCamera;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CameraVerificationCopyWith<CameraVerification> get copyWith => _$CameraVerificationCopyWithImpl<CameraVerification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CameraVerificationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CameraVerification&&(identical(other.level, level) || other.level == level)&&const DeepCollectionEquality().equals(other._checkpoints, _checkpoints)&&(identical(other.holdDuration, holdDuration) || other.holdDuration == holdDuration)&&(identical(other.maxRetries, maxRetries) || other.maxRetries == maxRetries)&&(identical(other.useFrontCamera, useFrontCamera) || other.useFrontCamera == useFrontCamera));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,level,const DeepCollectionEquality().hash(_checkpoints),holdDuration,maxRetries,useFrontCamera);

@override
String toString() {
  return 'Verification.camera(level: $level, checkpoints: $checkpoints, holdDuration: $holdDuration, maxRetries: $maxRetries, useFrontCamera: $useFrontCamera)';
}


}

/// @nodoc
abstract mixin class $CameraVerificationCopyWith<$Res> implements $VerificationCopyWith<$Res> {
  factory $CameraVerificationCopyWith(CameraVerification value, $Res Function(CameraVerification) _then) = _$CameraVerificationCopyWithImpl;
@override @useResult
$Res call({
 VerificationLevel level, List<SessionCheckpoint> checkpoints, int holdDuration, int maxRetries, bool useFrontCamera
});




}
/// @nodoc
class _$CameraVerificationCopyWithImpl<$Res>
    implements $CameraVerificationCopyWith<$Res> {
  _$CameraVerificationCopyWithImpl(this._self, this._then);

  final CameraVerification _self;
  final $Res Function(CameraVerification) _then;

/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? checkpoints = null,Object? holdDuration = null,Object? maxRetries = null,Object? useFrontCamera = null,}) {
  return _then(CameraVerification(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VerificationLevel,checkpoints: null == checkpoints ? _self._checkpoints : checkpoints // ignore: cast_nullable_to_non_nullable
as List<SessionCheckpoint>,holdDuration: null == holdDuration ? _self.holdDuration : holdDuration // ignore: cast_nullable_to_non_nullable
as int,maxRetries: null == maxRetries ? _self.maxRetries : maxRetries // ignore: cast_nullable_to_non_nullable
as int,useFrontCamera: null == useFrontCamera ? _self.useFrontCamera : useFrontCamera // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class InteractionVerification extends Verification {
  const InteractionVerification({required this.level, final  List<SessionCheckpoint> checkpoints = const [], this.timerDuration, this.trackAppFocus = false, this.aiConfig, this.requiresMedia = false, final  String? $type}): _checkpoints = checkpoints,$type = $type ?? 'interaction',super._();
  factory InteractionVerification.fromJson(Map<String, dynamic> json) => _$InteractionVerificationFromJson(json);

@override final  VerificationLevel level;
 final  List<SessionCheckpoint> _checkpoints;
@override@JsonKey() List<SessionCheckpoint> get checkpoints {
  if (_checkpoints is EqualUnmodifiableListView) return _checkpoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_checkpoints);
}

 final  int? timerDuration;
@JsonKey() final  bool trackAppFocus;
 final  AiValidationConfig? aiConfig;
@JsonKey() final  bool requiresMedia;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InteractionVerificationCopyWith<InteractionVerification> get copyWith => _$InteractionVerificationCopyWithImpl<InteractionVerification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InteractionVerificationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InteractionVerification&&(identical(other.level, level) || other.level == level)&&const DeepCollectionEquality().equals(other._checkpoints, _checkpoints)&&(identical(other.timerDuration, timerDuration) || other.timerDuration == timerDuration)&&(identical(other.trackAppFocus, trackAppFocus) || other.trackAppFocus == trackAppFocus)&&(identical(other.aiConfig, aiConfig) || other.aiConfig == aiConfig)&&(identical(other.requiresMedia, requiresMedia) || other.requiresMedia == requiresMedia));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,level,const DeepCollectionEquality().hash(_checkpoints),timerDuration,trackAppFocus,aiConfig,requiresMedia);

@override
String toString() {
  return 'Verification.interaction(level: $level, checkpoints: $checkpoints, timerDuration: $timerDuration, trackAppFocus: $trackAppFocus, aiConfig: $aiConfig, requiresMedia: $requiresMedia)';
}


}

/// @nodoc
abstract mixin class $InteractionVerificationCopyWith<$Res> implements $VerificationCopyWith<$Res> {
  factory $InteractionVerificationCopyWith(InteractionVerification value, $Res Function(InteractionVerification) _then) = _$InteractionVerificationCopyWithImpl;
@override @useResult
$Res call({
 VerificationLevel level, List<SessionCheckpoint> checkpoints, int? timerDuration, bool trackAppFocus, AiValidationConfig? aiConfig, bool requiresMedia
});


$AiValidationConfigCopyWith<$Res>? get aiConfig;

}
/// @nodoc
class _$InteractionVerificationCopyWithImpl<$Res>
    implements $InteractionVerificationCopyWith<$Res> {
  _$InteractionVerificationCopyWithImpl(this._self, this._then);

  final InteractionVerification _self;
  final $Res Function(InteractionVerification) _then;

/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? checkpoints = null,Object? timerDuration = freezed,Object? trackAppFocus = null,Object? aiConfig = freezed,Object? requiresMedia = null,}) {
  return _then(InteractionVerification(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VerificationLevel,checkpoints: null == checkpoints ? _self._checkpoints : checkpoints // ignore: cast_nullable_to_non_nullable
as List<SessionCheckpoint>,timerDuration: freezed == timerDuration ? _self.timerDuration : timerDuration // ignore: cast_nullable_to_non_nullable
as int?,trackAppFocus: null == trackAppFocus ? _self.trackAppFocus : trackAppFocus // ignore: cast_nullable_to_non_nullable
as bool,aiConfig: freezed == aiConfig ? _self.aiConfig : aiConfig // ignore: cast_nullable_to_non_nullable
as AiValidationConfig?,requiresMedia: null == requiresMedia ? _self.requiresMedia : requiresMedia // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiValidationConfigCopyWith<$Res>? get aiConfig {
    if (_self.aiConfig == null) {
    return null;
  }

  return $AiValidationConfigCopyWith<$Res>(_self.aiConfig!, (value) {
    return _then(_self.copyWith(aiConfig: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class HybridVerification extends Verification {
  const HybridVerification({required this.level, final  List<SessionCheckpoint> checkpoints = const [], required this.duration, this.maxBgSeconds, this.maxBgExits, this.aiConfig, this.includesCamera = false, final  String? $type}): _checkpoints = checkpoints,$type = $type ?? 'hybrid',super._();
  factory HybridVerification.fromJson(Map<String, dynamic> json) => _$HybridVerificationFromJson(json);

@override final  VerificationLevel level;
 final  List<SessionCheckpoint> _checkpoints;
@override@JsonKey() List<SessionCheckpoint> get checkpoints {
  if (_checkpoints is EqualUnmodifiableListView) return _checkpoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_checkpoints);
}

 final  int duration;
 final  int? maxBgSeconds;
 final  int? maxBgExits;
 final  AiValidationConfig? aiConfig;
@JsonKey() final  bool includesCamera;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HybridVerificationCopyWith<HybridVerification> get copyWith => _$HybridVerificationCopyWithImpl<HybridVerification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HybridVerificationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HybridVerification&&(identical(other.level, level) || other.level == level)&&const DeepCollectionEquality().equals(other._checkpoints, _checkpoints)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.maxBgSeconds, maxBgSeconds) || other.maxBgSeconds == maxBgSeconds)&&(identical(other.maxBgExits, maxBgExits) || other.maxBgExits == maxBgExits)&&(identical(other.aiConfig, aiConfig) || other.aiConfig == aiConfig)&&(identical(other.includesCamera, includesCamera) || other.includesCamera == includesCamera));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,level,const DeepCollectionEquality().hash(_checkpoints),duration,maxBgSeconds,maxBgExits,aiConfig,includesCamera);

@override
String toString() {
  return 'Verification.hybrid(level: $level, checkpoints: $checkpoints, duration: $duration, maxBgSeconds: $maxBgSeconds, maxBgExits: $maxBgExits, aiConfig: $aiConfig, includesCamera: $includesCamera)';
}


}

/// @nodoc
abstract mixin class $HybridVerificationCopyWith<$Res> implements $VerificationCopyWith<$Res> {
  factory $HybridVerificationCopyWith(HybridVerification value, $Res Function(HybridVerification) _then) = _$HybridVerificationCopyWithImpl;
@override @useResult
$Res call({
 VerificationLevel level, List<SessionCheckpoint> checkpoints, int duration, int? maxBgSeconds, int? maxBgExits, AiValidationConfig? aiConfig, bool includesCamera
});


$AiValidationConfigCopyWith<$Res>? get aiConfig;

}
/// @nodoc
class _$HybridVerificationCopyWithImpl<$Res>
    implements $HybridVerificationCopyWith<$Res> {
  _$HybridVerificationCopyWithImpl(this._self, this._then);

  final HybridVerification _self;
  final $Res Function(HybridVerification) _then;

/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? checkpoints = null,Object? duration = null,Object? maxBgSeconds = freezed,Object? maxBgExits = freezed,Object? aiConfig = freezed,Object? includesCamera = null,}) {
  return _then(HybridVerification(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VerificationLevel,checkpoints: null == checkpoints ? _self._checkpoints : checkpoints // ignore: cast_nullable_to_non_nullable
as List<SessionCheckpoint>,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,maxBgSeconds: freezed == maxBgSeconds ? _self.maxBgSeconds : maxBgSeconds // ignore: cast_nullable_to_non_nullable
as int?,maxBgExits: freezed == maxBgExits ? _self.maxBgExits : maxBgExits // ignore: cast_nullable_to_non_nullable
as int?,aiConfig: freezed == aiConfig ? _self.aiConfig : aiConfig // ignore: cast_nullable_to_non_nullable
as AiValidationConfig?,includesCamera: null == includesCamera ? _self.includesCamera : includesCamera // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiValidationConfigCopyWith<$Res>? get aiConfig {
    if (_self.aiConfig == null) {
    return null;
  }

  return $AiValidationConfigCopyWith<$Res>(_self.aiConfig!, (value) {
    return _then(_self.copyWith(aiConfig: value));
  });
}
}


/// @nodoc
mixin _$Task {

 String get id; String get title; String? get description; TaskCategory get category; int get rewardCoins; int get rewardExp; Verification get verification; TaskFrequency get frequency; String? get icon; int? get habitTarget;
/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskCopyWith<Task> get copyWith => _$TaskCopyWithImpl<Task>(this as Task, _$identity);

  /// Serializes this Task to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Task&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.rewardCoins, rewardCoins) || other.rewardCoins == rewardCoins)&&(identical(other.rewardExp, rewardExp) || other.rewardExp == rewardExp)&&(identical(other.verification, verification) || other.verification == verification)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.habitTarget, habitTarget) || other.habitTarget == habitTarget));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,category,rewardCoins,rewardExp,verification,frequency,icon,habitTarget);

@override
String toString() {
  return 'Task(id: $id, title: $title, description: $description, category: $category, rewardCoins: $rewardCoins, rewardExp: $rewardExp, verification: $verification, frequency: $frequency, icon: $icon, habitTarget: $habitTarget)';
}


}

/// @nodoc
abstract mixin class $TaskCopyWith<$Res>  {
  factory $TaskCopyWith(Task value, $Res Function(Task) _then) = _$TaskCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? description, TaskCategory category, int rewardCoins, int rewardExp, Verification verification, TaskFrequency frequency, String? icon, int? habitTarget
});


$VerificationCopyWith<$Res> get verification;

}
/// @nodoc
class _$TaskCopyWithImpl<$Res>
    implements $TaskCopyWith<$Res> {
  _$TaskCopyWithImpl(this._self, this._then);

  final Task _self;
  final $Res Function(Task) _then;

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? category = null,Object? rewardCoins = null,Object? rewardExp = null,Object? verification = null,Object? frequency = null,Object? icon = freezed,Object? habitTarget = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as TaskCategory,rewardCoins: null == rewardCoins ? _self.rewardCoins : rewardCoins // ignore: cast_nullable_to_non_nullable
as int,rewardExp: null == rewardExp ? _self.rewardExp : rewardExp // ignore: cast_nullable_to_non_nullable
as int,verification: null == verification ? _self.verification : verification // ignore: cast_nullable_to_non_nullable
as Verification,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as TaskFrequency,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,habitTarget: freezed == habitTarget ? _self.habitTarget : habitTarget // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationCopyWith<$Res> get verification {
  
  return $VerificationCopyWith<$Res>(_self.verification, (value) {
    return _then(_self.copyWith(verification: value));
  });
}
}


/// Adds pattern-matching-related methods to [Task].
extension TaskPatterns on Task {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Task value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Task() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Task value)  $default,){
final _that = this;
switch (_that) {
case _Task():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Task value)?  $default,){
final _that = this;
switch (_that) {
case _Task() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  TaskCategory category,  int rewardCoins,  int rewardExp,  Verification verification,  TaskFrequency frequency,  String? icon,  int? habitTarget)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Task() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.category,_that.rewardCoins,_that.rewardExp,_that.verification,_that.frequency,_that.icon,_that.habitTarget);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  TaskCategory category,  int rewardCoins,  int rewardExp,  Verification verification,  TaskFrequency frequency,  String? icon,  int? habitTarget)  $default,) {final _that = this;
switch (_that) {
case _Task():
return $default(_that.id,_that.title,_that.description,_that.category,_that.rewardCoins,_that.rewardExp,_that.verification,_that.frequency,_that.icon,_that.habitTarget);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? description,  TaskCategory category,  int rewardCoins,  int rewardExp,  Verification verification,  TaskFrequency frequency,  String? icon,  int? habitTarget)?  $default,) {final _that = this;
switch (_that) {
case _Task() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.category,_that.rewardCoins,_that.rewardExp,_that.verification,_that.frequency,_that.icon,_that.habitTarget);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Task implements Task {
  const _Task({required this.id, required this.title, this.description, required this.category, required this.rewardCoins, required this.rewardExp, required this.verification, this.frequency = TaskFrequency.daily, this.icon, this.habitTarget});
  factory _Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? description;
@override final  TaskCategory category;
@override final  int rewardCoins;
@override final  int rewardExp;
@override final  Verification verification;
@override@JsonKey() final  TaskFrequency frequency;
@override final  String? icon;
@override final  int? habitTarget;

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskCopyWith<_Task> get copyWith => __$TaskCopyWithImpl<_Task>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Task&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.rewardCoins, rewardCoins) || other.rewardCoins == rewardCoins)&&(identical(other.rewardExp, rewardExp) || other.rewardExp == rewardExp)&&(identical(other.verification, verification) || other.verification == verification)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.habitTarget, habitTarget) || other.habitTarget == habitTarget));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,category,rewardCoins,rewardExp,verification,frequency,icon,habitTarget);

@override
String toString() {
  return 'Task(id: $id, title: $title, description: $description, category: $category, rewardCoins: $rewardCoins, rewardExp: $rewardExp, verification: $verification, frequency: $frequency, icon: $icon, habitTarget: $habitTarget)';
}


}

/// @nodoc
abstract mixin class _$TaskCopyWith<$Res> implements $TaskCopyWith<$Res> {
  factory _$TaskCopyWith(_Task value, $Res Function(_Task) _then) = __$TaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? description, TaskCategory category, int rewardCoins, int rewardExp, Verification verification, TaskFrequency frequency, String? icon, int? habitTarget
});


@override $VerificationCopyWith<$Res> get verification;

}
/// @nodoc
class __$TaskCopyWithImpl<$Res>
    implements _$TaskCopyWith<$Res> {
  __$TaskCopyWithImpl(this._self, this._then);

  final _Task _self;
  final $Res Function(_Task) _then;

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? category = null,Object? rewardCoins = null,Object? rewardExp = null,Object? verification = null,Object? frequency = null,Object? icon = freezed,Object? habitTarget = freezed,}) {
  return _then(_Task(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as TaskCategory,rewardCoins: null == rewardCoins ? _self.rewardCoins : rewardCoins // ignore: cast_nullable_to_non_nullable
as int,rewardExp: null == rewardExp ? _self.rewardExp : rewardExp // ignore: cast_nullable_to_non_nullable
as int,verification: null == verification ? _self.verification : verification // ignore: cast_nullable_to_non_nullable
as Verification,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as TaskFrequency,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,habitTarget: freezed == habitTarget ? _self.habitTarget : habitTarget // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationCopyWith<$Res> get verification {
  
  return $VerificationCopyWith<$Res>(_self.verification, (value) {
    return _then(_self.copyWith(verification: value));
  });
}
}


/// @nodoc
mixin _$TaskProgress {

 String get taskId; bool get completed; DateTime? get completedAt; int get currentStreak; String? get lastDoneDate; Map<String, String> get checkpointAnswers;
/// Create a copy of TaskProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskProgressCopyWith<TaskProgress> get copyWith => _$TaskProgressCopyWithImpl<TaskProgress>(this as TaskProgress, _$identity);

  /// Serializes this TaskProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskProgress&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.lastDoneDate, lastDoneDate) || other.lastDoneDate == lastDoneDate)&&const DeepCollectionEquality().equals(other.checkpointAnswers, checkpointAnswers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,taskId,completed,completedAt,currentStreak,lastDoneDate,const DeepCollectionEquality().hash(checkpointAnswers));

@override
String toString() {
  return 'TaskProgress(taskId: $taskId, completed: $completed, completedAt: $completedAt, currentStreak: $currentStreak, lastDoneDate: $lastDoneDate, checkpointAnswers: $checkpointAnswers)';
}


}

/// @nodoc
abstract mixin class $TaskProgressCopyWith<$Res>  {
  factory $TaskProgressCopyWith(TaskProgress value, $Res Function(TaskProgress) _then) = _$TaskProgressCopyWithImpl;
@useResult
$Res call({
 String taskId, bool completed, DateTime? completedAt, int currentStreak, String? lastDoneDate, Map<String, String> checkpointAnswers
});




}
/// @nodoc
class _$TaskProgressCopyWithImpl<$Res>
    implements $TaskProgressCopyWith<$Res> {
  _$TaskProgressCopyWithImpl(this._self, this._then);

  final TaskProgress _self;
  final $Res Function(TaskProgress) _then;

/// Create a copy of TaskProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? taskId = null,Object? completed = null,Object? completedAt = freezed,Object? currentStreak = null,Object? lastDoneDate = freezed,Object? checkpointAnswers = null,}) {
  return _then(_self.copyWith(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,lastDoneDate: freezed == lastDoneDate ? _self.lastDoneDate : lastDoneDate // ignore: cast_nullable_to_non_nullable
as String?,checkpointAnswers: null == checkpointAnswers ? _self.checkpointAnswers : checkpointAnswers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskProgress].
extension TaskProgressPatterns on TaskProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskProgress value)  $default,){
final _that = this;
switch (_that) {
case _TaskProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskProgress value)?  $default,){
final _that = this;
switch (_that) {
case _TaskProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String taskId,  bool completed,  DateTime? completedAt,  int currentStreak,  String? lastDoneDate,  Map<String, String> checkpointAnswers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskProgress() when $default != null:
return $default(_that.taskId,_that.completed,_that.completedAt,_that.currentStreak,_that.lastDoneDate,_that.checkpointAnswers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String taskId,  bool completed,  DateTime? completedAt,  int currentStreak,  String? lastDoneDate,  Map<String, String> checkpointAnswers)  $default,) {final _that = this;
switch (_that) {
case _TaskProgress():
return $default(_that.taskId,_that.completed,_that.completedAt,_that.currentStreak,_that.lastDoneDate,_that.checkpointAnswers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String taskId,  bool completed,  DateTime? completedAt,  int currentStreak,  String? lastDoneDate,  Map<String, String> checkpointAnswers)?  $default,) {final _that = this;
switch (_that) {
case _TaskProgress() when $default != null:
return $default(_that.taskId,_that.completed,_that.completedAt,_that.currentStreak,_that.lastDoneDate,_that.checkpointAnswers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskProgress implements TaskProgress {
  const _TaskProgress({required this.taskId, this.completed = false, this.completedAt, this.currentStreak = 0, this.lastDoneDate, final  Map<String, String> checkpointAnswers = const {}}): _checkpointAnswers = checkpointAnswers;
  factory _TaskProgress.fromJson(Map<String, dynamic> json) => _$TaskProgressFromJson(json);

@override final  String taskId;
@override@JsonKey() final  bool completed;
@override final  DateTime? completedAt;
@override@JsonKey() final  int currentStreak;
@override final  String? lastDoneDate;
 final  Map<String, String> _checkpointAnswers;
@override@JsonKey() Map<String, String> get checkpointAnswers {
  if (_checkpointAnswers is EqualUnmodifiableMapView) return _checkpointAnswers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_checkpointAnswers);
}


/// Create a copy of TaskProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskProgressCopyWith<_TaskProgress> get copyWith => __$TaskProgressCopyWithImpl<_TaskProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskProgressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskProgress&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.lastDoneDate, lastDoneDate) || other.lastDoneDate == lastDoneDate)&&const DeepCollectionEquality().equals(other._checkpointAnswers, _checkpointAnswers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,taskId,completed,completedAt,currentStreak,lastDoneDate,const DeepCollectionEquality().hash(_checkpointAnswers));

@override
String toString() {
  return 'TaskProgress(taskId: $taskId, completed: $completed, completedAt: $completedAt, currentStreak: $currentStreak, lastDoneDate: $lastDoneDate, checkpointAnswers: $checkpointAnswers)';
}


}

/// @nodoc
abstract mixin class _$TaskProgressCopyWith<$Res> implements $TaskProgressCopyWith<$Res> {
  factory _$TaskProgressCopyWith(_TaskProgress value, $Res Function(_TaskProgress) _then) = __$TaskProgressCopyWithImpl;
@override @useResult
$Res call({
 String taskId, bool completed, DateTime? completedAt, int currentStreak, String? lastDoneDate, Map<String, String> checkpointAnswers
});




}
/// @nodoc
class __$TaskProgressCopyWithImpl<$Res>
    implements _$TaskProgressCopyWith<$Res> {
  __$TaskProgressCopyWithImpl(this._self, this._then);

  final _TaskProgress _self;
  final $Res Function(_TaskProgress) _then;

/// Create a copy of TaskProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? completed = null,Object? completedAt = freezed,Object? currentStreak = null,Object? lastDoneDate = freezed,Object? checkpointAnswers = null,}) {
  return _then(_TaskProgress(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,lastDoneDate: freezed == lastDoneDate ? _self.lastDoneDate : lastDoneDate // ignore: cast_nullable_to_non_nullable
as String?,checkpointAnswers: null == checkpointAnswers ? _self._checkpointAnswers : checkpointAnswers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

// dart format on
