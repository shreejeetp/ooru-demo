// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vocabulary_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WordStats {

 String get itemId; int get timesPractised; int get timesUsedInOwnSentences; int get timesCorrect; DateTime get firstLearnedAt; DateTime get lastPractisedAt;
/// Create a copy of WordStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WordStatsCopyWith<WordStats> get copyWith => _$WordStatsCopyWithImpl<WordStats>(this as WordStats, _$identity);

  /// Serializes this WordStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WordStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WordStats&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.timesPractised, _this.timesPractised) || other.timesPractised == _this.timesPractised)&&(identical(other.timesUsedInOwnSentences, _this.timesUsedInOwnSentences) || other.timesUsedInOwnSentences == _this.timesUsedInOwnSentences)&&(identical(other.timesCorrect, _this.timesCorrect) || other.timesCorrect == _this.timesCorrect)&&(identical(other.firstLearnedAt, _this.firstLearnedAt) || other.firstLearnedAt == _this.firstLearnedAt)&&(identical(other.lastPractisedAt, _this.lastPractisedAt) || other.lastPractisedAt == _this.lastPractisedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WordStats;
  return Object.hash(runtimeType,_this.itemId,_this.timesPractised,_this.timesUsedInOwnSentences,_this.timesCorrect,_this.firstLearnedAt,_this.lastPractisedAt);
}

@override
String toString() {
  final _this = this as WordStats;
  return 'WordStats(itemId: ${_this.itemId}, timesPractised: ${_this.timesPractised}, timesUsedInOwnSentences: ${_this.timesUsedInOwnSentences}, timesCorrect: ${_this.timesCorrect}, firstLearnedAt: ${_this.firstLearnedAt}, lastPractisedAt: ${_this.lastPractisedAt})';
}


}

/// @nodoc
abstract mixin class $WordStatsCopyWith<$Res>  {
  factory $WordStatsCopyWith(WordStats value, $Res Function(WordStats) _then) = _$WordStatsCopyWithImpl;
@useResult
$Res call({
 String itemId, int timesPractised, int timesUsedInOwnSentences, int timesCorrect, DateTime firstLearnedAt, DateTime lastPractisedAt
});




}
/// @nodoc
class _$WordStatsCopyWithImpl<$Res>
    implements $WordStatsCopyWith<$Res> {
  _$WordStatsCopyWithImpl(this._self, this._then);

  final WordStats _self;
  final $Res Function(WordStats) _then;

/// Create a copy of WordStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? timesPractised = null,Object? timesUsedInOwnSentences = null,Object? timesCorrect = null,Object? firstLearnedAt = null,Object? lastPractisedAt = null,}) {
  return _then(WordStats(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,timesPractised: null == timesPractised ? _self.timesPractised : timesPractised // ignore: cast_nullable_to_non_nullable
as int,timesUsedInOwnSentences: null == timesUsedInOwnSentences ? _self.timesUsedInOwnSentences : timesUsedInOwnSentences // ignore: cast_nullable_to_non_nullable
as int,timesCorrect: null == timesCorrect ? _self.timesCorrect : timesCorrect // ignore: cast_nullable_to_non_nullable
as int,firstLearnedAt: null == firstLearnedAt ? _self.firstLearnedAt : firstLearnedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastPractisedAt: null == lastPractisedAt ? _self.lastPractisedAt : lastPractisedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WordStats].
extension WordStatsPatterns on WordStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WordStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WordStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WordStats value)  $default,){
final _that = this;
switch (_that) {
case _WordStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WordStats value)?  $default,){
final _that = this;
switch (_that) {
case _WordStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  int timesPractised,  int timesUsedInOwnSentences,  int timesCorrect,  DateTime firstLearnedAt,  DateTime lastPractisedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WordStats() when $default != null:
return $default(_that.itemId,_that.timesPractised,_that.timesUsedInOwnSentences,_that.timesCorrect,_that.firstLearnedAt,_that.lastPractisedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  int timesPractised,  int timesUsedInOwnSentences,  int timesCorrect,  DateTime firstLearnedAt,  DateTime lastPractisedAt)  $default,) {final _that = this;
switch (_that) {
case _WordStats():
return $default(_that.itemId,_that.timesPractised,_that.timesUsedInOwnSentences,_that.timesCorrect,_that.firstLearnedAt,_that.lastPractisedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  int timesPractised,  int timesUsedInOwnSentences,  int timesCorrect,  DateTime firstLearnedAt,  DateTime lastPractisedAt)?  $default,) {final _that = this;
switch (_that) {
case _WordStats() when $default != null:
return $default(_that.itemId,_that.timesPractised,_that.timesUsedInOwnSentences,_that.timesCorrect,_that.firstLearnedAt,_that.lastPractisedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WordStats implements WordStats {
  const _WordStats({required this.itemId, this.timesPractised = 0, this.timesUsedInOwnSentences = 0, this.timesCorrect = 0, required this.firstLearnedAt, required this.lastPractisedAt});
  factory _WordStats.fromJson(Map<String, dynamic> json) => _$WordStatsFromJson(json);

@override final  String itemId;
@override@JsonKey() final  int timesPractised;
@override@JsonKey() final  int timesUsedInOwnSentences;
@override@JsonKey() final  int timesCorrect;
@override final  DateTime firstLearnedAt;
@override final  DateTime lastPractisedAt;

/// Create a copy of WordStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordStatsCopyWith<_WordStats> get copyWith => __$WordStatsCopyWithImpl<_WordStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WordStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordStats&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.timesPractised, timesPractised) || other.timesPractised == timesPractised)&&(identical(other.timesUsedInOwnSentences, timesUsedInOwnSentences) || other.timesUsedInOwnSentences == timesUsedInOwnSentences)&&(identical(other.timesCorrect, timesCorrect) || other.timesCorrect == timesCorrect)&&(identical(other.firstLearnedAt, firstLearnedAt) || other.firstLearnedAt == firstLearnedAt)&&(identical(other.lastPractisedAt, lastPractisedAt) || other.lastPractisedAt == lastPractisedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,timesPractised,timesUsedInOwnSentences,timesCorrect,firstLearnedAt,lastPractisedAt);
}

@override
String toString() {
    return 'WordStats(itemId: $itemId, timesPractised: $timesPractised, timesUsedInOwnSentences: $timesUsedInOwnSentences, timesCorrect: $timesCorrect, firstLearnedAt: $firstLearnedAt, lastPractisedAt: $lastPractisedAt)';
}


}

/// @nodoc
abstract mixin class _$WordStatsCopyWith<$Res> implements $WordStatsCopyWith<$Res> {
  factory _$WordStatsCopyWith(_WordStats value, $Res Function(_WordStats) _then) = __$WordStatsCopyWithImpl;
@override @useResult
$Res call({
 String itemId, int timesPractised, int timesUsedInOwnSentences, int timesCorrect, DateTime firstLearnedAt, DateTime lastPractisedAt
});




}
/// @nodoc
class __$WordStatsCopyWithImpl<$Res>
    implements _$WordStatsCopyWith<$Res> {
  __$WordStatsCopyWithImpl(this._self, this._then);

  final _WordStats _self;
  final $Res Function(_WordStats) _then;

/// Create a copy of WordStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? timesPractised = null,Object? timesUsedInOwnSentences = null,Object? timesCorrect = null,Object? firstLearnedAt = null,Object? lastPractisedAt = null,}) {
  return _then(_WordStats(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,timesPractised: null == timesPractised ? _self.timesPractised : timesPractised // ignore: cast_nullable_to_non_nullable
as int,timesUsedInOwnSentences: null == timesUsedInOwnSentences ? _self.timesUsedInOwnSentences : timesUsedInOwnSentences // ignore: cast_nullable_to_non_nullable
as int,timesCorrect: null == timesCorrect ? _self.timesCorrect : timesCorrect // ignore: cast_nullable_to_non_nullable
as int,firstLearnedAt: null == firstLearnedAt ? _self.firstLearnedAt : firstLearnedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastPractisedAt: null == lastPractisedAt ? _self.lastPractisedAt : lastPractisedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$VocabularyWord {

 Item get item; WordStats get stats;/// 0..1, decays with time since last practice.
 double get comprehension; bool get expired;
/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VocabularyWordCopyWith<VocabularyWord> get copyWith => _$VocabularyWordCopyWithImpl<VocabularyWord>(this as VocabularyWord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VocabularyWord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VocabularyWord&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.stats, _this.stats) || other.stats == _this.stats)&&(identical(other.comprehension, _this.comprehension) || other.comprehension == _this.comprehension)&&(identical(other.expired, _this.expired) || other.expired == _this.expired));
}


@override
int get hashCode {
  final _this = this as VocabularyWord;
  return Object.hash(runtimeType,_this.item,_this.stats,_this.comprehension,_this.expired);
}

@override
String toString() {
  final _this = this as VocabularyWord;
  return 'VocabularyWord(item: ${_this.item}, stats: ${_this.stats}, comprehension: ${_this.comprehension}, expired: ${_this.expired})';
}


}

/// @nodoc
abstract mixin class $VocabularyWordCopyWith<$Res>  {
  factory $VocabularyWordCopyWith(VocabularyWord value, $Res Function(VocabularyWord) _then) = _$VocabularyWordCopyWithImpl;
@useResult
$Res call({
 Item item, WordStats stats, double comprehension, bool expired
});


$ItemCopyWith<$Res> get item;$WordStatsCopyWith<$Res> get stats;

}
/// @nodoc
class _$VocabularyWordCopyWithImpl<$Res>
    implements $VocabularyWordCopyWith<$Res> {
  _$VocabularyWordCopyWithImpl(this._self, this._then);

  final VocabularyWord _self;
  final $Res Function(VocabularyWord) _then;

/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? stats = null,Object? comprehension = null,Object? expired = null,}) {
  return _then(VocabularyWord(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Item,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as WordStats,comprehension: null == comprehension ? _self.comprehension : comprehension // ignore: cast_nullable_to_non_nullable
as double,expired: null == expired ? _self.expired : expired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemCopyWith<$Res> get item {
  
  return $ItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WordStatsCopyWith<$Res> get stats {
  
  return $WordStatsCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [VocabularyWord].
extension VocabularyWordPatterns on VocabularyWord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VocabularyWord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VocabularyWord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VocabularyWord value)  $default,){
final _that = this;
switch (_that) {
case _VocabularyWord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VocabularyWord value)?  $default,){
final _that = this;
switch (_that) {
case _VocabularyWord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Item item,  WordStats stats,  double comprehension,  bool expired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VocabularyWord() when $default != null:
return $default(_that.item,_that.stats,_that.comprehension,_that.expired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Item item,  WordStats stats,  double comprehension,  bool expired)  $default,) {final _that = this;
switch (_that) {
case _VocabularyWord():
return $default(_that.item,_that.stats,_that.comprehension,_that.expired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Item item,  WordStats stats,  double comprehension,  bool expired)?  $default,) {final _that = this;
switch (_that) {
case _VocabularyWord() when $default != null:
return $default(_that.item,_that.stats,_that.comprehension,_that.expired);case _:
  return null;

}
}

}

/// @nodoc


class _VocabularyWord extends VocabularyWord {
  const _VocabularyWord({required this.item, required this.stats, required this.comprehension, required this.expired}): super._();
  

@override final  Item item;
@override final  WordStats stats;
/// 0..1, decays with time since last practice.
@override final  double comprehension;
@override final  bool expired;

/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VocabularyWordCopyWith<_VocabularyWord> get copyWith => __$VocabularyWordCopyWithImpl<_VocabularyWord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VocabularyWord&&(identical(other.item, item) || other.item == item)&&(identical(other.stats, stats) || other.stats == stats)&&(identical(other.comprehension, comprehension) || other.comprehension == comprehension)&&(identical(other.expired, expired) || other.expired == expired));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item,stats,comprehension,expired);
}

@override
String toString() {
    return 'VocabularyWord(item: $item, stats: $stats, comprehension: $comprehension, expired: $expired)';
}


}

/// @nodoc
abstract mixin class _$VocabularyWordCopyWith<$Res> implements $VocabularyWordCopyWith<$Res> {
  factory _$VocabularyWordCopyWith(_VocabularyWord value, $Res Function(_VocabularyWord) _then) = __$VocabularyWordCopyWithImpl;
@override @useResult
$Res call({
 Item item, WordStats stats, double comprehension, bool expired
});


@override $ItemCopyWith<$Res> get item;@override $WordStatsCopyWith<$Res> get stats;

}
/// @nodoc
class __$VocabularyWordCopyWithImpl<$Res>
    implements _$VocabularyWordCopyWith<$Res> {
  __$VocabularyWordCopyWithImpl(this._self, this._then);

  final _VocabularyWord _self;
  final $Res Function(_VocabularyWord) _then;

/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? stats = null,Object? comprehension = null,Object? expired = null,}) {
  return _then(_VocabularyWord(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Item,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as WordStats,comprehension: null == comprehension ? _self.comprehension : comprehension // ignore: cast_nullable_to_non_nullable
as double,expired: null == expired ? _self.expired : expired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemCopyWith<$Res> get item {
  
  return $ItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of VocabularyWord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WordStatsCopyWith<$Res> get stats {
  
  return $WordStatsCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}

// dart format on
