// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskSessionState {

 SessionStatus get status;/// 0.0–1.0 overall progress.
 double get progress;/// Seconds remaining (if timed).
 int? get secondsRemaining;/// Current checkpoint to show (if status == checkpoint).
 SessionCheckpoint? get activeCheckpoint;/// Number of background exits so far.
 int get backgroundExitCount;/// Total seconds spent in background.
 int get totalBackgroundSeconds;/// Warning message to show (e.g. "Вернись в приложение").
 String? get warning;/// Collected checkpoint answers.
 Map<String, String> get checkpointAnswers;
/// Create a copy of TaskSessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskSessionStateCopyWith<TaskSessionState> get copyWith => _$TaskSessionStateCopyWithImpl<TaskSessionState>(this as TaskSessionState, _$identity);

  /// Serializes this TaskSessionState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskSessionState&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.secondsRemaining, secondsRemaining) || other.secondsRemaining == secondsRemaining)&&(identical(other.activeCheckpoint, activeCheckpoint) || other.activeCheckpoint == activeCheckpoint)&&(identical(other.backgroundExitCount, backgroundExitCount) || other.backgroundExitCount == backgroundExitCount)&&(identical(other.totalBackgroundSeconds, totalBackgroundSeconds) || other.totalBackgroundSeconds == totalBackgroundSeconds)&&(identical(other.warning, warning) || other.warning == warning)&&const DeepCollectionEquality().equals(other.checkpointAnswers, checkpointAnswers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,progress,secondsRemaining,activeCheckpoint,backgroundExitCount,totalBackgroundSeconds,warning,const DeepCollectionEquality().hash(checkpointAnswers));

@override
String toString() {
  return 'TaskSessionState(status: $status, progress: $progress, secondsRemaining: $secondsRemaining, activeCheckpoint: $activeCheckpoint, backgroundExitCount: $backgroundExitCount, totalBackgroundSeconds: $totalBackgroundSeconds, warning: $warning, checkpointAnswers: $checkpointAnswers)';
}


}

/// @nodoc
abstract mixin class $TaskSessionStateCopyWith<$Res>  {
  factory $TaskSessionStateCopyWith(TaskSessionState value, $Res Function(TaskSessionState) _then) = _$TaskSessionStateCopyWithImpl;
@useResult
$Res call({
 SessionStatus status, double progress, int? secondsRemaining, SessionCheckpoint? activeCheckpoint, int backgroundExitCount, int totalBackgroundSeconds, String? warning, Map<String, String> checkpointAnswers
});


$SessionCheckpointCopyWith<$Res>? get activeCheckpoint;

}
/// @nodoc
class _$TaskSessionStateCopyWithImpl<$Res>
    implements $TaskSessionStateCopyWith<$Res> {
  _$TaskSessionStateCopyWithImpl(this._self, this._then);

  final TaskSessionState _self;
  final $Res Function(TaskSessionState) _then;

/// Create a copy of TaskSessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? progress = null,Object? secondsRemaining = freezed,Object? activeCheckpoint = freezed,Object? backgroundExitCount = null,Object? totalBackgroundSeconds = null,Object? warning = freezed,Object? checkpointAnswers = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SessionStatus,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,secondsRemaining: freezed == secondsRemaining ? _self.secondsRemaining : secondsRemaining // ignore: cast_nullable_to_non_nullable
as int?,activeCheckpoint: freezed == activeCheckpoint ? _self.activeCheckpoint : activeCheckpoint // ignore: cast_nullable_to_non_nullable
as SessionCheckpoint?,backgroundExitCount: null == backgroundExitCount ? _self.backgroundExitCount : backgroundExitCount // ignore: cast_nullable_to_non_nullable
as int,totalBackgroundSeconds: null == totalBackgroundSeconds ? _self.totalBackgroundSeconds : totalBackgroundSeconds // ignore: cast_nullable_to_non_nullable
as int,warning: freezed == warning ? _self.warning : warning // ignore: cast_nullable_to_non_nullable
as String?,checkpointAnswers: null == checkpointAnswers ? _self.checkpointAnswers : checkpointAnswers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}
/// Create a copy of TaskSessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionCheckpointCopyWith<$Res>? get activeCheckpoint {
    if (_self.activeCheckpoint == null) {
    return null;
  }

  return $SessionCheckpointCopyWith<$Res>(_self.activeCheckpoint!, (value) {
    return _then(_self.copyWith(activeCheckpoint: value));
  });
}
}


/// Adds pattern-matching-related methods to [TaskSessionState].
extension TaskSessionStatePatterns on TaskSessionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskSessionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskSessionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskSessionState value)  $default,){
final _that = this;
switch (_that) {
case _TaskSessionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskSessionState value)?  $default,){
final _that = this;
switch (_that) {
case _TaskSessionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SessionStatus status,  double progress,  int? secondsRemaining,  SessionCheckpoint? activeCheckpoint,  int backgroundExitCount,  int totalBackgroundSeconds,  String? warning,  Map<String, String> checkpointAnswers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskSessionState() when $default != null:
return $default(_that.status,_that.progress,_that.secondsRemaining,_that.activeCheckpoint,_that.backgroundExitCount,_that.totalBackgroundSeconds,_that.warning,_that.checkpointAnswers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SessionStatus status,  double progress,  int? secondsRemaining,  SessionCheckpoint? activeCheckpoint,  int backgroundExitCount,  int totalBackgroundSeconds,  String? warning,  Map<String, String> checkpointAnswers)  $default,) {final _that = this;
switch (_that) {
case _TaskSessionState():
return $default(_that.status,_that.progress,_that.secondsRemaining,_that.activeCheckpoint,_that.backgroundExitCount,_that.totalBackgroundSeconds,_that.warning,_that.checkpointAnswers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SessionStatus status,  double progress,  int? secondsRemaining,  SessionCheckpoint? activeCheckpoint,  int backgroundExitCount,  int totalBackgroundSeconds,  String? warning,  Map<String, String> checkpointAnswers)?  $default,) {final _that = this;
switch (_that) {
case _TaskSessionState() when $default != null:
return $default(_that.status,_that.progress,_that.secondsRemaining,_that.activeCheckpoint,_that.backgroundExitCount,_that.totalBackgroundSeconds,_that.warning,_that.checkpointAnswers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskSessionState extends TaskSessionState {
  const _TaskSessionState({this.status = SessionStatus.idle, this.progress = 0, this.secondsRemaining, this.activeCheckpoint, this.backgroundExitCount = 0, this.totalBackgroundSeconds = 0, this.warning, final  Map<String, String> checkpointAnswers = const {}}): _checkpointAnswers = checkpointAnswers,super._();
  factory _TaskSessionState.fromJson(Map<String, dynamic> json) => _$TaskSessionStateFromJson(json);

@override@JsonKey() final  SessionStatus status;
/// 0.0–1.0 overall progress.
@override@JsonKey() final  double progress;
/// Seconds remaining (if timed).
@override final  int? secondsRemaining;
/// Current checkpoint to show (if status == checkpoint).
@override final  SessionCheckpoint? activeCheckpoint;
/// Number of background exits so far.
@override@JsonKey() final  int backgroundExitCount;
/// Total seconds spent in background.
@override@JsonKey() final  int totalBackgroundSeconds;
/// Warning message to show (e.g. "Вернись в приложение").
@override final  String? warning;
/// Collected checkpoint answers.
 final  Map<String, String> _checkpointAnswers;
/// Collected checkpoint answers.
@override@JsonKey() Map<String, String> get checkpointAnswers {
  if (_checkpointAnswers is EqualUnmodifiableMapView) return _checkpointAnswers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_checkpointAnswers);
}


/// Create a copy of TaskSessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskSessionStateCopyWith<_TaskSessionState> get copyWith => __$TaskSessionStateCopyWithImpl<_TaskSessionState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskSessionStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskSessionState&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.secondsRemaining, secondsRemaining) || other.secondsRemaining == secondsRemaining)&&(identical(other.activeCheckpoint, activeCheckpoint) || other.activeCheckpoint == activeCheckpoint)&&(identical(other.backgroundExitCount, backgroundExitCount) || other.backgroundExitCount == backgroundExitCount)&&(identical(other.totalBackgroundSeconds, totalBackgroundSeconds) || other.totalBackgroundSeconds == totalBackgroundSeconds)&&(identical(other.warning, warning) || other.warning == warning)&&const DeepCollectionEquality().equals(other._checkpointAnswers, _checkpointAnswers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,progress,secondsRemaining,activeCheckpoint,backgroundExitCount,totalBackgroundSeconds,warning,const DeepCollectionEquality().hash(_checkpointAnswers));

@override
String toString() {
  return 'TaskSessionState(status: $status, progress: $progress, secondsRemaining: $secondsRemaining, activeCheckpoint: $activeCheckpoint, backgroundExitCount: $backgroundExitCount, totalBackgroundSeconds: $totalBackgroundSeconds, warning: $warning, checkpointAnswers: $checkpointAnswers)';
}


}

/// @nodoc
abstract mixin class _$TaskSessionStateCopyWith<$Res> implements $TaskSessionStateCopyWith<$Res> {
  factory _$TaskSessionStateCopyWith(_TaskSessionState value, $Res Function(_TaskSessionState) _then) = __$TaskSessionStateCopyWithImpl;
@override @useResult
$Res call({
 SessionStatus status, double progress, int? secondsRemaining, SessionCheckpoint? activeCheckpoint, int backgroundExitCount, int totalBackgroundSeconds, String? warning, Map<String, String> checkpointAnswers
});


@override $SessionCheckpointCopyWith<$Res>? get activeCheckpoint;

}
/// @nodoc
class __$TaskSessionStateCopyWithImpl<$Res>
    implements _$TaskSessionStateCopyWith<$Res> {
  __$TaskSessionStateCopyWithImpl(this._self, this._then);

  final _TaskSessionState _self;
  final $Res Function(_TaskSessionState) _then;

/// Create a copy of TaskSessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? progress = null,Object? secondsRemaining = freezed,Object? activeCheckpoint = freezed,Object? backgroundExitCount = null,Object? totalBackgroundSeconds = null,Object? warning = freezed,Object? checkpointAnswers = null,}) {
  return _then(_TaskSessionState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SessionStatus,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,secondsRemaining: freezed == secondsRemaining ? _self.secondsRemaining : secondsRemaining // ignore: cast_nullable_to_non_nullable
as int?,activeCheckpoint: freezed == activeCheckpoint ? _self.activeCheckpoint : activeCheckpoint // ignore: cast_nullable_to_non_nullable
as SessionCheckpoint?,backgroundExitCount: null == backgroundExitCount ? _self.backgroundExitCount : backgroundExitCount // ignore: cast_nullable_to_non_nullable
as int,totalBackgroundSeconds: null == totalBackgroundSeconds ? _self.totalBackgroundSeconds : totalBackgroundSeconds // ignore: cast_nullable_to_non_nullable
as int,warning: freezed == warning ? _self.warning : warning // ignore: cast_nullable_to_non_nullable
as String?,checkpointAnswers: null == checkpointAnswers ? _self._checkpointAnswers : checkpointAnswers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

/// Create a copy of TaskSessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionCheckpointCopyWith<$Res>? get activeCheckpoint {
    if (_self.activeCheckpoint == null) {
    return null;
  }

  return $SessionCheckpointCopyWith<$Res>(_self.activeCheckpoint!, (value) {
    return _then(_self.copyWith(activeCheckpoint: value));
  });
}
}


/// @nodoc
mixin _$TaskSessionResult {

 bool get success; String get taskId; Duration get elapsed; Map<String, String> get checkpointAnswers;/// Unique session ID — forwarded to the server for evidence persistence.
 String? get sessionId;/// Background exit count during the session.
 int get backgroundExits;/// Full audit trail — forwarded to the server and written to
/// `users/{uid}/sessions/{sessionId}`.
 List<EvidenceEvent> get events; String? get failReason;
/// Create a copy of TaskSessionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskSessionResultCopyWith<TaskSessionResult> get copyWith => _$TaskSessionResultCopyWithImpl<TaskSessionResult>(this as TaskSessionResult, _$identity);

  /// Serializes this TaskSessionResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskSessionResult&&(identical(other.success, success) || other.success == success)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.elapsed, elapsed) || other.elapsed == elapsed)&&const DeepCollectionEquality().equals(other.checkpointAnswers, checkpointAnswers)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.backgroundExits, backgroundExits) || other.backgroundExits == backgroundExits)&&const DeepCollectionEquality().equals(other.events, events)&&(identical(other.failReason, failReason) || other.failReason == failReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,taskId,elapsed,const DeepCollectionEquality().hash(checkpointAnswers),sessionId,backgroundExits,const DeepCollectionEquality().hash(events),failReason);

@override
String toString() {
  return 'TaskSessionResult(success: $success, taskId: $taskId, elapsed: $elapsed, checkpointAnswers: $checkpointAnswers, sessionId: $sessionId, backgroundExits: $backgroundExits, events: $events, failReason: $failReason)';
}


}

/// @nodoc
abstract mixin class $TaskSessionResultCopyWith<$Res>  {
  factory $TaskSessionResultCopyWith(TaskSessionResult value, $Res Function(TaskSessionResult) _then) = _$TaskSessionResultCopyWithImpl;
@useResult
$Res call({
 bool success, String taskId, Duration elapsed, Map<String, String> checkpointAnswers, String? sessionId, int backgroundExits, List<EvidenceEvent> events, String? failReason
});




}
/// @nodoc
class _$TaskSessionResultCopyWithImpl<$Res>
    implements $TaskSessionResultCopyWith<$Res> {
  _$TaskSessionResultCopyWithImpl(this._self, this._then);

  final TaskSessionResult _self;
  final $Res Function(TaskSessionResult) _then;

/// Create a copy of TaskSessionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? taskId = null,Object? elapsed = null,Object? checkpointAnswers = null,Object? sessionId = freezed,Object? backgroundExits = null,Object? events = null,Object? failReason = freezed,}) {
  return _then(_self.copyWith(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,elapsed: null == elapsed ? _self.elapsed : elapsed // ignore: cast_nullable_to_non_nullable
as Duration,checkpointAnswers: null == checkpointAnswers ? _self.checkpointAnswers : checkpointAnswers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,backgroundExits: null == backgroundExits ? _self.backgroundExits : backgroundExits // ignore: cast_nullable_to_non_nullable
as int,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<EvidenceEvent>,failReason: freezed == failReason ? _self.failReason : failReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskSessionResult].
extension TaskSessionResultPatterns on TaskSessionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskSessionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskSessionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskSessionResult value)  $default,){
final _that = this;
switch (_that) {
case _TaskSessionResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskSessionResult value)?  $default,){
final _that = this;
switch (_that) {
case _TaskSessionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  String taskId,  Duration elapsed,  Map<String, String> checkpointAnswers,  String? sessionId,  int backgroundExits,  List<EvidenceEvent> events,  String? failReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskSessionResult() when $default != null:
return $default(_that.success,_that.taskId,_that.elapsed,_that.checkpointAnswers,_that.sessionId,_that.backgroundExits,_that.events,_that.failReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  String taskId,  Duration elapsed,  Map<String, String> checkpointAnswers,  String? sessionId,  int backgroundExits,  List<EvidenceEvent> events,  String? failReason)  $default,) {final _that = this;
switch (_that) {
case _TaskSessionResult():
return $default(_that.success,_that.taskId,_that.elapsed,_that.checkpointAnswers,_that.sessionId,_that.backgroundExits,_that.events,_that.failReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  String taskId,  Duration elapsed,  Map<String, String> checkpointAnswers,  String? sessionId,  int backgroundExits,  List<EvidenceEvent> events,  String? failReason)?  $default,) {final _that = this;
switch (_that) {
case _TaskSessionResult() when $default != null:
return $default(_that.success,_that.taskId,_that.elapsed,_that.checkpointAnswers,_that.sessionId,_that.backgroundExits,_that.events,_that.failReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskSessionResult implements TaskSessionResult {
  const _TaskSessionResult({required this.success, required this.taskId, required this.elapsed, final  Map<String, String> checkpointAnswers = const {}, this.sessionId, this.backgroundExits = 0, final  List<EvidenceEvent> events = const [], this.failReason}): _checkpointAnswers = checkpointAnswers,_events = events;
  factory _TaskSessionResult.fromJson(Map<String, dynamic> json) => _$TaskSessionResultFromJson(json);

@override final  bool success;
@override final  String taskId;
@override final  Duration elapsed;
 final  Map<String, String> _checkpointAnswers;
@override@JsonKey() Map<String, String> get checkpointAnswers {
  if (_checkpointAnswers is EqualUnmodifiableMapView) return _checkpointAnswers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_checkpointAnswers);
}

/// Unique session ID — forwarded to the server for evidence persistence.
@override final  String? sessionId;
/// Background exit count during the session.
@override@JsonKey() final  int backgroundExits;
/// Full audit trail — forwarded to the server and written to
/// `users/{uid}/sessions/{sessionId}`.
 final  List<EvidenceEvent> _events;
/// Full audit trail — forwarded to the server and written to
/// `users/{uid}/sessions/{sessionId}`.
@override@JsonKey() List<EvidenceEvent> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}

@override final  String? failReason;

/// Create a copy of TaskSessionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskSessionResultCopyWith<_TaskSessionResult> get copyWith => __$TaskSessionResultCopyWithImpl<_TaskSessionResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskSessionResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskSessionResult&&(identical(other.success, success) || other.success == success)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.elapsed, elapsed) || other.elapsed == elapsed)&&const DeepCollectionEquality().equals(other._checkpointAnswers, _checkpointAnswers)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.backgroundExits, backgroundExits) || other.backgroundExits == backgroundExits)&&const DeepCollectionEquality().equals(other._events, _events)&&(identical(other.failReason, failReason) || other.failReason == failReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,taskId,elapsed,const DeepCollectionEquality().hash(_checkpointAnswers),sessionId,backgroundExits,const DeepCollectionEquality().hash(_events),failReason);

@override
String toString() {
  return 'TaskSessionResult(success: $success, taskId: $taskId, elapsed: $elapsed, checkpointAnswers: $checkpointAnswers, sessionId: $sessionId, backgroundExits: $backgroundExits, events: $events, failReason: $failReason)';
}


}

/// @nodoc
abstract mixin class _$TaskSessionResultCopyWith<$Res> implements $TaskSessionResultCopyWith<$Res> {
  factory _$TaskSessionResultCopyWith(_TaskSessionResult value, $Res Function(_TaskSessionResult) _then) = __$TaskSessionResultCopyWithImpl;
@override @useResult
$Res call({
 bool success, String taskId, Duration elapsed, Map<String, String> checkpointAnswers, String? sessionId, int backgroundExits, List<EvidenceEvent> events, String? failReason
});




}
/// @nodoc
class __$TaskSessionResultCopyWithImpl<$Res>
    implements _$TaskSessionResultCopyWith<$Res> {
  __$TaskSessionResultCopyWithImpl(this._self, this._then);

  final _TaskSessionResult _self;
  final $Res Function(_TaskSessionResult) _then;

/// Create a copy of TaskSessionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? taskId = null,Object? elapsed = null,Object? checkpointAnswers = null,Object? sessionId = freezed,Object? backgroundExits = null,Object? events = null,Object? failReason = freezed,}) {
  return _then(_TaskSessionResult(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,elapsed: null == elapsed ? _self.elapsed : elapsed // ignore: cast_nullable_to_non_nullable
as Duration,checkpointAnswers: null == checkpointAnswers ? _self._checkpointAnswers : checkpointAnswers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,backgroundExits: null == backgroundExits ? _self.backgroundExits : backgroundExits // ignore: cast_nullable_to_non_nullable
as int,events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<EvidenceEvent>,failReason: freezed == failReason ? _self.failReason : failReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
