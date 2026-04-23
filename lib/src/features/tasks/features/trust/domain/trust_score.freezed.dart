// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trust_score.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrustScore {

 double get score; int get totalCompleted; int get flagCount;@NullableTimestampConverter() DateTime? get lastUpdated; List<TrustSignal> get recentSignals;
/// Create a copy of TrustScore
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrustScoreCopyWith<TrustScore> get copyWith => _$TrustScoreCopyWithImpl<TrustScore>(this as TrustScore, _$identity);

  /// Serializes this TrustScore to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrustScore&&(identical(other.score, score) || other.score == score)&&(identical(other.totalCompleted, totalCompleted) || other.totalCompleted == totalCompleted)&&(identical(other.flagCount, flagCount) || other.flagCount == flagCount)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated)&&const DeepCollectionEquality().equals(other.recentSignals, recentSignals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,score,totalCompleted,flagCount,lastUpdated,const DeepCollectionEquality().hash(recentSignals));

@override
String toString() {
  return 'TrustScore(score: $score, totalCompleted: $totalCompleted, flagCount: $flagCount, lastUpdated: $lastUpdated, recentSignals: $recentSignals)';
}


}

/// @nodoc
abstract mixin class $TrustScoreCopyWith<$Res>  {
  factory $TrustScoreCopyWith(TrustScore value, $Res Function(TrustScore) _then) = _$TrustScoreCopyWithImpl;
@useResult
$Res call({
 double score, int totalCompleted, int flagCount,@NullableTimestampConverter() DateTime? lastUpdated, List<TrustSignal> recentSignals
});




}
/// @nodoc
class _$TrustScoreCopyWithImpl<$Res>
    implements $TrustScoreCopyWith<$Res> {
  _$TrustScoreCopyWithImpl(this._self, this._then);

  final TrustScore _self;
  final $Res Function(TrustScore) _then;

/// Create a copy of TrustScore
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? score = null,Object? totalCompleted = null,Object? flagCount = null,Object? lastUpdated = freezed,Object? recentSignals = null,}) {
  return _then(_self.copyWith(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,totalCompleted: null == totalCompleted ? _self.totalCompleted : totalCompleted // ignore: cast_nullable_to_non_nullable
as int,flagCount: null == flagCount ? _self.flagCount : flagCount // ignore: cast_nullable_to_non_nullable
as int,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,recentSignals: null == recentSignals ? _self.recentSignals : recentSignals // ignore: cast_nullable_to_non_nullable
as List<TrustSignal>,
  ));
}

}


/// Adds pattern-matching-related methods to [TrustScore].
extension TrustScorePatterns on TrustScore {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrustScore value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrustScore() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrustScore value)  $default,){
final _that = this;
switch (_that) {
case _TrustScore():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrustScore value)?  $default,){
final _that = this;
switch (_that) {
case _TrustScore() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double score,  int totalCompleted,  int flagCount, @NullableTimestampConverter()  DateTime? lastUpdated,  List<TrustSignal> recentSignals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrustScore() when $default != null:
return $default(_that.score,_that.totalCompleted,_that.flagCount,_that.lastUpdated,_that.recentSignals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double score,  int totalCompleted,  int flagCount, @NullableTimestampConverter()  DateTime? lastUpdated,  List<TrustSignal> recentSignals)  $default,) {final _that = this;
switch (_that) {
case _TrustScore():
return $default(_that.score,_that.totalCompleted,_that.flagCount,_that.lastUpdated,_that.recentSignals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double score,  int totalCompleted,  int flagCount, @NullableTimestampConverter()  DateTime? lastUpdated,  List<TrustSignal> recentSignals)?  $default,) {final _that = this;
switch (_that) {
case _TrustScore() when $default != null:
return $default(_that.score,_that.totalCompleted,_that.flagCount,_that.lastUpdated,_that.recentSignals);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrustScore extends TrustScore {
  const _TrustScore({this.score = 0.5, this.totalCompleted = 0, this.flagCount = 0, @NullableTimestampConverter() this.lastUpdated, final  List<TrustSignal> recentSignals = const []}): _recentSignals = recentSignals,super._();
  factory _TrustScore.fromJson(Map<String, dynamic> json) => _$TrustScoreFromJson(json);

@override@JsonKey() final  double score;
@override@JsonKey() final  int totalCompleted;
@override@JsonKey() final  int flagCount;
@override@NullableTimestampConverter() final  DateTime? lastUpdated;
 final  List<TrustSignal> _recentSignals;
@override@JsonKey() List<TrustSignal> get recentSignals {
  if (_recentSignals is EqualUnmodifiableListView) return _recentSignals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentSignals);
}


/// Create a copy of TrustScore
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrustScoreCopyWith<_TrustScore> get copyWith => __$TrustScoreCopyWithImpl<_TrustScore>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrustScoreToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrustScore&&(identical(other.score, score) || other.score == score)&&(identical(other.totalCompleted, totalCompleted) || other.totalCompleted == totalCompleted)&&(identical(other.flagCount, flagCount) || other.flagCount == flagCount)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated)&&const DeepCollectionEquality().equals(other._recentSignals, _recentSignals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,score,totalCompleted,flagCount,lastUpdated,const DeepCollectionEquality().hash(_recentSignals));

@override
String toString() {
  return 'TrustScore(score: $score, totalCompleted: $totalCompleted, flagCount: $flagCount, lastUpdated: $lastUpdated, recentSignals: $recentSignals)';
}


}

/// @nodoc
abstract mixin class _$TrustScoreCopyWith<$Res> implements $TrustScoreCopyWith<$Res> {
  factory _$TrustScoreCopyWith(_TrustScore value, $Res Function(_TrustScore) _then) = __$TrustScoreCopyWithImpl;
@override @useResult
$Res call({
 double score, int totalCompleted, int flagCount,@NullableTimestampConverter() DateTime? lastUpdated, List<TrustSignal> recentSignals
});




}
/// @nodoc
class __$TrustScoreCopyWithImpl<$Res>
    implements _$TrustScoreCopyWith<$Res> {
  __$TrustScoreCopyWithImpl(this._self, this._then);

  final _TrustScore _self;
  final $Res Function(_TrustScore) _then;

/// Create a copy of TrustScore
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? score = null,Object? totalCompleted = null,Object? flagCount = null,Object? lastUpdated = freezed,Object? recentSignals = null,}) {
  return _then(_TrustScore(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,totalCompleted: null == totalCompleted ? _self.totalCompleted : totalCompleted // ignore: cast_nullable_to_non_nullable
as int,flagCount: null == flagCount ? _self.flagCount : flagCount // ignore: cast_nullable_to_non_nullable
as int,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,recentSignals: null == recentSignals ? _self._recentSignals : recentSignals // ignore: cast_nullable_to_non_nullable
as List<TrustSignal>,
  ));
}


}


/// @nodoc
mixin _$TrustSignal {

 String get type; double get delta;@NullableTimestampConverter() DateTime? get timestamp; String? get taskId; String? get reason;
/// Create a copy of TrustSignal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrustSignalCopyWith<TrustSignal> get copyWith => _$TrustSignalCopyWithImpl<TrustSignal>(this as TrustSignal, _$identity);

  /// Serializes this TrustSignal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrustSignal&&(identical(other.type, type) || other.type == type)&&(identical(other.delta, delta) || other.delta == delta)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,delta,timestamp,taskId,reason);

@override
String toString() {
  return 'TrustSignal(type: $type, delta: $delta, timestamp: $timestamp, taskId: $taskId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $TrustSignalCopyWith<$Res>  {
  factory $TrustSignalCopyWith(TrustSignal value, $Res Function(TrustSignal) _then) = _$TrustSignalCopyWithImpl;
@useResult
$Res call({
 String type, double delta,@NullableTimestampConverter() DateTime? timestamp, String? taskId, String? reason
});




}
/// @nodoc
class _$TrustSignalCopyWithImpl<$Res>
    implements $TrustSignalCopyWith<$Res> {
  _$TrustSignalCopyWithImpl(this._self, this._then);

  final TrustSignal _self;
  final $Res Function(TrustSignal) _then;

/// Create a copy of TrustSignal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? delta = null,Object? timestamp = freezed,Object? taskId = freezed,Object? reason = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as double,timestamp: freezed == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrustSignal].
extension TrustSignalPatterns on TrustSignal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrustSignal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrustSignal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrustSignal value)  $default,){
final _that = this;
switch (_that) {
case _TrustSignal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrustSignal value)?  $default,){
final _that = this;
switch (_that) {
case _TrustSignal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  double delta, @NullableTimestampConverter()  DateTime? timestamp,  String? taskId,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrustSignal() when $default != null:
return $default(_that.type,_that.delta,_that.timestamp,_that.taskId,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  double delta, @NullableTimestampConverter()  DateTime? timestamp,  String? taskId,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _TrustSignal():
return $default(_that.type,_that.delta,_that.timestamp,_that.taskId,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  double delta, @NullableTimestampConverter()  DateTime? timestamp,  String? taskId,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _TrustSignal() when $default != null:
return $default(_that.type,_that.delta,_that.timestamp,_that.taskId,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrustSignal implements TrustSignal {
  const _TrustSignal({required this.type, required this.delta, @NullableTimestampConverter() this.timestamp, this.taskId, this.reason});
  factory _TrustSignal.fromJson(Map<String, dynamic> json) => _$TrustSignalFromJson(json);

@override final  String type;
@override final  double delta;
@override@NullableTimestampConverter() final  DateTime? timestamp;
@override final  String? taskId;
@override final  String? reason;

/// Create a copy of TrustSignal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrustSignalCopyWith<_TrustSignal> get copyWith => __$TrustSignalCopyWithImpl<_TrustSignal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrustSignalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrustSignal&&(identical(other.type, type) || other.type == type)&&(identical(other.delta, delta) || other.delta == delta)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,delta,timestamp,taskId,reason);

@override
String toString() {
  return 'TrustSignal(type: $type, delta: $delta, timestamp: $timestamp, taskId: $taskId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$TrustSignalCopyWith<$Res> implements $TrustSignalCopyWith<$Res> {
  factory _$TrustSignalCopyWith(_TrustSignal value, $Res Function(_TrustSignal) _then) = __$TrustSignalCopyWithImpl;
@override @useResult
$Res call({
 String type, double delta,@NullableTimestampConverter() DateTime? timestamp, String? taskId, String? reason
});




}
/// @nodoc
class __$TrustSignalCopyWithImpl<$Res>
    implements _$TrustSignalCopyWith<$Res> {
  __$TrustSignalCopyWithImpl(this._self, this._then);

  final _TrustSignal _self;
  final $Res Function(_TrustSignal) _then;

/// Create a copy of TrustSignal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? delta = null,Object? timestamp = freezed,Object? taskId = freezed,Object? reason = freezed,}) {
  return _then(_TrustSignal(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as double,timestamp: freezed == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
