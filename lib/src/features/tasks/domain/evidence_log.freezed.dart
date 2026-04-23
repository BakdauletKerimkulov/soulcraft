// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evidence_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EvidenceEvent {

 EvidenceEventType get type; DateTime get timestamp;/// Additional context (e.g. checkpoint id, warning text, duration in bg).
 Map<String, dynamic> get metadata;
/// Create a copy of EvidenceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvidenceEventCopyWith<EvidenceEvent> get copyWith => _$EvidenceEventCopyWithImpl<EvidenceEvent>(this as EvidenceEvent, _$identity);

  /// Serializes this EvidenceEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvidenceEvent&&(identical(other.type, type) || other.type == type)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&const DeepCollectionEquality().equals(other.metadata, metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,timestamp,const DeepCollectionEquality().hash(metadata));

@override
String toString() {
  return 'EvidenceEvent(type: $type, timestamp: $timestamp, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class $EvidenceEventCopyWith<$Res>  {
  factory $EvidenceEventCopyWith(EvidenceEvent value, $Res Function(EvidenceEvent) _then) = _$EvidenceEventCopyWithImpl;
@useResult
$Res call({
 EvidenceEventType type, DateTime timestamp, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$EvidenceEventCopyWithImpl<$Res>
    implements $EvidenceEventCopyWith<$Res> {
  _$EvidenceEventCopyWithImpl(this._self, this._then);

  final EvidenceEvent _self;
  final $Res Function(EvidenceEvent) _then;

/// Create a copy of EvidenceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? timestamp = null,Object? metadata = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EvidenceEventType,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [EvidenceEvent].
extension EvidenceEventPatterns on EvidenceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvidenceEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvidenceEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvidenceEvent value)  $default,){
final _that = this;
switch (_that) {
case _EvidenceEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvidenceEvent value)?  $default,){
final _that = this;
switch (_that) {
case _EvidenceEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EvidenceEventType type,  DateTime timestamp,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvidenceEvent() when $default != null:
return $default(_that.type,_that.timestamp,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EvidenceEventType type,  DateTime timestamp,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _EvidenceEvent():
return $default(_that.type,_that.timestamp,_that.metadata);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EvidenceEventType type,  DateTime timestamp,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _EvidenceEvent() when $default != null:
return $default(_that.type,_that.timestamp,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvidenceEvent implements EvidenceEvent {
  const _EvidenceEvent({required this.type, required this.timestamp, final  Map<String, dynamic> metadata = const {}}): _metadata = metadata;
  factory _EvidenceEvent.fromJson(Map<String, dynamic> json) => _$EvidenceEventFromJson(json);

@override final  EvidenceEventType type;
@override final  DateTime timestamp;
/// Additional context (e.g. checkpoint id, warning text, duration in bg).
 final  Map<String, dynamic> _metadata;
/// Additional context (e.g. checkpoint id, warning text, duration in bg).
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of EvidenceEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvidenceEventCopyWith<_EvidenceEvent> get copyWith => __$EvidenceEventCopyWithImpl<_EvidenceEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvidenceEventToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvidenceEvent&&(identical(other.type, type) || other.type == type)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&const DeepCollectionEquality().equals(other._metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,timestamp,const DeepCollectionEquality().hash(_metadata));

@override
String toString() {
  return 'EvidenceEvent(type: $type, timestamp: $timestamp, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$EvidenceEventCopyWith<$Res> implements $EvidenceEventCopyWith<$Res> {
  factory _$EvidenceEventCopyWith(_EvidenceEvent value, $Res Function(_EvidenceEvent) _then) = __$EvidenceEventCopyWithImpl;
@override @useResult
$Res call({
 EvidenceEventType type, DateTime timestamp, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$EvidenceEventCopyWithImpl<$Res>
    implements _$EvidenceEventCopyWith<$Res> {
  __$EvidenceEventCopyWithImpl(this._self, this._then);

  final _EvidenceEvent _self;
  final $Res Function(_EvidenceEvent) _then;

/// Create a copy of EvidenceEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? timestamp = null,Object? metadata = null,}) {
  return _then(_EvidenceEvent(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EvidenceEventType,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$EvidenceLog {

/// Unique session ID.
 String get sessionId;/// Task ID this session is for.
 String get taskId;/// User ID.
 String get userId;/// When the session was created.
 DateTime get createdAt;/// All events in chronological order.
 List<EvidenceEvent> get events;/// Final result: true = success, false = fail, null = in progress.
 bool? get success;/// Confidence score 0.0–1.0 (how confident the system is in the result).
 double get confidenceScore;/// Total active time in seconds (excluding background).
 int get activeSeconds;/// Total background time in seconds.
 int get backgroundSeconds;/// Number of background exits.
 int get backgroundExits;/// Trust score at time of session.
 double get userTrustScore;
/// Create a copy of EvidenceLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvidenceLogCopyWith<EvidenceLog> get copyWith => _$EvidenceLogCopyWithImpl<EvidenceLog>(this as EvidenceLog, _$identity);

  /// Serializes this EvidenceLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvidenceLog&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.events, events)&&(identical(other.success, success) || other.success == success)&&(identical(other.confidenceScore, confidenceScore) || other.confidenceScore == confidenceScore)&&(identical(other.activeSeconds, activeSeconds) || other.activeSeconds == activeSeconds)&&(identical(other.backgroundSeconds, backgroundSeconds) || other.backgroundSeconds == backgroundSeconds)&&(identical(other.backgroundExits, backgroundExits) || other.backgroundExits == backgroundExits)&&(identical(other.userTrustScore, userTrustScore) || other.userTrustScore == userTrustScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sessionId,taskId,userId,createdAt,const DeepCollectionEquality().hash(events),success,confidenceScore,activeSeconds,backgroundSeconds,backgroundExits,userTrustScore);

@override
String toString() {
  return 'EvidenceLog(sessionId: $sessionId, taskId: $taskId, userId: $userId, createdAt: $createdAt, events: $events, success: $success, confidenceScore: $confidenceScore, activeSeconds: $activeSeconds, backgroundSeconds: $backgroundSeconds, backgroundExits: $backgroundExits, userTrustScore: $userTrustScore)';
}


}

/// @nodoc
abstract mixin class $EvidenceLogCopyWith<$Res>  {
  factory $EvidenceLogCopyWith(EvidenceLog value, $Res Function(EvidenceLog) _then) = _$EvidenceLogCopyWithImpl;
@useResult
$Res call({
 String sessionId, String taskId, String userId, DateTime createdAt, List<EvidenceEvent> events, bool? success, double confidenceScore, int activeSeconds, int backgroundSeconds, int backgroundExits, double userTrustScore
});




}
/// @nodoc
class _$EvidenceLogCopyWithImpl<$Res>
    implements $EvidenceLogCopyWith<$Res> {
  _$EvidenceLogCopyWithImpl(this._self, this._then);

  final EvidenceLog _self;
  final $Res Function(EvidenceLog) _then;

/// Create a copy of EvidenceLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? taskId = null,Object? userId = null,Object? createdAt = null,Object? events = null,Object? success = freezed,Object? confidenceScore = null,Object? activeSeconds = null,Object? backgroundSeconds = null,Object? backgroundExits = null,Object? userTrustScore = null,}) {
  return _then(_self.copyWith(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<EvidenceEvent>,success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,confidenceScore: null == confidenceScore ? _self.confidenceScore : confidenceScore // ignore: cast_nullable_to_non_nullable
as double,activeSeconds: null == activeSeconds ? _self.activeSeconds : activeSeconds // ignore: cast_nullable_to_non_nullable
as int,backgroundSeconds: null == backgroundSeconds ? _self.backgroundSeconds : backgroundSeconds // ignore: cast_nullable_to_non_nullable
as int,backgroundExits: null == backgroundExits ? _self.backgroundExits : backgroundExits // ignore: cast_nullable_to_non_nullable
as int,userTrustScore: null == userTrustScore ? _self.userTrustScore : userTrustScore // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [EvidenceLog].
extension EvidenceLogPatterns on EvidenceLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvidenceLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvidenceLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvidenceLog value)  $default,){
final _that = this;
switch (_that) {
case _EvidenceLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvidenceLog value)?  $default,){
final _that = this;
switch (_that) {
case _EvidenceLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  String taskId,  String userId,  DateTime createdAt,  List<EvidenceEvent> events,  bool? success,  double confidenceScore,  int activeSeconds,  int backgroundSeconds,  int backgroundExits,  double userTrustScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvidenceLog() when $default != null:
return $default(_that.sessionId,_that.taskId,_that.userId,_that.createdAt,_that.events,_that.success,_that.confidenceScore,_that.activeSeconds,_that.backgroundSeconds,_that.backgroundExits,_that.userTrustScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  String taskId,  String userId,  DateTime createdAt,  List<EvidenceEvent> events,  bool? success,  double confidenceScore,  int activeSeconds,  int backgroundSeconds,  int backgroundExits,  double userTrustScore)  $default,) {final _that = this;
switch (_that) {
case _EvidenceLog():
return $default(_that.sessionId,_that.taskId,_that.userId,_that.createdAt,_that.events,_that.success,_that.confidenceScore,_that.activeSeconds,_that.backgroundSeconds,_that.backgroundExits,_that.userTrustScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  String taskId,  String userId,  DateTime createdAt,  List<EvidenceEvent> events,  bool? success,  double confidenceScore,  int activeSeconds,  int backgroundSeconds,  int backgroundExits,  double userTrustScore)?  $default,) {final _that = this;
switch (_that) {
case _EvidenceLog() when $default != null:
return $default(_that.sessionId,_that.taskId,_that.userId,_that.createdAt,_that.events,_that.success,_that.confidenceScore,_that.activeSeconds,_that.backgroundSeconds,_that.backgroundExits,_that.userTrustScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvidenceLog extends EvidenceLog {
  const _EvidenceLog({required this.sessionId, required this.taskId, required this.userId, required this.createdAt, final  List<EvidenceEvent> events = const [], this.success, this.confidenceScore = 1.0, this.activeSeconds = 0, this.backgroundSeconds = 0, this.backgroundExits = 0, this.userTrustScore = 0.5}): _events = events,super._();
  factory _EvidenceLog.fromJson(Map<String, dynamic> json) => _$EvidenceLogFromJson(json);

/// Unique session ID.
@override final  String sessionId;
/// Task ID this session is for.
@override final  String taskId;
/// User ID.
@override final  String userId;
/// When the session was created.
@override final  DateTime createdAt;
/// All events in chronological order.
 final  List<EvidenceEvent> _events;
/// All events in chronological order.
@override@JsonKey() List<EvidenceEvent> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}

/// Final result: true = success, false = fail, null = in progress.
@override final  bool? success;
/// Confidence score 0.0–1.0 (how confident the system is in the result).
@override@JsonKey() final  double confidenceScore;
/// Total active time in seconds (excluding background).
@override@JsonKey() final  int activeSeconds;
/// Total background time in seconds.
@override@JsonKey() final  int backgroundSeconds;
/// Number of background exits.
@override@JsonKey() final  int backgroundExits;
/// Trust score at time of session.
@override@JsonKey() final  double userTrustScore;

/// Create a copy of EvidenceLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvidenceLogCopyWith<_EvidenceLog> get copyWith => __$EvidenceLogCopyWithImpl<_EvidenceLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvidenceLogToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvidenceLog&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._events, _events)&&(identical(other.success, success) || other.success == success)&&(identical(other.confidenceScore, confidenceScore) || other.confidenceScore == confidenceScore)&&(identical(other.activeSeconds, activeSeconds) || other.activeSeconds == activeSeconds)&&(identical(other.backgroundSeconds, backgroundSeconds) || other.backgroundSeconds == backgroundSeconds)&&(identical(other.backgroundExits, backgroundExits) || other.backgroundExits == backgroundExits)&&(identical(other.userTrustScore, userTrustScore) || other.userTrustScore == userTrustScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sessionId,taskId,userId,createdAt,const DeepCollectionEquality().hash(_events),success,confidenceScore,activeSeconds,backgroundSeconds,backgroundExits,userTrustScore);

@override
String toString() {
  return 'EvidenceLog(sessionId: $sessionId, taskId: $taskId, userId: $userId, createdAt: $createdAt, events: $events, success: $success, confidenceScore: $confidenceScore, activeSeconds: $activeSeconds, backgroundSeconds: $backgroundSeconds, backgroundExits: $backgroundExits, userTrustScore: $userTrustScore)';
}


}

/// @nodoc
abstract mixin class _$EvidenceLogCopyWith<$Res> implements $EvidenceLogCopyWith<$Res> {
  factory _$EvidenceLogCopyWith(_EvidenceLog value, $Res Function(_EvidenceLog) _then) = __$EvidenceLogCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, String taskId, String userId, DateTime createdAt, List<EvidenceEvent> events, bool? success, double confidenceScore, int activeSeconds, int backgroundSeconds, int backgroundExits, double userTrustScore
});




}
/// @nodoc
class __$EvidenceLogCopyWithImpl<$Res>
    implements _$EvidenceLogCopyWith<$Res> {
  __$EvidenceLogCopyWithImpl(this._self, this._then);

  final _EvidenceLog _self;
  final $Res Function(_EvidenceLog) _then;

/// Create a copy of EvidenceLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? taskId = null,Object? userId = null,Object? createdAt = null,Object? events = null,Object? success = freezed,Object? confidenceScore = null,Object? activeSeconds = null,Object? backgroundSeconds = null,Object? backgroundExits = null,Object? userTrustScore = null,}) {
  return _then(_EvidenceLog(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<EvidenceEvent>,success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,confidenceScore: null == confidenceScore ? _self.confidenceScore : confidenceScore // ignore: cast_nullable_to_non_nullable
as double,activeSeconds: null == activeSeconds ? _self.activeSeconds : activeSeconds // ignore: cast_nullable_to_non_nullable
as int,backgroundSeconds: null == backgroundSeconds ? _self.backgroundSeconds : backgroundSeconds // ignore: cast_nullable_to_non_nullable
as int,backgroundExits: null == backgroundExits ? _self.backgroundExits : backgroundExits // ignore: cast_nullable_to_non_nullable
as int,userTrustScore: null == userTrustScore ? _self.userTrustScore : userTrustScore // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
