// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReportFeedback {

 int get rating; String? get comment; DateTime get submittedAt;
/// Create a copy of ReportFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportFeedbackCopyWith<ReportFeedback> get copyWith => _$ReportFeedbackCopyWithImpl<ReportFeedback>(this as ReportFeedback, _$identity);

  /// Serializes this ReportFeedback to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReportFeedback;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportFeedback&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReportFeedback;
  return Object.hash(runtimeType,_this.rating,_this.comment,_this.submittedAt);
}

@override
String toString() {
  final _this = this as ReportFeedback;
  return 'ReportFeedback(rating: ${_this.rating}, comment: ${_this.comment}, submittedAt: ${_this.submittedAt})';
}


}

/// @nodoc
abstract mixin class $ReportFeedbackCopyWith<$Res>  {
  factory $ReportFeedbackCopyWith(ReportFeedback value, $Res Function(ReportFeedback) _then) = _$ReportFeedbackCopyWithImpl;
@useResult
$Res call({
 int rating, String? comment, DateTime submittedAt
});




}
/// @nodoc
class _$ReportFeedbackCopyWithImpl<$Res>
    implements $ReportFeedbackCopyWith<$Res> {
  _$ReportFeedbackCopyWithImpl(this._self, this._then);

  final ReportFeedback _self;
  final $Res Function(ReportFeedback) _then;

/// Create a copy of ReportFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rating = null,Object? comment = freezed,Object? submittedAt = null,}) {
  return _then(ReportFeedback(
rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportFeedback].
extension ReportFeedbackPatterns on ReportFeedback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportFeedback value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportFeedback() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportFeedback value)  $default,){
final _that = this;
switch (_that) {
case _ReportFeedback():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportFeedback value)?  $default,){
final _that = this;
switch (_that) {
case _ReportFeedback() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rating,  String? comment,  DateTime submittedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportFeedback() when $default != null:
return $default(_that.rating,_that.comment,_that.submittedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rating,  String? comment,  DateTime submittedAt)  $default,) {final _that = this;
switch (_that) {
case _ReportFeedback():
return $default(_that.rating,_that.comment,_that.submittedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rating,  String? comment,  DateTime submittedAt)?  $default,) {final _that = this;
switch (_that) {
case _ReportFeedback() when $default != null:
return $default(_that.rating,_that.comment,_that.submittedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportFeedback implements ReportFeedback {
  const _ReportFeedback({required this.rating, this.comment, required this.submittedAt});
  factory _ReportFeedback.fromJson(Map<String, dynamic> json) => _$ReportFeedbackFromJson(json);

@override final  int rating;
@override final  String? comment;
@override final  DateTime submittedAt;

/// Create a copy of ReportFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportFeedbackCopyWith<_ReportFeedback> get copyWith => __$ReportFeedbackCopyWithImpl<_ReportFeedback>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportFeedbackToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportFeedback&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,rating,comment,submittedAt);
}

@override
String toString() {
    return 'ReportFeedback(rating: $rating, comment: $comment, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class _$ReportFeedbackCopyWith<$Res> implements $ReportFeedbackCopyWith<$Res> {
  factory _$ReportFeedbackCopyWith(_ReportFeedback value, $Res Function(_ReportFeedback) _then) = __$ReportFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int rating, String? comment, DateTime submittedAt
});




}
/// @nodoc
class __$ReportFeedbackCopyWithImpl<$Res>
    implements _$ReportFeedbackCopyWith<$Res> {
  __$ReportFeedbackCopyWithImpl(this._self, this._then);

  final _ReportFeedback _self;
  final $Res Function(_ReportFeedback) _then;

/// Create a copy of ReportFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rating = null,Object? comment = freezed,Object? submittedAt = null,}) {
  return _then(_ReportFeedback(
rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$SessionReport {

 String get id; String get sessionId; ReportKind get kind; String get title; String? get levelId; DateTime get startedAt; DateTime get endedAt; List<String> get levelsCompleted; int get stepsCompleted; int get totalSteps; int get turns; int get correctFirstTry; int get correctTotal; List<String> get wordsPractised; List<String> get weakItemIds; int? get stars; bool? get passed; bool get forcedPass; bool get endedEarly; bool get seen; ReportFeedback? get feedback;
/// Create a copy of SessionReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionReportCopyWith<SessionReport> get copyWith => _$SessionReportCopyWithImpl<SessionReport>(this as SessionReport, _$identity);

  /// Serializes this SessionReport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionReport&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.levelId, _this.levelId) || other.levelId == _this.levelId)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&const DeepCollectionEquality().equals(other.levelsCompleted, _this.levelsCompleted)&&(identical(other.stepsCompleted, _this.stepsCompleted) || other.stepsCompleted == _this.stepsCompleted)&&(identical(other.totalSteps, _this.totalSteps) || other.totalSteps == _this.totalSteps)&&(identical(other.turns, _this.turns) || other.turns == _this.turns)&&(identical(other.correctFirstTry, _this.correctFirstTry) || other.correctFirstTry == _this.correctFirstTry)&&(identical(other.correctTotal, _this.correctTotal) || other.correctTotal == _this.correctTotal)&&const DeepCollectionEquality().equals(other.wordsPractised, _this.wordsPractised)&&const DeepCollectionEquality().equals(other.weakItemIds, _this.weakItemIds)&&(identical(other.stars, _this.stars) || other.stars == _this.stars)&&(identical(other.passed, _this.passed) || other.passed == _this.passed)&&(identical(other.forcedPass, _this.forcedPass) || other.forcedPass == _this.forcedPass)&&(identical(other.endedEarly, _this.endedEarly) || other.endedEarly == _this.endedEarly)&&(identical(other.seen, _this.seen) || other.seen == _this.seen)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionReport;
  return Object.hashAll([runtimeType,_this.id,_this.sessionId,_this.kind,_this.title,_this.levelId,_this.startedAt,_this.endedAt,const DeepCollectionEquality().hash(_this.levelsCompleted),_this.stepsCompleted,_this.totalSteps,_this.turns,_this.correctFirstTry,_this.correctTotal,const DeepCollectionEquality().hash(_this.wordsPractised),const DeepCollectionEquality().hash(_this.weakItemIds),_this.stars,_this.passed,_this.forcedPass,_this.endedEarly,_this.seen,_this.feedback]);
}

@override
String toString() {
  final _this = this as SessionReport;
  return 'SessionReport(id: ${_this.id}, sessionId: ${_this.sessionId}, kind: ${_this.kind}, title: ${_this.title}, levelId: ${_this.levelId}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, levelsCompleted: ${_this.levelsCompleted}, stepsCompleted: ${_this.stepsCompleted}, totalSteps: ${_this.totalSteps}, turns: ${_this.turns}, correctFirstTry: ${_this.correctFirstTry}, correctTotal: ${_this.correctTotal}, wordsPractised: ${_this.wordsPractised}, weakItemIds: ${_this.weakItemIds}, stars: ${_this.stars}, passed: ${_this.passed}, forcedPass: ${_this.forcedPass}, endedEarly: ${_this.endedEarly}, seen: ${_this.seen}, feedback: ${_this.feedback})';
}


}

/// @nodoc
abstract mixin class $SessionReportCopyWith<$Res>  {
  factory $SessionReportCopyWith(SessionReport value, $Res Function(SessionReport) _then) = _$SessionReportCopyWithImpl;
@useResult
$Res call({
 String id, String sessionId, ReportKind kind, String title, String? levelId, DateTime startedAt, DateTime endedAt, List<String> levelsCompleted, int stepsCompleted, int totalSteps, int turns, int correctFirstTry, int correctTotal, List<String> wordsPractised, List<String> weakItemIds, int? stars, bool? passed, bool forcedPass, bool endedEarly, bool seen, ReportFeedback? feedback
});


$ReportFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class _$SessionReportCopyWithImpl<$Res>
    implements $SessionReportCopyWith<$Res> {
  _$SessionReportCopyWithImpl(this._self, this._then);

  final SessionReport _self;
  final $Res Function(SessionReport) _then;

/// Create a copy of SessionReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sessionId = null,Object? kind = null,Object? title = null,Object? levelId = freezed,Object? startedAt = null,Object? endedAt = null,Object? levelsCompleted = null,Object? stepsCompleted = null,Object? totalSteps = null,Object? turns = null,Object? correctFirstTry = null,Object? correctTotal = null,Object? wordsPractised = null,Object? weakItemIds = null,Object? stars = freezed,Object? passed = freezed,Object? forcedPass = null,Object? endedEarly = null,Object? seen = null,Object? feedback = freezed,}) {
  return _then(SessionReport(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ReportKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,levelId: freezed == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String?,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: null == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime,levelsCompleted: null == levelsCompleted ? _self.levelsCompleted : levelsCompleted // ignore: cast_nullable_to_non_nullable
as List<String>,stepsCompleted: null == stepsCompleted ? _self.stepsCompleted : stepsCompleted // ignore: cast_nullable_to_non_nullable
as int,totalSteps: null == totalSteps ? _self.totalSteps : totalSteps // ignore: cast_nullable_to_non_nullable
as int,turns: null == turns ? _self.turns : turns // ignore: cast_nullable_to_non_nullable
as int,correctFirstTry: null == correctFirstTry ? _self.correctFirstTry : correctFirstTry // ignore: cast_nullable_to_non_nullable
as int,correctTotal: null == correctTotal ? _self.correctTotal : correctTotal // ignore: cast_nullable_to_non_nullable
as int,wordsPractised: null == wordsPractised ? _self.wordsPractised : wordsPractised // ignore: cast_nullable_to_non_nullable
as List<String>,weakItemIds: null == weakItemIds ? _self.weakItemIds : weakItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,stars: freezed == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int?,passed: freezed == passed ? _self.passed : passed // ignore: cast_nullable_to_non_nullable
as bool?,forcedPass: null == forcedPass ? _self.forcedPass : forcedPass // ignore: cast_nullable_to_non_nullable
as bool,endedEarly: null == endedEarly ? _self.endedEarly : endedEarly // ignore: cast_nullable_to_non_nullable
as bool,seen: null == seen ? _self.seen : seen // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as ReportFeedback?,
  ));
}
/// Create a copy of SessionReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReportFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $ReportFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionReport].
extension SessionReportPatterns on SessionReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionReport value)  $default,){
final _that = this;
switch (_that) {
case _SessionReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionReport value)?  $default,){
final _that = this;
switch (_that) {
case _SessionReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String sessionId,  ReportKind kind,  String title,  String? levelId,  DateTime startedAt,  DateTime endedAt,  List<String> levelsCompleted,  int stepsCompleted,  int totalSteps,  int turns,  int correctFirstTry,  int correctTotal,  List<String> wordsPractised,  List<String> weakItemIds,  int? stars,  bool? passed,  bool forcedPass,  bool endedEarly,  bool seen,  ReportFeedback? feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionReport() when $default != null:
return $default(_that.id,_that.sessionId,_that.kind,_that.title,_that.levelId,_that.startedAt,_that.endedAt,_that.levelsCompleted,_that.stepsCompleted,_that.totalSteps,_that.turns,_that.correctFirstTry,_that.correctTotal,_that.wordsPractised,_that.weakItemIds,_that.stars,_that.passed,_that.forcedPass,_that.endedEarly,_that.seen,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String sessionId,  ReportKind kind,  String title,  String? levelId,  DateTime startedAt,  DateTime endedAt,  List<String> levelsCompleted,  int stepsCompleted,  int totalSteps,  int turns,  int correctFirstTry,  int correctTotal,  List<String> wordsPractised,  List<String> weakItemIds,  int? stars,  bool? passed,  bool forcedPass,  bool endedEarly,  bool seen,  ReportFeedback? feedback)  $default,) {final _that = this;
switch (_that) {
case _SessionReport():
return $default(_that.id,_that.sessionId,_that.kind,_that.title,_that.levelId,_that.startedAt,_that.endedAt,_that.levelsCompleted,_that.stepsCompleted,_that.totalSteps,_that.turns,_that.correctFirstTry,_that.correctTotal,_that.wordsPractised,_that.weakItemIds,_that.stars,_that.passed,_that.forcedPass,_that.endedEarly,_that.seen,_that.feedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String sessionId,  ReportKind kind,  String title,  String? levelId,  DateTime startedAt,  DateTime endedAt,  List<String> levelsCompleted,  int stepsCompleted,  int totalSteps,  int turns,  int correctFirstTry,  int correctTotal,  List<String> wordsPractised,  List<String> weakItemIds,  int? stars,  bool? passed,  bool forcedPass,  bool endedEarly,  bool seen,  ReportFeedback? feedback)?  $default,) {final _that = this;
switch (_that) {
case _SessionReport() when $default != null:
return $default(_that.id,_that.sessionId,_that.kind,_that.title,_that.levelId,_that.startedAt,_that.endedAt,_that.levelsCompleted,_that.stepsCompleted,_that.totalSteps,_that.turns,_that.correctFirstTry,_that.correctTotal,_that.wordsPractised,_that.weakItemIds,_that.stars,_that.passed,_that.forcedPass,_that.endedEarly,_that.seen,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionReport extends SessionReport {
  const _SessionReport({required this.id, required this.sessionId, required this.kind, required this.title, this.levelId, required this.startedAt, required this.endedAt,  List<String> levelsCompleted = const <String>[], this.stepsCompleted = 0, this.totalSteps = 0, this.turns = 0, this.correctFirstTry = 0, this.correctTotal = 0,  List<String> wordsPractised = const <String>[],  List<String> weakItemIds = const <String>[], this.stars, this.passed, this.forcedPass = false, this.endedEarly = false, this.seen = false, this.feedback}): _levelsCompleted = levelsCompleted,_wordsPractised = wordsPractised,_weakItemIds = weakItemIds,super._();
  factory _SessionReport.fromJson(Map<String, dynamic> json) => _$SessionReportFromJson(json);

@override final  String id;
@override final  String sessionId;
@override final  ReportKind kind;
@override final  String title;
@override final  String? levelId;
@override final  DateTime startedAt;
@override final  DateTime endedAt;
 final  List<String> _levelsCompleted;
@override@JsonKey() List<String> get levelsCompleted {
  if (_levelsCompleted is EqualUnmodifiableListView) return _levelsCompleted;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_levelsCompleted);
}

@override@JsonKey() final  int stepsCompleted;
@override@JsonKey() final  int totalSteps;
@override@JsonKey() final  int turns;
@override@JsonKey() final  int correctFirstTry;
@override@JsonKey() final  int correctTotal;
 final  List<String> _wordsPractised;
@override@JsonKey() List<String> get wordsPractised {
  if (_wordsPractised is EqualUnmodifiableListView) return _wordsPractised;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_wordsPractised);
}

 final  List<String> _weakItemIds;
@override@JsonKey() List<String> get weakItemIds {
  if (_weakItemIds is EqualUnmodifiableListView) return _weakItemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weakItemIds);
}

@override final  int? stars;
@override final  bool? passed;
@override@JsonKey() final  bool forcedPass;
@override@JsonKey() final  bool endedEarly;
@override@JsonKey() final  bool seen;
@override final  ReportFeedback? feedback;

/// Create a copy of SessionReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionReportCopyWith<_SessionReport> get copyWith => __$SessionReportCopyWithImpl<_SessionReport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionReportToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionReport&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&(identical(other.levelId, levelId) || other.levelId == levelId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&const DeepCollectionEquality().equals(other.levelsCompleted, _levelsCompleted)&&(identical(other.stepsCompleted, stepsCompleted) || other.stepsCompleted == stepsCompleted)&&(identical(other.totalSteps, totalSteps) || other.totalSteps == totalSteps)&&(identical(other.turns, turns) || other.turns == turns)&&(identical(other.correctFirstTry, correctFirstTry) || other.correctFirstTry == correctFirstTry)&&(identical(other.correctTotal, correctTotal) || other.correctTotal == correctTotal)&&const DeepCollectionEquality().equals(other.wordsPractised, _wordsPractised)&&const DeepCollectionEquality().equals(other.weakItemIds, _weakItemIds)&&(identical(other.stars, stars) || other.stars == stars)&&(identical(other.passed, passed) || other.passed == passed)&&(identical(other.forcedPass, forcedPass) || other.forcedPass == forcedPass)&&(identical(other.endedEarly, endedEarly) || other.endedEarly == endedEarly)&&(identical(other.seen, seen) || other.seen == seen)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,sessionId,kind,title,levelId,startedAt,endedAt,const DeepCollectionEquality().hash(_levelsCompleted),stepsCompleted,totalSteps,turns,correctFirstTry,correctTotal,const DeepCollectionEquality().hash(_wordsPractised),const DeepCollectionEquality().hash(_weakItemIds),stars,passed,forcedPass,endedEarly,seen,feedback]);
}

@override
String toString() {
    return 'SessionReport(id: $id, sessionId: $sessionId, kind: $kind, title: $title, levelId: $levelId, startedAt: $startedAt, endedAt: $endedAt, levelsCompleted: $levelsCompleted, stepsCompleted: $stepsCompleted, totalSteps: $totalSteps, turns: $turns, correctFirstTry: $correctFirstTry, correctTotal: $correctTotal, wordsPractised: $wordsPractised, weakItemIds: $weakItemIds, stars: $stars, passed: $passed, forcedPass: $forcedPass, endedEarly: $endedEarly, seen: $seen, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$SessionReportCopyWith<$Res> implements $SessionReportCopyWith<$Res> {
  factory _$SessionReportCopyWith(_SessionReport value, $Res Function(_SessionReport) _then) = __$SessionReportCopyWithImpl;
@override @useResult
$Res call({
 String id, String sessionId, ReportKind kind, String title, String? levelId, DateTime startedAt, DateTime endedAt, List<String> levelsCompleted, int stepsCompleted, int totalSteps, int turns, int correctFirstTry, int correctTotal, List<String> wordsPractised, List<String> weakItemIds, int? stars, bool? passed, bool forcedPass, bool endedEarly, bool seen, ReportFeedback? feedback
});


@override $ReportFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class __$SessionReportCopyWithImpl<$Res>
    implements _$SessionReportCopyWith<$Res> {
  __$SessionReportCopyWithImpl(this._self, this._then);

  final _SessionReport _self;
  final $Res Function(_SessionReport) _then;

/// Create a copy of SessionReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sessionId = null,Object? kind = null,Object? title = null,Object? levelId = freezed,Object? startedAt = null,Object? endedAt = null,Object? levelsCompleted = null,Object? stepsCompleted = null,Object? totalSteps = null,Object? turns = null,Object? correctFirstTry = null,Object? correctTotal = null,Object? wordsPractised = null,Object? weakItemIds = null,Object? stars = freezed,Object? passed = freezed,Object? forcedPass = null,Object? endedEarly = null,Object? seen = null,Object? feedback = freezed,}) {
  return _then(_SessionReport(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ReportKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,levelId: freezed == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String?,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: null == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime,levelsCompleted: null == levelsCompleted ? _self._levelsCompleted : levelsCompleted // ignore: cast_nullable_to_non_nullable
as List<String>,stepsCompleted: null == stepsCompleted ? _self.stepsCompleted : stepsCompleted // ignore: cast_nullable_to_non_nullable
as int,totalSteps: null == totalSteps ? _self.totalSteps : totalSteps // ignore: cast_nullable_to_non_nullable
as int,turns: null == turns ? _self.turns : turns // ignore: cast_nullable_to_non_nullable
as int,correctFirstTry: null == correctFirstTry ? _self.correctFirstTry : correctFirstTry // ignore: cast_nullable_to_non_nullable
as int,correctTotal: null == correctTotal ? _self.correctTotal : correctTotal // ignore: cast_nullable_to_non_nullable
as int,wordsPractised: null == wordsPractised ? _self._wordsPractised : wordsPractised // ignore: cast_nullable_to_non_nullable
as List<String>,weakItemIds: null == weakItemIds ? _self._weakItemIds : weakItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,stars: freezed == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int?,passed: freezed == passed ? _self.passed : passed // ignore: cast_nullable_to_non_nullable
as bool?,forcedPass: null == forcedPass ? _self.forcedPass : forcedPass // ignore: cast_nullable_to_non_nullable
as bool,endedEarly: null == endedEarly ? _self.endedEarly : endedEarly // ignore: cast_nullable_to_non_nullable
as bool,seen: null == seen ? _self.seen : seen // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as ReportFeedback?,
  ));
}

/// Create a copy of SessionReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReportFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $ReportFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}

// dart format on
