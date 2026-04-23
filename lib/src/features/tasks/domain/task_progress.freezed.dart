// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DailyTaskProgress {

/// Reference to task catalog id.
 String get taskId;/// Date string "2026-04-12".
 String get date; bool get completed; DateTime? get completedAt;/// Answers collected during verification session.
 Map<String, String> get checkpointAnswers;/// Confidence score from verification (0.0–1.0).
 double? get confidenceScore;
/// Create a copy of DailyTaskProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyTaskProgressCopyWith<DailyTaskProgress> get copyWith => _$DailyTaskProgressCopyWithImpl<DailyTaskProgress>(this as DailyTaskProgress, _$identity);

  /// Serializes this DailyTaskProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyTaskProgress&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.date, date) || other.date == date)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&const DeepCollectionEquality().equals(other.checkpointAnswers, checkpointAnswers)&&(identical(other.confidenceScore, confidenceScore) || other.confidenceScore == confidenceScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,taskId,date,completed,completedAt,const DeepCollectionEquality().hash(checkpointAnswers),confidenceScore);

@override
String toString() {
  return 'DailyTaskProgress(taskId: $taskId, date: $date, completed: $completed, completedAt: $completedAt, checkpointAnswers: $checkpointAnswers, confidenceScore: $confidenceScore)';
}


}

/// @nodoc
abstract mixin class $DailyTaskProgressCopyWith<$Res>  {
  factory $DailyTaskProgressCopyWith(DailyTaskProgress value, $Res Function(DailyTaskProgress) _then) = _$DailyTaskProgressCopyWithImpl;
@useResult
$Res call({
 String taskId, String date, bool completed, DateTime? completedAt, Map<String, String> checkpointAnswers, double? confidenceScore
});




}
/// @nodoc
class _$DailyTaskProgressCopyWithImpl<$Res>
    implements $DailyTaskProgressCopyWith<$Res> {
  _$DailyTaskProgressCopyWithImpl(this._self, this._then);

  final DailyTaskProgress _self;
  final $Res Function(DailyTaskProgress) _then;

/// Create a copy of DailyTaskProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? taskId = null,Object? date = null,Object? completed = null,Object? completedAt = freezed,Object? checkpointAnswers = null,Object? confidenceScore = freezed,}) {
  return _then(_self.copyWith(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,checkpointAnswers: null == checkpointAnswers ? _self.checkpointAnswers : checkpointAnswers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,confidenceScore: freezed == confidenceScore ? _self.confidenceScore : confidenceScore // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyTaskProgress].
extension DailyTaskProgressPatterns on DailyTaskProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyTaskProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyTaskProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyTaskProgress value)  $default,){
final _that = this;
switch (_that) {
case _DailyTaskProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyTaskProgress value)?  $default,){
final _that = this;
switch (_that) {
case _DailyTaskProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String taskId,  String date,  bool completed,  DateTime? completedAt,  Map<String, String> checkpointAnswers,  double? confidenceScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyTaskProgress() when $default != null:
return $default(_that.taskId,_that.date,_that.completed,_that.completedAt,_that.checkpointAnswers,_that.confidenceScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String taskId,  String date,  bool completed,  DateTime? completedAt,  Map<String, String> checkpointAnswers,  double? confidenceScore)  $default,) {final _that = this;
switch (_that) {
case _DailyTaskProgress():
return $default(_that.taskId,_that.date,_that.completed,_that.completedAt,_that.checkpointAnswers,_that.confidenceScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String taskId,  String date,  bool completed,  DateTime? completedAt,  Map<String, String> checkpointAnswers,  double? confidenceScore)?  $default,) {final _that = this;
switch (_that) {
case _DailyTaskProgress() when $default != null:
return $default(_that.taskId,_that.date,_that.completed,_that.completedAt,_that.checkpointAnswers,_that.confidenceScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyTaskProgress implements DailyTaskProgress {
  const _DailyTaskProgress({required this.taskId, required this.date, this.completed = false, this.completedAt, final  Map<String, String> checkpointAnswers = const {}, this.confidenceScore}): _checkpointAnswers = checkpointAnswers;
  factory _DailyTaskProgress.fromJson(Map<String, dynamic> json) => _$DailyTaskProgressFromJson(json);

/// Reference to task catalog id.
@override final  String taskId;
/// Date string "2026-04-12".
@override final  String date;
@override@JsonKey() final  bool completed;
@override final  DateTime? completedAt;
/// Answers collected during verification session.
 final  Map<String, String> _checkpointAnswers;
/// Answers collected during verification session.
@override@JsonKey() Map<String, String> get checkpointAnswers {
  if (_checkpointAnswers is EqualUnmodifiableMapView) return _checkpointAnswers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_checkpointAnswers);
}

/// Confidence score from verification (0.0–1.0).
@override final  double? confidenceScore;

/// Create a copy of DailyTaskProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyTaskProgressCopyWith<_DailyTaskProgress> get copyWith => __$DailyTaskProgressCopyWithImpl<_DailyTaskProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyTaskProgressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyTaskProgress&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.date, date) || other.date == date)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&const DeepCollectionEquality().equals(other._checkpointAnswers, _checkpointAnswers)&&(identical(other.confidenceScore, confidenceScore) || other.confidenceScore == confidenceScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,taskId,date,completed,completedAt,const DeepCollectionEquality().hash(_checkpointAnswers),confidenceScore);

@override
String toString() {
  return 'DailyTaskProgress(taskId: $taskId, date: $date, completed: $completed, completedAt: $completedAt, checkpointAnswers: $checkpointAnswers, confidenceScore: $confidenceScore)';
}


}

/// @nodoc
abstract mixin class _$DailyTaskProgressCopyWith<$Res> implements $DailyTaskProgressCopyWith<$Res> {
  factory _$DailyTaskProgressCopyWith(_DailyTaskProgress value, $Res Function(_DailyTaskProgress) _then) = __$DailyTaskProgressCopyWithImpl;
@override @useResult
$Res call({
 String taskId, String date, bool completed, DateTime? completedAt, Map<String, String> checkpointAnswers, double? confidenceScore
});




}
/// @nodoc
class __$DailyTaskProgressCopyWithImpl<$Res>
    implements _$DailyTaskProgressCopyWith<$Res> {
  __$DailyTaskProgressCopyWithImpl(this._self, this._then);

  final _DailyTaskProgress _self;
  final $Res Function(_DailyTaskProgress) _then;

/// Create a copy of DailyTaskProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? date = null,Object? completed = null,Object? completedAt = freezed,Object? checkpointAnswers = null,Object? confidenceScore = freezed,}) {
  return _then(_DailyTaskProgress(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,checkpointAnswers: null == checkpointAnswers ? _self._checkpointAnswers : checkpointAnswers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,confidenceScore: freezed == confidenceScore ? _self.confidenceScore : confidenceScore // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
