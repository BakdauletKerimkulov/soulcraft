// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitProgress {

/// Reference to task catalog id (e.g. 'habit_meditation').
 String get taskId;/// Display title.
 String get title;/// Emoji icon for display.
 String? get icon; TaskCategory get category; HabitStatus get status; int get currentStreak; int get bestStreak;/// Target days for the habit (e.g. 21).
 int get target;/// Total completed days (may differ from streak if days were skipped).
 int get completedDays;/// Last date the habit was marked done ("2026-04-12").
 String? get lastDoneDate; DateTime? get createdAt;
/// Create a copy of HabitProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitProgressCopyWith<HabitProgress> get copyWith => _$HabitProgressCopyWithImpl<HabitProgress>(this as HabitProgress, _$identity);

  /// Serializes this HabitProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitProgress&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.title, title) || other.title == title)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.category, category) || other.category == category)&&(identical(other.status, status) || other.status == status)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.bestStreak, bestStreak) || other.bestStreak == bestStreak)&&(identical(other.target, target) || other.target == target)&&(identical(other.completedDays, completedDays) || other.completedDays == completedDays)&&(identical(other.lastDoneDate, lastDoneDate) || other.lastDoneDate == lastDoneDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,taskId,title,icon,category,status,currentStreak,bestStreak,target,completedDays,lastDoneDate,createdAt);

@override
String toString() {
  return 'HabitProgress(taskId: $taskId, title: $title, icon: $icon, category: $category, status: $status, currentStreak: $currentStreak, bestStreak: $bestStreak, target: $target, completedDays: $completedDays, lastDoneDate: $lastDoneDate, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $HabitProgressCopyWith<$Res>  {
  factory $HabitProgressCopyWith(HabitProgress value, $Res Function(HabitProgress) _then) = _$HabitProgressCopyWithImpl;
@useResult
$Res call({
 String taskId, String title, String? icon, TaskCategory category, HabitStatus status, int currentStreak, int bestStreak, int target, int completedDays, String? lastDoneDate, DateTime? createdAt
});




}
/// @nodoc
class _$HabitProgressCopyWithImpl<$Res>
    implements $HabitProgressCopyWith<$Res> {
  _$HabitProgressCopyWithImpl(this._self, this._then);

  final HabitProgress _self;
  final $Res Function(HabitProgress) _then;

/// Create a copy of HabitProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? taskId = null,Object? title = null,Object? icon = freezed,Object? category = null,Object? status = null,Object? currentStreak = null,Object? bestStreak = null,Object? target = null,Object? completedDays = null,Object? lastDoneDate = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as TaskCategory,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitStatus,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,bestStreak: null == bestStreak ? _self.bestStreak : bestStreak // ignore: cast_nullable_to_non_nullable
as int,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as int,completedDays: null == completedDays ? _self.completedDays : completedDays // ignore: cast_nullable_to_non_nullable
as int,lastDoneDate: freezed == lastDoneDate ? _self.lastDoneDate : lastDoneDate // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitProgress].
extension HabitProgressPatterns on HabitProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitProgress value)  $default,){
final _that = this;
switch (_that) {
case _HabitProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitProgress value)?  $default,){
final _that = this;
switch (_that) {
case _HabitProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String taskId,  String title,  String? icon,  TaskCategory category,  HabitStatus status,  int currentStreak,  int bestStreak,  int target,  int completedDays,  String? lastDoneDate,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitProgress() when $default != null:
return $default(_that.taskId,_that.title,_that.icon,_that.category,_that.status,_that.currentStreak,_that.bestStreak,_that.target,_that.completedDays,_that.lastDoneDate,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String taskId,  String title,  String? icon,  TaskCategory category,  HabitStatus status,  int currentStreak,  int bestStreak,  int target,  int completedDays,  String? lastDoneDate,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _HabitProgress():
return $default(_that.taskId,_that.title,_that.icon,_that.category,_that.status,_that.currentStreak,_that.bestStreak,_that.target,_that.completedDays,_that.lastDoneDate,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String taskId,  String title,  String? icon,  TaskCategory category,  HabitStatus status,  int currentStreak,  int bestStreak,  int target,  int completedDays,  String? lastDoneDate,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _HabitProgress() when $default != null:
return $default(_that.taskId,_that.title,_that.icon,_that.category,_that.status,_that.currentStreak,_that.bestStreak,_that.target,_that.completedDays,_that.lastDoneDate,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitProgress implements HabitProgress {
  const _HabitProgress({required this.taskId, required this.title, this.icon, required this.category, this.status = HabitStatus.active, this.currentStreak = 0, this.bestStreak = 0, required this.target, this.completedDays = 0, this.lastDoneDate, this.createdAt});
  factory _HabitProgress.fromJson(Map<String, dynamic> json) => _$HabitProgressFromJson(json);

/// Reference to task catalog id (e.g. 'habit_meditation').
@override final  String taskId;
/// Display title.
@override final  String title;
/// Emoji icon for display.
@override final  String? icon;
@override final  TaskCategory category;
@override@JsonKey() final  HabitStatus status;
@override@JsonKey() final  int currentStreak;
@override@JsonKey() final  int bestStreak;
/// Target days for the habit (e.g. 21).
@override final  int target;
/// Total completed days (may differ from streak if days were skipped).
@override@JsonKey() final  int completedDays;
/// Last date the habit was marked done ("2026-04-12").
@override final  String? lastDoneDate;
@override final  DateTime? createdAt;

/// Create a copy of HabitProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitProgressCopyWith<_HabitProgress> get copyWith => __$HabitProgressCopyWithImpl<_HabitProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitProgressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitProgress&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.title, title) || other.title == title)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.category, category) || other.category == category)&&(identical(other.status, status) || other.status == status)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.bestStreak, bestStreak) || other.bestStreak == bestStreak)&&(identical(other.target, target) || other.target == target)&&(identical(other.completedDays, completedDays) || other.completedDays == completedDays)&&(identical(other.lastDoneDate, lastDoneDate) || other.lastDoneDate == lastDoneDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,taskId,title,icon,category,status,currentStreak,bestStreak,target,completedDays,lastDoneDate,createdAt);

@override
String toString() {
  return 'HabitProgress(taskId: $taskId, title: $title, icon: $icon, category: $category, status: $status, currentStreak: $currentStreak, bestStreak: $bestStreak, target: $target, completedDays: $completedDays, lastDoneDate: $lastDoneDate, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$HabitProgressCopyWith<$Res> implements $HabitProgressCopyWith<$Res> {
  factory _$HabitProgressCopyWith(_HabitProgress value, $Res Function(_HabitProgress) _then) = __$HabitProgressCopyWithImpl;
@override @useResult
$Res call({
 String taskId, String title, String? icon, TaskCategory category, HabitStatus status, int currentStreak, int bestStreak, int target, int completedDays, String? lastDoneDate, DateTime? createdAt
});




}
/// @nodoc
class __$HabitProgressCopyWithImpl<$Res>
    implements _$HabitProgressCopyWith<$Res> {
  __$HabitProgressCopyWithImpl(this._self, this._then);

  final _HabitProgress _self;
  final $Res Function(_HabitProgress) _then;

/// Create a copy of HabitProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? title = null,Object? icon = freezed,Object? category = null,Object? status = null,Object? currentStreak = null,Object? bestStreak = null,Object? target = null,Object? completedDays = null,Object? lastDoneDate = freezed,Object? createdAt = freezed,}) {
  return _then(_HabitProgress(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as TaskCategory,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitStatus,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,bestStreak: null == bestStreak ? _self.bestStreak : bestStreak // ignore: cast_nullable_to_non_nullable
as int,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as int,completedDays: null == completedDays ? _self.completedDays : completedDays // ignore: cast_nullable_to_non_nullable
as int,lastDoneDate: freezed == lastDoneDate ? _self.lastDoneDate : lastDoneDate // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
