// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LevelProgress {

 String get levelId; int get stepsCompleted; int get totalSteps; bool get completed; int get stars;
/// Create a copy of LevelProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LevelProgressCopyWith<LevelProgress> get copyWith => _$LevelProgressCopyWithImpl<LevelProgress>(this as LevelProgress, _$identity);

  /// Serializes this LevelProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LevelProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LevelProgress&&(identical(other.levelId, _this.levelId) || other.levelId == _this.levelId)&&(identical(other.stepsCompleted, _this.stepsCompleted) || other.stepsCompleted == _this.stepsCompleted)&&(identical(other.totalSteps, _this.totalSteps) || other.totalSteps == _this.totalSteps)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.stars, _this.stars) || other.stars == _this.stars));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LevelProgress;
  return Object.hash(runtimeType,_this.levelId,_this.stepsCompleted,_this.totalSteps,_this.completed,_this.stars);
}

@override
String toString() {
  final _this = this as LevelProgress;
  return 'LevelProgress(levelId: ${_this.levelId}, stepsCompleted: ${_this.stepsCompleted}, totalSteps: ${_this.totalSteps}, completed: ${_this.completed}, stars: ${_this.stars})';
}


}

/// @nodoc
abstract mixin class $LevelProgressCopyWith<$Res>  {
  factory $LevelProgressCopyWith(LevelProgress value, $Res Function(LevelProgress) _then) = _$LevelProgressCopyWithImpl;
@useResult
$Res call({
 String levelId, int stepsCompleted, int totalSteps, bool completed, int stars
});




}
/// @nodoc
class _$LevelProgressCopyWithImpl<$Res>
    implements $LevelProgressCopyWith<$Res> {
  _$LevelProgressCopyWithImpl(this._self, this._then);

  final LevelProgress _self;
  final $Res Function(LevelProgress) _then;

/// Create a copy of LevelProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? levelId = null,Object? stepsCompleted = null,Object? totalSteps = null,Object? completed = null,Object? stars = null,}) {
  return _then(LevelProgress(
levelId: null == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String,stepsCompleted: null == stepsCompleted ? _self.stepsCompleted : stepsCompleted // ignore: cast_nullable_to_non_nullable
as int,totalSteps: null == totalSteps ? _self.totalSteps : totalSteps // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LevelProgress].
extension LevelProgressPatterns on LevelProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LevelProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LevelProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LevelProgress value)  $default,){
final _that = this;
switch (_that) {
case _LevelProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LevelProgress value)?  $default,){
final _that = this;
switch (_that) {
case _LevelProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String levelId,  int stepsCompleted,  int totalSteps,  bool completed,  int stars)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LevelProgress() when $default != null:
return $default(_that.levelId,_that.stepsCompleted,_that.totalSteps,_that.completed,_that.stars);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String levelId,  int stepsCompleted,  int totalSteps,  bool completed,  int stars)  $default,) {final _that = this;
switch (_that) {
case _LevelProgress():
return $default(_that.levelId,_that.stepsCompleted,_that.totalSteps,_that.completed,_that.stars);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String levelId,  int stepsCompleted,  int totalSteps,  bool completed,  int stars)?  $default,) {final _that = this;
switch (_that) {
case _LevelProgress() when $default != null:
return $default(_that.levelId,_that.stepsCompleted,_that.totalSteps,_that.completed,_that.stars);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LevelProgress extends LevelProgress {
  const _LevelProgress({required this.levelId, this.stepsCompleted = 0, required this.totalSteps, this.completed = false, this.stars = 0}): super._();
  factory _LevelProgress.fromJson(Map<String, dynamic> json) => _$LevelProgressFromJson(json);

@override final  String levelId;
@override@JsonKey() final  int stepsCompleted;
@override final  int totalSteps;
@override@JsonKey() final  bool completed;
@override@JsonKey() final  int stars;

/// Create a copy of LevelProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LevelProgressCopyWith<_LevelProgress> get copyWith => __$LevelProgressCopyWithImpl<_LevelProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LevelProgressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LevelProgress&&(identical(other.levelId, levelId) || other.levelId == levelId)&&(identical(other.stepsCompleted, stepsCompleted) || other.stepsCompleted == stepsCompleted)&&(identical(other.totalSteps, totalSteps) || other.totalSteps == totalSteps)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.stars, stars) || other.stars == stars));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,levelId,stepsCompleted,totalSteps,completed,stars);
}

@override
String toString() {
    return 'LevelProgress(levelId: $levelId, stepsCompleted: $stepsCompleted, totalSteps: $totalSteps, completed: $completed, stars: $stars)';
}


}

/// @nodoc
abstract mixin class _$LevelProgressCopyWith<$Res> implements $LevelProgressCopyWith<$Res> {
  factory _$LevelProgressCopyWith(_LevelProgress value, $Res Function(_LevelProgress) _then) = __$LevelProgressCopyWithImpl;
@override @useResult
$Res call({
 String levelId, int stepsCompleted, int totalSteps, bool completed, int stars
});




}
/// @nodoc
class __$LevelProgressCopyWithImpl<$Res>
    implements _$LevelProgressCopyWith<$Res> {
  __$LevelProgressCopyWithImpl(this._self, this._then);

  final _LevelProgress _self;
  final $Res Function(_LevelProgress) _then;

/// Create a copy of LevelProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? levelId = null,Object? stepsCompleted = null,Object? totalSteps = null,Object? completed = null,Object? stars = null,}) {
  return _then(_LevelProgress(
levelId: null == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String,stepsCompleted: null == stepsCompleted ? _self.stepsCompleted : stepsCompleted // ignore: cast_nullable_to_non_nullable
as int,totalSteps: null == totalSteps ? _self.totalSteps : totalSteps // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ProgressSnapshot {

 Map<String, LevelProgress> get levels; int get streakDays;/// Debug: every level is playable regardless of order.
 bool get allUnlocked;
/// Create a copy of ProgressSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressSnapshotCopyWith<ProgressSnapshot> get copyWith => _$ProgressSnapshotCopyWithImpl<ProgressSnapshot>(this as ProgressSnapshot, _$identity);

  /// Serializes this ProgressSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProgressSnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressSnapshot&&const DeepCollectionEquality().equals(other.levels, _this.levels)&&(identical(other.streakDays, _this.streakDays) || other.streakDays == _this.streakDays)&&(identical(other.allUnlocked, _this.allUnlocked) || other.allUnlocked == _this.allUnlocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProgressSnapshot;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.levels),_this.streakDays,_this.allUnlocked);
}

@override
String toString() {
  final _this = this as ProgressSnapshot;
  return 'ProgressSnapshot(levels: ${_this.levels}, streakDays: ${_this.streakDays}, allUnlocked: ${_this.allUnlocked})';
}


}

/// @nodoc
abstract mixin class $ProgressSnapshotCopyWith<$Res>  {
  factory $ProgressSnapshotCopyWith(ProgressSnapshot value, $Res Function(ProgressSnapshot) _then) = _$ProgressSnapshotCopyWithImpl;
@useResult
$Res call({
 Map<String, LevelProgress> levels, int streakDays, bool allUnlocked
});




}
/// @nodoc
class _$ProgressSnapshotCopyWithImpl<$Res>
    implements $ProgressSnapshotCopyWith<$Res> {
  _$ProgressSnapshotCopyWithImpl(this._self, this._then);

  final ProgressSnapshot _self;
  final $Res Function(ProgressSnapshot) _then;

/// Create a copy of ProgressSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? levels = null,Object? streakDays = null,Object? allUnlocked = null,}) {
  return _then(ProgressSnapshot(
levels: null == levels ? _self.levels : levels // ignore: cast_nullable_to_non_nullable
as Map<String, LevelProgress>,streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,allUnlocked: null == allUnlocked ? _self.allUnlocked : allUnlocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgressSnapshot].
extension ProgressSnapshotPatterns on ProgressSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _ProgressSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, LevelProgress> levels,  int streakDays,  bool allUnlocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressSnapshot() when $default != null:
return $default(_that.levels,_that.streakDays,_that.allUnlocked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, LevelProgress> levels,  int streakDays,  bool allUnlocked)  $default,) {final _that = this;
switch (_that) {
case _ProgressSnapshot():
return $default(_that.levels,_that.streakDays,_that.allUnlocked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, LevelProgress> levels,  int streakDays,  bool allUnlocked)?  $default,) {final _that = this;
switch (_that) {
case _ProgressSnapshot() when $default != null:
return $default(_that.levels,_that.streakDays,_that.allUnlocked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProgressSnapshot extends ProgressSnapshot {
  const _ProgressSnapshot({ Map<String, LevelProgress> levels = const <String, LevelProgress>{}, this.streakDays = 0, this.allUnlocked = false}): _levels = levels,super._();
  factory _ProgressSnapshot.fromJson(Map<String, dynamic> json) => _$ProgressSnapshotFromJson(json);

 final  Map<String, LevelProgress> _levels;
@override@JsonKey() Map<String, LevelProgress> get levels {
  if (_levels is EqualUnmodifiableMapView) return _levels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_levels);
}

@override@JsonKey() final  int streakDays;
/// Debug: every level is playable regardless of order.
@override@JsonKey() final  bool allUnlocked;

/// Create a copy of ProgressSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressSnapshotCopyWith<_ProgressSnapshot> get copyWith => __$ProgressSnapshotCopyWithImpl<_ProgressSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressSnapshot&&const DeepCollectionEquality().equals(other.levels, _levels)&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&(identical(other.allUnlocked, allUnlocked) || other.allUnlocked == allUnlocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_levels),streakDays,allUnlocked);
}

@override
String toString() {
    return 'ProgressSnapshot(levels: $levels, streakDays: $streakDays, allUnlocked: $allUnlocked)';
}


}

/// @nodoc
abstract mixin class _$ProgressSnapshotCopyWith<$Res> implements $ProgressSnapshotCopyWith<$Res> {
  factory _$ProgressSnapshotCopyWith(_ProgressSnapshot value, $Res Function(_ProgressSnapshot) _then) = __$ProgressSnapshotCopyWithImpl;
@override @useResult
$Res call({
 Map<String, LevelProgress> levels, int streakDays, bool allUnlocked
});




}
/// @nodoc
class __$ProgressSnapshotCopyWithImpl<$Res>
    implements _$ProgressSnapshotCopyWith<$Res> {
  __$ProgressSnapshotCopyWithImpl(this._self, this._then);

  final _ProgressSnapshot _self;
  final $Res Function(_ProgressSnapshot) _then;

/// Create a copy of ProgressSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? levels = null,Object? streakDays = null,Object? allUnlocked = null,}) {
  return _then(_ProgressSnapshot(
levels: null == levels ? _self._levels : levels // ignore: cast_nullable_to_non_nullable
as Map<String, LevelProgress>,streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,allUnlocked: null == allUnlocked ? _self.allUnlocked : allUnlocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
