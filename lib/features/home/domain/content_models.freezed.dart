// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Language {

 String get code; String get name; String get nativeName; String get ttsLocale; String? get city; bool get available;
/// Create a copy of Language
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguageCopyWith<Language> get copyWith => _$LanguageCopyWithImpl<Language>(this as Language, _$identity);

  /// Serializes this Language to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Language;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Language&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.nativeName, _this.nativeName) || other.nativeName == _this.nativeName)&&(identical(other.ttsLocale, _this.ttsLocale) || other.ttsLocale == _this.ttsLocale)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.available, _this.available) || other.available == _this.available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Language;
  return Object.hash(runtimeType,_this.code,_this.name,_this.nativeName,_this.ttsLocale,_this.city,_this.available);
}

@override
String toString() {
  final _this = this as Language;
  return 'Language(code: ${_this.code}, name: ${_this.name}, nativeName: ${_this.nativeName}, ttsLocale: ${_this.ttsLocale}, city: ${_this.city}, available: ${_this.available})';
}


}

/// @nodoc
abstract mixin class $LanguageCopyWith<$Res>  {
  factory $LanguageCopyWith(Language value, $Res Function(Language) _then) = _$LanguageCopyWithImpl;
@useResult
$Res call({
 String code, String name, String nativeName, String ttsLocale, String? city, bool available
});




}
/// @nodoc
class _$LanguageCopyWithImpl<$Res>
    implements $LanguageCopyWith<$Res> {
  _$LanguageCopyWithImpl(this._self, this._then);

  final Language _self;
  final $Res Function(Language) _then;

/// Create a copy of Language
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? name = null,Object? nativeName = null,Object? ttsLocale = null,Object? city = freezed,Object? available = null,}) {
  return _then(Language(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nativeName: null == nativeName ? _self.nativeName : nativeName // ignore: cast_nullable_to_non_nullable
as String,ttsLocale: null == ttsLocale ? _self.ttsLocale : ttsLocale // ignore: cast_nullable_to_non_nullable
as String,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Language].
extension LanguagePatterns on Language {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Language value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Language() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Language value)  $default,){
final _that = this;
switch (_that) {
case _Language():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Language value)?  $default,){
final _that = this;
switch (_that) {
case _Language() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String name,  String nativeName,  String ttsLocale,  String? city,  bool available)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Language() when $default != null:
return $default(_that.code,_that.name,_that.nativeName,_that.ttsLocale,_that.city,_that.available);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String name,  String nativeName,  String ttsLocale,  String? city,  bool available)  $default,) {final _that = this;
switch (_that) {
case _Language():
return $default(_that.code,_that.name,_that.nativeName,_that.ttsLocale,_that.city,_that.available);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String name,  String nativeName,  String ttsLocale,  String? city,  bool available)?  $default,) {final _that = this;
switch (_that) {
case _Language() when $default != null:
return $default(_that.code,_that.name,_that.nativeName,_that.ttsLocale,_that.city,_that.available);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Language implements Language {
  const _Language({required this.code, required this.name, required this.nativeName, required this.ttsLocale, this.city, this.available = true});
  factory _Language.fromJson(Map<String, dynamic> json) => _$LanguageFromJson(json);

@override final  String code;
@override final  String name;
@override final  String nativeName;
@override final  String ttsLocale;
@override final  String? city;
@override@JsonKey() final  bool available;

/// Create a copy of Language
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LanguageCopyWith<_Language> get copyWith => __$LanguageCopyWithImpl<_Language>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LanguageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Language&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.nativeName, nativeName) || other.nativeName == nativeName)&&(identical(other.ttsLocale, ttsLocale) || other.ttsLocale == ttsLocale)&&(identical(other.city, city) || other.city == city)&&(identical(other.available, available) || other.available == available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,name,nativeName,ttsLocale,city,available);
}

@override
String toString() {
    return 'Language(code: $code, name: $name, nativeName: $nativeName, ttsLocale: $ttsLocale, city: $city, available: $available)';
}


}

/// @nodoc
abstract mixin class _$LanguageCopyWith<$Res> implements $LanguageCopyWith<$Res> {
  factory _$LanguageCopyWith(_Language value, $Res Function(_Language) _then) = __$LanguageCopyWithImpl;
@override @useResult
$Res call({
 String code, String name, String nativeName, String ttsLocale, String? city, bool available
});




}
/// @nodoc
class __$LanguageCopyWithImpl<$Res>
    implements _$LanguageCopyWith<$Res> {
  __$LanguageCopyWithImpl(this._self, this._then);

  final _Language _self;
  final $Res Function(_Language) _then;

/// Create a copy of Language
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? name = null,Object? nativeName = null,Object? ttsLocale = null,Object? city = freezed,Object? available = null,}) {
  return _then(_Language(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nativeName: null == nativeName ? _self.nativeName : nativeName // ignore: cast_nullable_to_non_nullable
as String,ttsLocale: null == ttsLocale ? _self.ttsLocale : ttsLocale // ignore: cast_nullable_to_non_nullable
as String,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$LanguageCatalog {

 List<Language> get learningLanguages; List<Language> get explanationLanguages;
/// Create a copy of LanguageCatalog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguageCatalogCopyWith<LanguageCatalog> get copyWith => _$LanguageCatalogCopyWithImpl<LanguageCatalog>(this as LanguageCatalog, _$identity);

  /// Serializes this LanguageCatalog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LanguageCatalog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LanguageCatalog&&const DeepCollectionEquality().equals(other.learningLanguages, _this.learningLanguages)&&const DeepCollectionEquality().equals(other.explanationLanguages, _this.explanationLanguages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LanguageCatalog;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.learningLanguages),const DeepCollectionEquality().hash(_this.explanationLanguages));
}

@override
String toString() {
  final _this = this as LanguageCatalog;
  return 'LanguageCatalog(learningLanguages: ${_this.learningLanguages}, explanationLanguages: ${_this.explanationLanguages})';
}


}

/// @nodoc
abstract mixin class $LanguageCatalogCopyWith<$Res>  {
  factory $LanguageCatalogCopyWith(LanguageCatalog value, $Res Function(LanguageCatalog) _then) = _$LanguageCatalogCopyWithImpl;
@useResult
$Res call({
 List<Language> learningLanguages, List<Language> explanationLanguages
});




}
/// @nodoc
class _$LanguageCatalogCopyWithImpl<$Res>
    implements $LanguageCatalogCopyWith<$Res> {
  _$LanguageCatalogCopyWithImpl(this._self, this._then);

  final LanguageCatalog _self;
  final $Res Function(LanguageCatalog) _then;

/// Create a copy of LanguageCatalog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? learningLanguages = null,Object? explanationLanguages = null,}) {
  return _then(LanguageCatalog(
learningLanguages: null == learningLanguages ? _self.learningLanguages : learningLanguages // ignore: cast_nullable_to_non_nullable
as List<Language>,explanationLanguages: null == explanationLanguages ? _self.explanationLanguages : explanationLanguages // ignore: cast_nullable_to_non_nullable
as List<Language>,
  ));
}

}


/// Adds pattern-matching-related methods to [LanguageCatalog].
extension LanguageCatalogPatterns on LanguageCatalog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LanguageCatalog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LanguageCatalog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LanguageCatalog value)  $default,){
final _that = this;
switch (_that) {
case _LanguageCatalog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LanguageCatalog value)?  $default,){
final _that = this;
switch (_that) {
case _LanguageCatalog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Language> learningLanguages,  List<Language> explanationLanguages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LanguageCatalog() when $default != null:
return $default(_that.learningLanguages,_that.explanationLanguages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Language> learningLanguages,  List<Language> explanationLanguages)  $default,) {final _that = this;
switch (_that) {
case _LanguageCatalog():
return $default(_that.learningLanguages,_that.explanationLanguages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Language> learningLanguages,  List<Language> explanationLanguages)?  $default,) {final _that = this;
switch (_that) {
case _LanguageCatalog() when $default != null:
return $default(_that.learningLanguages,_that.explanationLanguages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LanguageCatalog implements LanguageCatalog {
  const _LanguageCatalog({required  List<Language> learningLanguages, required  List<Language> explanationLanguages}): _learningLanguages = learningLanguages,_explanationLanguages = explanationLanguages;
  factory _LanguageCatalog.fromJson(Map<String, dynamic> json) => _$LanguageCatalogFromJson(json);

 final  List<Language> _learningLanguages;
@override List<Language> get learningLanguages {
  if (_learningLanguages is EqualUnmodifiableListView) return _learningLanguages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_learningLanguages);
}

 final  List<Language> _explanationLanguages;
@override List<Language> get explanationLanguages {
  if (_explanationLanguages is EqualUnmodifiableListView) return _explanationLanguages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_explanationLanguages);
}


/// Create a copy of LanguageCatalog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LanguageCatalogCopyWith<_LanguageCatalog> get copyWith => __$LanguageCatalogCopyWithImpl<_LanguageCatalog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LanguageCatalogToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LanguageCatalog&&const DeepCollectionEquality().equals(other.learningLanguages, _learningLanguages)&&const DeepCollectionEquality().equals(other.explanationLanguages, _explanationLanguages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_learningLanguages),const DeepCollectionEquality().hash(_explanationLanguages));
}

@override
String toString() {
    return 'LanguageCatalog(learningLanguages: $learningLanguages, explanationLanguages: $explanationLanguages)';
}


}

/// @nodoc
abstract mixin class _$LanguageCatalogCopyWith<$Res> implements $LanguageCatalogCopyWith<$Res> {
  factory _$LanguageCatalogCopyWith(_LanguageCatalog value, $Res Function(_LanguageCatalog) _then) = __$LanguageCatalogCopyWithImpl;
@override @useResult
$Res call({
 List<Language> learningLanguages, List<Language> explanationLanguages
});




}
/// @nodoc
class __$LanguageCatalogCopyWithImpl<$Res>
    implements _$LanguageCatalogCopyWith<$Res> {
  __$LanguageCatalogCopyWithImpl(this._self, this._then);

  final _LanguageCatalog _self;
  final $Res Function(_LanguageCatalog) _then;

/// Create a copy of LanguageCatalog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? learningLanguages = null,Object? explanationLanguages = null,}) {
  return _then(_LanguageCatalog(
learningLanguages: null == learningLanguages ? _self._learningLanguages : learningLanguages // ignore: cast_nullable_to_non_nullable
as List<Language>,explanationLanguages: null == explanationLanguages ? _self._explanationLanguages : explanationLanguages // ignore: cast_nullable_to_non_nullable
as List<Language>,
  ));
}


}


/// @nodoc
mixin _$Item {

 String get id; String get script; String get transliteration; String get meaning; String? get meaningHi; String get glossary; List<String> get accept; String? get hint; String? get audioRef;
/// Create a copy of Item
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemCopyWith<Item> get copyWith => _$ItemCopyWithImpl<Item>(this as Item, _$identity);

  /// Serializes this Item to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Item;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Item&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.script, _this.script) || other.script == _this.script)&&(identical(other.transliteration, _this.transliteration) || other.transliteration == _this.transliteration)&&(identical(other.meaning, _this.meaning) || other.meaning == _this.meaning)&&(identical(other.meaningHi, _this.meaningHi) || other.meaningHi == _this.meaningHi)&&(identical(other.glossary, _this.glossary) || other.glossary == _this.glossary)&&const DeepCollectionEquality().equals(other.accept, _this.accept)&&(identical(other.hint, _this.hint) || other.hint == _this.hint)&&(identical(other.audioRef, _this.audioRef) || other.audioRef == _this.audioRef));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Item;
  return Object.hash(runtimeType,_this.id,_this.script,_this.transliteration,_this.meaning,_this.meaningHi,_this.glossary,const DeepCollectionEquality().hash(_this.accept),_this.hint,_this.audioRef);
}

@override
String toString() {
  final _this = this as Item;
  return 'Item(id: ${_this.id}, script: ${_this.script}, transliteration: ${_this.transliteration}, meaning: ${_this.meaning}, meaningHi: ${_this.meaningHi}, glossary: ${_this.glossary}, accept: ${_this.accept}, hint: ${_this.hint}, audioRef: ${_this.audioRef})';
}


}

/// @nodoc
abstract mixin class $ItemCopyWith<$Res>  {
  factory $ItemCopyWith(Item value, $Res Function(Item) _then) = _$ItemCopyWithImpl;
@useResult
$Res call({
 String id, String script, String transliteration, String meaning, String? meaningHi, String glossary, List<String> accept, String? hint, String? audioRef
});




}
/// @nodoc
class _$ItemCopyWithImpl<$Res>
    implements $ItemCopyWith<$Res> {
  _$ItemCopyWithImpl(this._self, this._then);

  final Item _self;
  final $Res Function(Item) _then;

/// Create a copy of Item
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? script = null,Object? transliteration = null,Object? meaning = null,Object? meaningHi = freezed,Object? glossary = null,Object? accept = null,Object? hint = freezed,Object? audioRef = freezed,}) {
  return _then(Item(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,script: null == script ? _self.script : script // ignore: cast_nullable_to_non_nullable
as String,transliteration: null == transliteration ? _self.transliteration : transliteration // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,meaningHi: freezed == meaningHi ? _self.meaningHi : meaningHi // ignore: cast_nullable_to_non_nullable
as String?,glossary: null == glossary ? _self.glossary : glossary // ignore: cast_nullable_to_non_nullable
as String,accept: null == accept ? _self.accept : accept // ignore: cast_nullable_to_non_nullable
as List<String>,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,audioRef: freezed == audioRef ? _self.audioRef : audioRef // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Item].
extension ItemPatterns on Item {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Item value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Item() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Item value)  $default,){
final _that = this;
switch (_that) {
case _Item():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Item value)?  $default,){
final _that = this;
switch (_that) {
case _Item() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String script,  String transliteration,  String meaning,  String? meaningHi,  String glossary,  List<String> accept,  String? hint,  String? audioRef)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Item() when $default != null:
return $default(_that.id,_that.script,_that.transliteration,_that.meaning,_that.meaningHi,_that.glossary,_that.accept,_that.hint,_that.audioRef);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String script,  String transliteration,  String meaning,  String? meaningHi,  String glossary,  List<String> accept,  String? hint,  String? audioRef)  $default,) {final _that = this;
switch (_that) {
case _Item():
return $default(_that.id,_that.script,_that.transliteration,_that.meaning,_that.meaningHi,_that.glossary,_that.accept,_that.hint,_that.audioRef);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String script,  String transliteration,  String meaning,  String? meaningHi,  String glossary,  List<String> accept,  String? hint,  String? audioRef)?  $default,) {final _that = this;
switch (_that) {
case _Item() when $default != null:
return $default(_that.id,_that.script,_that.transliteration,_that.meaning,_that.meaningHi,_that.glossary,_that.accept,_that.hint,_that.audioRef);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Item extends Item {
  const _Item({required this.id, required this.script, required this.transliteration, required this.meaning, this.meaningHi, this.glossary = '',  List<String> accept = const <String>[], this.hint, this.audioRef}): _accept = accept,super._();
  factory _Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);

@override final  String id;
@override final  String script;
@override final  String transliteration;
@override final  String meaning;
@override final  String? meaningHi;
@override@JsonKey() final  String glossary;
 final  List<String> _accept;
@override@JsonKey() List<String> get accept {
  if (_accept is EqualUnmodifiableListView) return _accept;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accept);
}

@override final  String? hint;
@override final  String? audioRef;

/// Create a copy of Item
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemCopyWith<_Item> get copyWith => __$ItemCopyWithImpl<_Item>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Item&&(identical(other.id, id) || other.id == id)&&(identical(other.script, script) || other.script == script)&&(identical(other.transliteration, transliteration) || other.transliteration == transliteration)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.meaningHi, meaningHi) || other.meaningHi == meaningHi)&&(identical(other.glossary, glossary) || other.glossary == glossary)&&const DeepCollectionEquality().equals(other.accept, _accept)&&(identical(other.hint, hint) || other.hint == hint)&&(identical(other.audioRef, audioRef) || other.audioRef == audioRef));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,script,transliteration,meaning,meaningHi,glossary,const DeepCollectionEquality().hash(_accept),hint,audioRef);
}

@override
String toString() {
    return 'Item(id: $id, script: $script, transliteration: $transliteration, meaning: $meaning, meaningHi: $meaningHi, glossary: $glossary, accept: $accept, hint: $hint, audioRef: $audioRef)';
}


}

/// @nodoc
abstract mixin class _$ItemCopyWith<$Res> implements $ItemCopyWith<$Res> {
  factory _$ItemCopyWith(_Item value, $Res Function(_Item) _then) = __$ItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String script, String transliteration, String meaning, String? meaningHi, String glossary, List<String> accept, String? hint, String? audioRef
});




}
/// @nodoc
class __$ItemCopyWithImpl<$Res>
    implements _$ItemCopyWith<$Res> {
  __$ItemCopyWithImpl(this._self, this._then);

  final _Item _self;
  final $Res Function(_Item) _then;

/// Create a copy of Item
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? script = null,Object? transliteration = null,Object? meaning = null,Object? meaningHi = freezed,Object? glossary = null,Object? accept = null,Object? hint = freezed,Object? audioRef = freezed,}) {
  return _then(_Item(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,script: null == script ? _self.script : script // ignore: cast_nullable_to_non_nullable
as String,transliteration: null == transliteration ? _self.transliteration : transliteration // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,meaningHi: freezed == meaningHi ? _self.meaningHi : meaningHi // ignore: cast_nullable_to_non_nullable
as String?,glossary: null == glossary ? _self.glossary : glossary // ignore: cast_nullable_to_non_nullable
as String,accept: null == accept ? _self._accept : accept // ignore: cast_nullable_to_non_nullable
as List<String>,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,audioRef: freezed == audioRef ? _self.audioRef : audioRef // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Unit {

 String get id; String get title; String? get nativeTitle; String get description; String get icon; int get order; UnitStatus get status; UnitKind get kind; List<String> get requires; List<String> get levelIds;
/// Create a copy of Unit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitCopyWith<Unit> get copyWith => _$UnitCopyWithImpl<Unit>(this as Unit, _$identity);

  /// Serializes this Unit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Unit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Unit&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.nativeTitle, _this.nativeTitle) || other.nativeTitle == _this.nativeTitle)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&const DeepCollectionEquality().equals(other.requires, _this.requires)&&const DeepCollectionEquality().equals(other.levelIds, _this.levelIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Unit;
  return Object.hash(runtimeType,_this.id,_this.title,_this.nativeTitle,_this.description,_this.icon,_this.order,_this.status,_this.kind,const DeepCollectionEquality().hash(_this.requires),const DeepCollectionEquality().hash(_this.levelIds));
}

@override
String toString() {
  final _this = this as Unit;
  return 'Unit(id: ${_this.id}, title: ${_this.title}, nativeTitle: ${_this.nativeTitle}, description: ${_this.description}, icon: ${_this.icon}, order: ${_this.order}, status: ${_this.status}, kind: ${_this.kind}, requires: ${_this.requires}, levelIds: ${_this.levelIds})';
}


}

/// @nodoc
abstract mixin class $UnitCopyWith<$Res>  {
  factory $UnitCopyWith(Unit value, $Res Function(Unit) _then) = _$UnitCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? nativeTitle, String description, String icon, int order, UnitStatus status, UnitKind kind, List<String> requires, List<String> levelIds
});




}
/// @nodoc
class _$UnitCopyWithImpl<$Res>
    implements $UnitCopyWith<$Res> {
  _$UnitCopyWithImpl(this._self, this._then);

  final Unit _self;
  final $Res Function(Unit) _then;

/// Create a copy of Unit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? nativeTitle = freezed,Object? description = null,Object? icon = null,Object? order = null,Object? status = null,Object? kind = null,Object? requires = null,Object? levelIds = null,}) {
  return _then(Unit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,nativeTitle: freezed == nativeTitle ? _self.nativeTitle : nativeTitle // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UnitStatus,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as UnitKind,requires: null == requires ? _self.requires : requires // ignore: cast_nullable_to_non_nullable
as List<String>,levelIds: null == levelIds ? _self.levelIds : levelIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Unit].
extension UnitPatterns on Unit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Unit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Unit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Unit value)  $default,){
final _that = this;
switch (_that) {
case _Unit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Unit value)?  $default,){
final _that = this;
switch (_that) {
case _Unit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? nativeTitle,  String description,  String icon,  int order,  UnitStatus status,  UnitKind kind,  List<String> requires,  List<String> levelIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Unit() when $default != null:
return $default(_that.id,_that.title,_that.nativeTitle,_that.description,_that.icon,_that.order,_that.status,_that.kind,_that.requires,_that.levelIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? nativeTitle,  String description,  String icon,  int order,  UnitStatus status,  UnitKind kind,  List<String> requires,  List<String> levelIds)  $default,) {final _that = this;
switch (_that) {
case _Unit():
return $default(_that.id,_that.title,_that.nativeTitle,_that.description,_that.icon,_that.order,_that.status,_that.kind,_that.requires,_that.levelIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? nativeTitle,  String description,  String icon,  int order,  UnitStatus status,  UnitKind kind,  List<String> requires,  List<String> levelIds)?  $default,) {final _that = this;
switch (_that) {
case _Unit() when $default != null:
return $default(_that.id,_that.title,_that.nativeTitle,_that.description,_that.icon,_that.order,_that.status,_that.kind,_that.requires,_that.levelIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Unit implements Unit {
  const _Unit({required this.id, required this.title, this.nativeTitle, this.description = '', this.icon = '', required this.order, this.status = UnitStatus.active, this.kind = UnitKind.standard,  List<String> requires = const <String>[],  List<String> levelIds = const <String>[]}): _requires = requires,_levelIds = levelIds;
  factory _Unit.fromJson(Map<String, dynamic> json) => _$UnitFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? nativeTitle;
@override@JsonKey() final  String description;
@override@JsonKey() final  String icon;
@override final  int order;
@override@JsonKey() final  UnitStatus status;
@override@JsonKey() final  UnitKind kind;
 final  List<String> _requires;
@override@JsonKey() List<String> get requires {
  if (_requires is EqualUnmodifiableListView) return _requires;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requires);
}

 final  List<String> _levelIds;
@override@JsonKey() List<String> get levelIds {
  if (_levelIds is EqualUnmodifiableListView) return _levelIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_levelIds);
}


/// Create a copy of Unit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitCopyWith<_Unit> get copyWith => __$UnitCopyWithImpl<_Unit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unit&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.nativeTitle, nativeTitle) || other.nativeTitle == nativeTitle)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.order, order) || other.order == order)&&(identical(other.status, status) || other.status == status)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.requires, _requires)&&const DeepCollectionEquality().equals(other.levelIds, _levelIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,nativeTitle,description,icon,order,status,kind,const DeepCollectionEquality().hash(_requires),const DeepCollectionEquality().hash(_levelIds));
}

@override
String toString() {
    return 'Unit(id: $id, title: $title, nativeTitle: $nativeTitle, description: $description, icon: $icon, order: $order, status: $status, kind: $kind, requires: $requires, levelIds: $levelIds)';
}


}

/// @nodoc
abstract mixin class _$UnitCopyWith<$Res> implements $UnitCopyWith<$Res> {
  factory _$UnitCopyWith(_Unit value, $Res Function(_Unit) _then) = __$UnitCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? nativeTitle, String description, String icon, int order, UnitStatus status, UnitKind kind, List<String> requires, List<String> levelIds
});




}
/// @nodoc
class __$UnitCopyWithImpl<$Res>
    implements _$UnitCopyWith<$Res> {
  __$UnitCopyWithImpl(this._self, this._then);

  final _Unit _self;
  final $Res Function(_Unit) _then;

/// Create a copy of Unit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? nativeTitle = freezed,Object? description = null,Object? icon = null,Object? order = null,Object? status = null,Object? kind = null,Object? requires = null,Object? levelIds = null,}) {
  return _then(_Unit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,nativeTitle: freezed == nativeTitle ? _self.nativeTitle : nativeTitle // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UnitStatus,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as UnitKind,requires: null == requires ? _self._requires : requires // ignore: cast_nullable_to_non_nullable
as List<String>,levelIds: null == levelIds ? _self._levelIds : levelIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$StepSpec {

 StepType get type; List<String> get itemIds;
/// Create a copy of StepSpec
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StepSpecCopyWith<StepSpec> get copyWith => _$StepSpecCopyWithImpl<StepSpec>(this as StepSpec, _$identity);

  /// Serializes this StepSpec to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StepSpec;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StepSpec&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.itemIds, _this.itemIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StepSpec;
  return Object.hash(runtimeType,_this.type,const DeepCollectionEquality().hash(_this.itemIds));
}

@override
String toString() {
  final _this = this as StepSpec;
  return 'StepSpec(type: ${_this.type}, itemIds: ${_this.itemIds})';
}


}

/// @nodoc
abstract mixin class $StepSpecCopyWith<$Res>  {
  factory $StepSpecCopyWith(StepSpec value, $Res Function(StepSpec) _then) = _$StepSpecCopyWithImpl;
@useResult
$Res call({
 StepType type, List<String> itemIds
});




}
/// @nodoc
class _$StepSpecCopyWithImpl<$Res>
    implements $StepSpecCopyWith<$Res> {
  _$StepSpecCopyWithImpl(this._self, this._then);

  final StepSpec _self;
  final $Res Function(StepSpec) _then;

/// Create a copy of StepSpec
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? itemIds = null,}) {
  return _then(StepSpec(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as StepType,itemIds: null == itemIds ? _self.itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [StepSpec].
extension StepSpecPatterns on StepSpec {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StepSpec value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StepSpec() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StepSpec value)  $default,){
final _that = this;
switch (_that) {
case _StepSpec():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StepSpec value)?  $default,){
final _that = this;
switch (_that) {
case _StepSpec() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StepType type,  List<String> itemIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StepSpec() when $default != null:
return $default(_that.type,_that.itemIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StepType type,  List<String> itemIds)  $default,) {final _that = this;
switch (_that) {
case _StepSpec():
return $default(_that.type,_that.itemIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StepType type,  List<String> itemIds)?  $default,) {final _that = this;
switch (_that) {
case _StepSpec() when $default != null:
return $default(_that.type,_that.itemIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StepSpec implements StepSpec {
  const _StepSpec({required this.type,  List<String> itemIds = const <String>[]}): _itemIds = itemIds;
  factory _StepSpec.fromJson(Map<String, dynamic> json) => _$StepSpecFromJson(json);

@override final  StepType type;
 final  List<String> _itemIds;
@override@JsonKey() List<String> get itemIds {
  if (_itemIds is EqualUnmodifiableListView) return _itemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemIds);
}


/// Create a copy of StepSpec
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StepSpecCopyWith<_StepSpec> get copyWith => __$StepSpecCopyWithImpl<_StepSpec>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StepSpecToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StepSpec&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.itemIds, _itemIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,const DeepCollectionEquality().hash(_itemIds));
}

@override
String toString() {
    return 'StepSpec(type: $type, itemIds: $itemIds)';
}


}

/// @nodoc
abstract mixin class _$StepSpecCopyWith<$Res> implements $StepSpecCopyWith<$Res> {
  factory _$StepSpecCopyWith(_StepSpec value, $Res Function(_StepSpec) _then) = __$StepSpecCopyWithImpl;
@override @useResult
$Res call({
 StepType type, List<String> itemIds
});




}
/// @nodoc
class __$StepSpecCopyWithImpl<$Res>
    implements _$StepSpecCopyWith<$Res> {
  __$StepSpecCopyWithImpl(this._self, this._then);

  final _StepSpec _self;
  final $Res Function(_StepSpec) _then;

/// Create a copy of StepSpec
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? itemIds = null,}) {
  return _then(_StepSpec(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as StepType,itemIds: null == itemIds ? _self._itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$Line {

 String get script; String get transliteration; String get translation; String? get audioRef;
/// Create a copy of Line
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LineCopyWith<Line> get copyWith => _$LineCopyWithImpl<Line>(this as Line, _$identity);

  /// Serializes this Line to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Line;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Line&&(identical(other.script, _this.script) || other.script == _this.script)&&(identical(other.transliteration, _this.transliteration) || other.transliteration == _this.transliteration)&&(identical(other.translation, _this.translation) || other.translation == _this.translation)&&(identical(other.audioRef, _this.audioRef) || other.audioRef == _this.audioRef));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Line;
  return Object.hash(runtimeType,_this.script,_this.transliteration,_this.translation,_this.audioRef);
}

@override
String toString() {
  final _this = this as Line;
  return 'Line(script: ${_this.script}, transliteration: ${_this.transliteration}, translation: ${_this.translation}, audioRef: ${_this.audioRef})';
}


}

/// @nodoc
abstract mixin class $LineCopyWith<$Res>  {
  factory $LineCopyWith(Line value, $Res Function(Line) _then) = _$LineCopyWithImpl;
@useResult
$Res call({
 String script, String transliteration, String translation, String? audioRef
});




}
/// @nodoc
class _$LineCopyWithImpl<$Res>
    implements $LineCopyWith<$Res> {
  _$LineCopyWithImpl(this._self, this._then);

  final Line _self;
  final $Res Function(Line) _then;

/// Create a copy of Line
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? script = null,Object? transliteration = null,Object? translation = null,Object? audioRef = freezed,}) {
  return _then(Line(
script: null == script ? _self.script : script // ignore: cast_nullable_to_non_nullable
as String,transliteration: null == transliteration ? _self.transliteration : transliteration // ignore: cast_nullable_to_non_nullable
as String,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,audioRef: freezed == audioRef ? _self.audioRef : audioRef // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Line].
extension LinePatterns on Line {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Line value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Line() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Line value)  $default,){
final _that = this;
switch (_that) {
case _Line():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Line value)?  $default,){
final _that = this;
switch (_that) {
case _Line() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String script,  String transliteration,  String translation,  String? audioRef)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Line() when $default != null:
return $default(_that.script,_that.transliteration,_that.translation,_that.audioRef);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String script,  String transliteration,  String translation,  String? audioRef)  $default,) {final _that = this;
switch (_that) {
case _Line():
return $default(_that.script,_that.transliteration,_that.translation,_that.audioRef);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String script,  String transliteration,  String translation,  String? audioRef)?  $default,) {final _that = this;
switch (_that) {
case _Line() when $default != null:
return $default(_that.script,_that.transliteration,_that.translation,_that.audioRef);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Line implements Line {
  const _Line({required this.script, required this.transliteration, required this.translation, this.audioRef});
  factory _Line.fromJson(Map<String, dynamic> json) => _$LineFromJson(json);

@override final  String script;
@override final  String transliteration;
@override final  String translation;
@override final  String? audioRef;

/// Create a copy of Line
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LineCopyWith<_Line> get copyWith => __$LineCopyWithImpl<_Line>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Line&&(identical(other.script, script) || other.script == script)&&(identical(other.transliteration, transliteration) || other.transliteration == transliteration)&&(identical(other.translation, translation) || other.translation == translation)&&(identical(other.audioRef, audioRef) || other.audioRef == audioRef));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,script,transliteration,translation,audioRef);
}

@override
String toString() {
    return 'Line(script: $script, transliteration: $transliteration, translation: $translation, audioRef: $audioRef)';
}


}

/// @nodoc
abstract mixin class _$LineCopyWith<$Res> implements $LineCopyWith<$Res> {
  factory _$LineCopyWith(_Line value, $Res Function(_Line) _then) = __$LineCopyWithImpl;
@override @useResult
$Res call({
 String script, String transliteration, String translation, String? audioRef
});




}
/// @nodoc
class __$LineCopyWithImpl<$Res>
    implements _$LineCopyWith<$Res> {
  __$LineCopyWithImpl(this._self, this._then);

  final _Line _self;
  final $Res Function(_Line) _then;

/// Create a copy of Line
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? script = null,Object? transliteration = null,Object? translation = null,Object? audioRef = freezed,}) {
  return _then(_Line(
script: null == script ? _self.script : script // ignore: cast_nullable_to_non_nullable
as String,transliteration: null == transliteration ? _self.transliteration : transliteration // ignore: cast_nullable_to_non_nullable
as String,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,audioRef: freezed == audioRef ? _self.audioRef : audioRef // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RoleplayTurn {

 String get id; Line get line; String get goal; List<String> get expectedItemIds;/// Phrases that count as a correct reply. A reply is correct when it
/// contains every word of any one of these phrases.
 List<String> get accept;
/// Create a copy of RoleplayTurn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoleplayTurnCopyWith<RoleplayTurn> get copyWith => _$RoleplayTurnCopyWithImpl<RoleplayTurn>(this as RoleplayTurn, _$identity);

  /// Serializes this RoleplayTurn to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RoleplayTurn;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoleplayTurn&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.line, _this.line) || other.line == _this.line)&&(identical(other.goal, _this.goal) || other.goal == _this.goal)&&const DeepCollectionEquality().equals(other.expectedItemIds, _this.expectedItemIds)&&const DeepCollectionEquality().equals(other.accept, _this.accept));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RoleplayTurn;
  return Object.hash(runtimeType,_this.id,_this.line,_this.goal,const DeepCollectionEquality().hash(_this.expectedItemIds),const DeepCollectionEquality().hash(_this.accept));
}

@override
String toString() {
  final _this = this as RoleplayTurn;
  return 'RoleplayTurn(id: ${_this.id}, line: ${_this.line}, goal: ${_this.goal}, expectedItemIds: ${_this.expectedItemIds}, accept: ${_this.accept})';
}


}

/// @nodoc
abstract mixin class $RoleplayTurnCopyWith<$Res>  {
  factory $RoleplayTurnCopyWith(RoleplayTurn value, $Res Function(RoleplayTurn) _then) = _$RoleplayTurnCopyWithImpl;
@useResult
$Res call({
 String id, Line line, String goal, List<String> expectedItemIds, List<String> accept
});


$LineCopyWith<$Res> get line;

}
/// @nodoc
class _$RoleplayTurnCopyWithImpl<$Res>
    implements $RoleplayTurnCopyWith<$Res> {
  _$RoleplayTurnCopyWithImpl(this._self, this._then);

  final RoleplayTurn _self;
  final $Res Function(RoleplayTurn) _then;

/// Create a copy of RoleplayTurn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? line = null,Object? goal = null,Object? expectedItemIds = null,Object? accept = null,}) {
  return _then(RoleplayTurn(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as Line,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,expectedItemIds: null == expectedItemIds ? _self.expectedItemIds : expectedItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,accept: null == accept ? _self.accept : accept // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of RoleplayTurn
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LineCopyWith<$Res> get line {
  
  return $LineCopyWith<$Res>(_self.line, (value) {
    return _then(_self.copyWith(line: value));
  });
}
}


/// Adds pattern-matching-related methods to [RoleplayTurn].
extension RoleplayTurnPatterns on RoleplayTurn {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoleplayTurn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoleplayTurn() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoleplayTurn value)  $default,){
final _that = this;
switch (_that) {
case _RoleplayTurn():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoleplayTurn value)?  $default,){
final _that = this;
switch (_that) {
case _RoleplayTurn() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Line line,  String goal,  List<String> expectedItemIds,  List<String> accept)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoleplayTurn() when $default != null:
return $default(_that.id,_that.line,_that.goal,_that.expectedItemIds,_that.accept);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Line line,  String goal,  List<String> expectedItemIds,  List<String> accept)  $default,) {final _that = this;
switch (_that) {
case _RoleplayTurn():
return $default(_that.id,_that.line,_that.goal,_that.expectedItemIds,_that.accept);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Line line,  String goal,  List<String> expectedItemIds,  List<String> accept)?  $default,) {final _that = this;
switch (_that) {
case _RoleplayTurn() when $default != null:
return $default(_that.id,_that.line,_that.goal,_that.expectedItemIds,_that.accept);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoleplayTurn implements RoleplayTurn {
  const _RoleplayTurn({required this.id, required this.line, required this.goal,  List<String> expectedItemIds = const <String>[],  List<String> accept = const <String>[]}): _expectedItemIds = expectedItemIds,_accept = accept;
  factory _RoleplayTurn.fromJson(Map<String, dynamic> json) => _$RoleplayTurnFromJson(json);

@override final  String id;
@override final  Line line;
@override final  String goal;
 final  List<String> _expectedItemIds;
@override@JsonKey() List<String> get expectedItemIds {
  if (_expectedItemIds is EqualUnmodifiableListView) return _expectedItemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expectedItemIds);
}

/// Phrases that count as a correct reply. A reply is correct when it
/// contains every word of any one of these phrases.
 final  List<String> _accept;
/// Phrases that count as a correct reply. A reply is correct when it
/// contains every word of any one of these phrases.
@override@JsonKey() List<String> get accept {
  if (_accept is EqualUnmodifiableListView) return _accept;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accept);
}


/// Create a copy of RoleplayTurn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoleplayTurnCopyWith<_RoleplayTurn> get copyWith => __$RoleplayTurnCopyWithImpl<_RoleplayTurn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoleplayTurnToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoleplayTurn&&(identical(other.id, id) || other.id == id)&&(identical(other.line, line) || other.line == line)&&(identical(other.goal, goal) || other.goal == goal)&&const DeepCollectionEquality().equals(other.expectedItemIds, _expectedItemIds)&&const DeepCollectionEquality().equals(other.accept, _accept));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,line,goal,const DeepCollectionEquality().hash(_expectedItemIds),const DeepCollectionEquality().hash(_accept));
}

@override
String toString() {
    return 'RoleplayTurn(id: $id, line: $line, goal: $goal, expectedItemIds: $expectedItemIds, accept: $accept)';
}


}

/// @nodoc
abstract mixin class _$RoleplayTurnCopyWith<$Res> implements $RoleplayTurnCopyWith<$Res> {
  factory _$RoleplayTurnCopyWith(_RoleplayTurn value, $Res Function(_RoleplayTurn) _then) = __$RoleplayTurnCopyWithImpl;
@override @useResult
$Res call({
 String id, Line line, String goal, List<String> expectedItemIds, List<String> accept
});


@override $LineCopyWith<$Res> get line;

}
/// @nodoc
class __$RoleplayTurnCopyWithImpl<$Res>
    implements _$RoleplayTurnCopyWith<$Res> {
  __$RoleplayTurnCopyWithImpl(this._self, this._then);

  final _RoleplayTurn _self;
  final $Res Function(_RoleplayTurn) _then;

/// Create a copy of RoleplayTurn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? line = null,Object? goal = null,Object? expectedItemIds = null,Object? accept = null,}) {
  return _then(_RoleplayTurn(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as Line,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,expectedItemIds: null == expectedItemIds ? _self._expectedItemIds : expectedItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,accept: null == accept ? _self._accept : accept // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of RoleplayTurn
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LineCopyWith<$Res> get line {
  
  return $LineCopyWith<$Res>(_self.line, (value) {
    return _then(_self.copyWith(line: value));
  });
}
}


/// @nodoc
mixin _$Roleplay {

 String get characterId; String get characterName; String get characterRole; String get scene; Line get reprompt; List<RoleplayTurn> get turns; RoleplayTurn? get surprise;/// The surprise is inserted after this many regular turns.
 int get surpriseAfter;
/// Create a copy of Roleplay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoleplayCopyWith<Roleplay> get copyWith => _$RoleplayCopyWithImpl<Roleplay>(this as Roleplay, _$identity);

  /// Serializes this Roleplay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Roleplay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Roleplay&&(identical(other.characterId, _this.characterId) || other.characterId == _this.characterId)&&(identical(other.characterName, _this.characterName) || other.characterName == _this.characterName)&&(identical(other.characterRole, _this.characterRole) || other.characterRole == _this.characterRole)&&(identical(other.scene, _this.scene) || other.scene == _this.scene)&&(identical(other.reprompt, _this.reprompt) || other.reprompt == _this.reprompt)&&const DeepCollectionEquality().equals(other.turns, _this.turns)&&(identical(other.surprise, _this.surprise) || other.surprise == _this.surprise)&&(identical(other.surpriseAfter, _this.surpriseAfter) || other.surpriseAfter == _this.surpriseAfter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Roleplay;
  return Object.hash(runtimeType,_this.characterId,_this.characterName,_this.characterRole,_this.scene,_this.reprompt,const DeepCollectionEquality().hash(_this.turns),_this.surprise,_this.surpriseAfter);
}

@override
String toString() {
  final _this = this as Roleplay;
  return 'Roleplay(characterId: ${_this.characterId}, characterName: ${_this.characterName}, characterRole: ${_this.characterRole}, scene: ${_this.scene}, reprompt: ${_this.reprompt}, turns: ${_this.turns}, surprise: ${_this.surprise}, surpriseAfter: ${_this.surpriseAfter})';
}


}

/// @nodoc
abstract mixin class $RoleplayCopyWith<$Res>  {
  factory $RoleplayCopyWith(Roleplay value, $Res Function(Roleplay) _then) = _$RoleplayCopyWithImpl;
@useResult
$Res call({
 String characterId, String characterName, String characterRole, String scene, Line reprompt, List<RoleplayTurn> turns, RoleplayTurn? surprise, int surpriseAfter
});


$LineCopyWith<$Res> get reprompt;$RoleplayTurnCopyWith<$Res>? get surprise;

}
/// @nodoc
class _$RoleplayCopyWithImpl<$Res>
    implements $RoleplayCopyWith<$Res> {
  _$RoleplayCopyWithImpl(this._self, this._then);

  final Roleplay _self;
  final $Res Function(Roleplay) _then;

/// Create a copy of Roleplay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? characterId = null,Object? characterName = null,Object? characterRole = null,Object? scene = null,Object? reprompt = null,Object? turns = null,Object? surprise = freezed,Object? surpriseAfter = null,}) {
  return _then(Roleplay(
characterId: null == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String,characterName: null == characterName ? _self.characterName : characterName // ignore: cast_nullable_to_non_nullable
as String,characterRole: null == characterRole ? _self.characterRole : characterRole // ignore: cast_nullable_to_non_nullable
as String,scene: null == scene ? _self.scene : scene // ignore: cast_nullable_to_non_nullable
as String,reprompt: null == reprompt ? _self.reprompt : reprompt // ignore: cast_nullable_to_non_nullable
as Line,turns: null == turns ? _self.turns : turns // ignore: cast_nullable_to_non_nullable
as List<RoleplayTurn>,surprise: freezed == surprise ? _self.surprise : surprise // ignore: cast_nullable_to_non_nullable
as RoleplayTurn?,surpriseAfter: null == surpriseAfter ? _self.surpriseAfter : surpriseAfter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of Roleplay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LineCopyWith<$Res> get reprompt {
  
  return $LineCopyWith<$Res>(_self.reprompt, (value) {
    return _then(_self.copyWith(reprompt: value));
  });
}/// Create a copy of Roleplay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoleplayTurnCopyWith<$Res>? get surprise {
    if (_self.surprise == null) {
    return null;
  }

  return $RoleplayTurnCopyWith<$Res>(_self.surprise!, (value) {
    return _then(_self.copyWith(surprise: value));
  });
}
}


/// Adds pattern-matching-related methods to [Roleplay].
extension RoleplayPatterns on Roleplay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Roleplay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Roleplay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Roleplay value)  $default,){
final _that = this;
switch (_that) {
case _Roleplay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Roleplay value)?  $default,){
final _that = this;
switch (_that) {
case _Roleplay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String characterId,  String characterName,  String characterRole,  String scene,  Line reprompt,  List<RoleplayTurn> turns,  RoleplayTurn? surprise,  int surpriseAfter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Roleplay() when $default != null:
return $default(_that.characterId,_that.characterName,_that.characterRole,_that.scene,_that.reprompt,_that.turns,_that.surprise,_that.surpriseAfter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String characterId,  String characterName,  String characterRole,  String scene,  Line reprompt,  List<RoleplayTurn> turns,  RoleplayTurn? surprise,  int surpriseAfter)  $default,) {final _that = this;
switch (_that) {
case _Roleplay():
return $default(_that.characterId,_that.characterName,_that.characterRole,_that.scene,_that.reprompt,_that.turns,_that.surprise,_that.surpriseAfter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String characterId,  String characterName,  String characterRole,  String scene,  Line reprompt,  List<RoleplayTurn> turns,  RoleplayTurn? surprise,  int surpriseAfter)?  $default,) {final _that = this;
switch (_that) {
case _Roleplay() when $default != null:
return $default(_that.characterId,_that.characterName,_that.characterRole,_that.scene,_that.reprompt,_that.turns,_that.surprise,_that.surpriseAfter);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Roleplay implements Roleplay {
  const _Roleplay({required this.characterId, required this.characterName, required this.characterRole, required this.scene, required this.reprompt, required  List<RoleplayTurn> turns, this.surprise, this.surpriseAfter = 0}): _turns = turns;
  factory _Roleplay.fromJson(Map<String, dynamic> json) => _$RoleplayFromJson(json);

@override final  String characterId;
@override final  String characterName;
@override final  String characterRole;
@override final  String scene;
@override final  Line reprompt;
 final  List<RoleplayTurn> _turns;
@override List<RoleplayTurn> get turns {
  if (_turns is EqualUnmodifiableListView) return _turns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_turns);
}

@override final  RoleplayTurn? surprise;
/// The surprise is inserted after this many regular turns.
@override@JsonKey() final  int surpriseAfter;

/// Create a copy of Roleplay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoleplayCopyWith<_Roleplay> get copyWith => __$RoleplayCopyWithImpl<_Roleplay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoleplayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Roleplay&&(identical(other.characterId, characterId) || other.characterId == characterId)&&(identical(other.characterName, characterName) || other.characterName == characterName)&&(identical(other.characterRole, characterRole) || other.characterRole == characterRole)&&(identical(other.scene, scene) || other.scene == scene)&&(identical(other.reprompt, reprompt) || other.reprompt == reprompt)&&const DeepCollectionEquality().equals(other.turns, _turns)&&(identical(other.surprise, surprise) || other.surprise == surprise)&&(identical(other.surpriseAfter, surpriseAfter) || other.surpriseAfter == surpriseAfter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,characterId,characterName,characterRole,scene,reprompt,const DeepCollectionEquality().hash(_turns),surprise,surpriseAfter);
}

@override
String toString() {
    return 'Roleplay(characterId: $characterId, characterName: $characterName, characterRole: $characterRole, scene: $scene, reprompt: $reprompt, turns: $turns, surprise: $surprise, surpriseAfter: $surpriseAfter)';
}


}

/// @nodoc
abstract mixin class _$RoleplayCopyWith<$Res> implements $RoleplayCopyWith<$Res> {
  factory _$RoleplayCopyWith(_Roleplay value, $Res Function(_Roleplay) _then) = __$RoleplayCopyWithImpl;
@override @useResult
$Res call({
 String characterId, String characterName, String characterRole, String scene, Line reprompt, List<RoleplayTurn> turns, RoleplayTurn? surprise, int surpriseAfter
});


@override $LineCopyWith<$Res> get reprompt;@override $RoleplayTurnCopyWith<$Res>? get surprise;

}
/// @nodoc
class __$RoleplayCopyWithImpl<$Res>
    implements _$RoleplayCopyWith<$Res> {
  __$RoleplayCopyWithImpl(this._self, this._then);

  final _Roleplay _self;
  final $Res Function(_Roleplay) _then;

/// Create a copy of Roleplay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterId = null,Object? characterName = null,Object? characterRole = null,Object? scene = null,Object? reprompt = null,Object? turns = null,Object? surprise = freezed,Object? surpriseAfter = null,}) {
  return _then(_Roleplay(
characterId: null == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String,characterName: null == characterName ? _self.characterName : characterName // ignore: cast_nullable_to_non_nullable
as String,characterRole: null == characterRole ? _self.characterRole : characterRole // ignore: cast_nullable_to_non_nullable
as String,scene: null == scene ? _self.scene : scene // ignore: cast_nullable_to_non_nullable
as String,reprompt: null == reprompt ? _self.reprompt : reprompt // ignore: cast_nullable_to_non_nullable
as Line,turns: null == turns ? _self._turns : turns // ignore: cast_nullable_to_non_nullable
as List<RoleplayTurn>,surprise: freezed == surprise ? _self.surprise : surprise // ignore: cast_nullable_to_non_nullable
as RoleplayTurn?,surpriseAfter: null == surpriseAfter ? _self.surpriseAfter : surpriseAfter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of Roleplay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LineCopyWith<$Res> get reprompt {
  
  return $LineCopyWith<$Res>(_self.reprompt, (value) {
    return _then(_self.copyWith(reprompt: value));
  });
}/// Create a copy of Roleplay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoleplayTurnCopyWith<$Res>? get surprise {
    if (_self.surprise == null) {
    return null;
  }

  return $RoleplayTurnCopyWith<$Res>(_self.surprise!, (value) {
    return _then(_self.copyWith(surprise: value));
  });
}
}


/// @nodoc
mixin _$Level {

 String get id; String get unitId; int get number; String get title; String get description; List<StepSpec> get steps; Roleplay? get roleplay;
/// Create a copy of Level
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LevelCopyWith<Level> get copyWith => _$LevelCopyWithImpl<Level>(this as Level, _$identity);

  /// Serializes this Level to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Level;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Level&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.unitId, _this.unitId) || other.unitId == _this.unitId)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.steps, _this.steps)&&(identical(other.roleplay, _this.roleplay) || other.roleplay == _this.roleplay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Level;
  return Object.hash(runtimeType,_this.id,_this.unitId,_this.number,_this.title,_this.description,const DeepCollectionEquality().hash(_this.steps),_this.roleplay);
}

@override
String toString() {
  final _this = this as Level;
  return 'Level(id: ${_this.id}, unitId: ${_this.unitId}, number: ${_this.number}, title: ${_this.title}, description: ${_this.description}, steps: ${_this.steps}, roleplay: ${_this.roleplay})';
}


}

/// @nodoc
abstract mixin class $LevelCopyWith<$Res>  {
  factory $LevelCopyWith(Level value, $Res Function(Level) _then) = _$LevelCopyWithImpl;
@useResult
$Res call({
 String id, String unitId, int number, String title, String description, List<StepSpec> steps, Roleplay? roleplay
});


$RoleplayCopyWith<$Res>? get roleplay;

}
/// @nodoc
class _$LevelCopyWithImpl<$Res>
    implements $LevelCopyWith<$Res> {
  _$LevelCopyWithImpl(this._self, this._then);

  final Level _self;
  final $Res Function(Level) _then;

/// Create a copy of Level
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? unitId = null,Object? number = null,Object? title = null,Object? description = null,Object? steps = null,Object? roleplay = freezed,}) {
  return _then(Level(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<StepSpec>,roleplay: freezed == roleplay ? _self.roleplay : roleplay // ignore: cast_nullable_to_non_nullable
as Roleplay?,
  ));
}
/// Create a copy of Level
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoleplayCopyWith<$Res>? get roleplay {
    if (_self.roleplay == null) {
    return null;
  }

  return $RoleplayCopyWith<$Res>(_self.roleplay!, (value) {
    return _then(_self.copyWith(roleplay: value));
  });
}
}


/// Adds pattern-matching-related methods to [Level].
extension LevelPatterns on Level {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Level value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Level() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Level value)  $default,){
final _that = this;
switch (_that) {
case _Level():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Level value)?  $default,){
final _that = this;
switch (_that) {
case _Level() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String unitId,  int number,  String title,  String description,  List<StepSpec> steps,  Roleplay? roleplay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Level() when $default != null:
return $default(_that.id,_that.unitId,_that.number,_that.title,_that.description,_that.steps,_that.roleplay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String unitId,  int number,  String title,  String description,  List<StepSpec> steps,  Roleplay? roleplay)  $default,) {final _that = this;
switch (_that) {
case _Level():
return $default(_that.id,_that.unitId,_that.number,_that.title,_that.description,_that.steps,_that.roleplay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String unitId,  int number,  String title,  String description,  List<StepSpec> steps,  Roleplay? roleplay)?  $default,) {final _that = this;
switch (_that) {
case _Level() when $default != null:
return $default(_that.id,_that.unitId,_that.number,_that.title,_that.description,_that.steps,_that.roleplay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Level extends Level {
  const _Level({required this.id, required this.unitId, required this.number, required this.title, this.description = '', required  List<StepSpec> steps, this.roleplay}): _steps = steps,super._();
  factory _Level.fromJson(Map<String, dynamic> json) => _$LevelFromJson(json);

@override final  String id;
@override final  String unitId;
@override final  int number;
@override final  String title;
@override@JsonKey() final  String description;
 final  List<StepSpec> _steps;
@override List<StepSpec> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

@override final  Roleplay? roleplay;

/// Create a copy of Level
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LevelCopyWith<_Level> get copyWith => __$LevelCopyWithImpl<_Level>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LevelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Level&&(identical(other.id, id) || other.id == id)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.number, number) || other.number == number)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.steps, _steps)&&(identical(other.roleplay, roleplay) || other.roleplay == roleplay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,unitId,number,title,description,const DeepCollectionEquality().hash(_steps),roleplay);
}

@override
String toString() {
    return 'Level(id: $id, unitId: $unitId, number: $number, title: $title, description: $description, steps: $steps, roleplay: $roleplay)';
}


}

/// @nodoc
abstract mixin class _$LevelCopyWith<$Res> implements $LevelCopyWith<$Res> {
  factory _$LevelCopyWith(_Level value, $Res Function(_Level) _then) = __$LevelCopyWithImpl;
@override @useResult
$Res call({
 String id, String unitId, int number, String title, String description, List<StepSpec> steps, Roleplay? roleplay
});


@override $RoleplayCopyWith<$Res>? get roleplay;

}
/// @nodoc
class __$LevelCopyWithImpl<$Res>
    implements _$LevelCopyWith<$Res> {
  __$LevelCopyWithImpl(this._self, this._then);

  final _Level _self;
  final $Res Function(_Level) _then;

/// Create a copy of Level
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? unitId = null,Object? number = null,Object? title = null,Object? description = null,Object? steps = null,Object? roleplay = freezed,}) {
  return _then(_Level(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<StepSpec>,roleplay: freezed == roleplay ? _self.roleplay : roleplay // ignore: cast_nullable_to_non_nullable
as Roleplay?,
  ));
}

/// Create a copy of Level
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoleplayCopyWith<$Res>? get roleplay {
    if (_self.roleplay == null) {
    return null;
  }

  return $RoleplayCopyWith<$Res>(_self.roleplay!, (value) {
    return _then(_self.copyWith(roleplay: value));
  });
}
}

/// @nodoc
mixin _$ContentPack {

 String get language; List<Unit> get units; List<Level> get levels; List<Item> get items;
/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentPackCopyWith<ContentPack> get copyWith => _$ContentPackCopyWithImpl<ContentPack>(this as ContentPack, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ContentPack;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentPack&&(identical(other.language, _this.language) || other.language == _this.language)&&const DeepCollectionEquality().equals(other.units, _this.units)&&const DeepCollectionEquality().equals(other.levels, _this.levels)&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as ContentPack;
  return Object.hash(runtimeType,_this.language,const DeepCollectionEquality().hash(_this.units),const DeepCollectionEquality().hash(_this.levels),const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as ContentPack;
  return 'ContentPack(language: ${_this.language}, units: ${_this.units}, levels: ${_this.levels}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $ContentPackCopyWith<$Res>  {
  factory $ContentPackCopyWith(ContentPack value, $Res Function(ContentPack) _then) = _$ContentPackCopyWithImpl;
@useResult
$Res call({
 String language, List<Unit> units, List<Level> levels, List<Item> items
});




}
/// @nodoc
class _$ContentPackCopyWithImpl<$Res>
    implements $ContentPackCopyWith<$Res> {
  _$ContentPackCopyWithImpl(this._self, this._then);

  final ContentPack _self;
  final $Res Function(ContentPack) _then;

/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? language = null,Object? units = null,Object? levels = null,Object? items = null,}) {
  return _then(ContentPack(
language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
as List<Unit>,levels: null == levels ? _self.levels : levels // ignore: cast_nullable_to_non_nullable
as List<Level>,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Item>,
  ));
}

}


/// Adds pattern-matching-related methods to [ContentPack].
extension ContentPackPatterns on ContentPack {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentPack value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentPack() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentPack value)  $default,){
final _that = this;
switch (_that) {
case _ContentPack():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentPack value)?  $default,){
final _that = this;
switch (_that) {
case _ContentPack() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String language,  List<Unit> units,  List<Level> levels,  List<Item> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentPack() when $default != null:
return $default(_that.language,_that.units,_that.levels,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String language,  List<Unit> units,  List<Level> levels,  List<Item> items)  $default,) {final _that = this;
switch (_that) {
case _ContentPack():
return $default(_that.language,_that.units,_that.levels,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String language,  List<Unit> units,  List<Level> levels,  List<Item> items)?  $default,) {final _that = this;
switch (_that) {
case _ContentPack() when $default != null:
return $default(_that.language,_that.units,_that.levels,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _ContentPack extends ContentPack {
  const _ContentPack({required this.language, required  List<Unit> units, required  List<Level> levels, required  List<Item> items}): _units = units,_levels = levels,_items = items,super._();
  

@override final  String language;
 final  List<Unit> _units;
@override List<Unit> get units {
  if (_units is EqualUnmodifiableListView) return _units;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_units);
}

 final  List<Level> _levels;
@override List<Level> get levels {
  if (_levels is EqualUnmodifiableListView) return _levels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_levels);
}

 final  List<Item> _items;
@override List<Item> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentPackCopyWith<_ContentPack> get copyWith => __$ContentPackCopyWithImpl<_ContentPack>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentPack&&(identical(other.language, language) || other.language == language)&&const DeepCollectionEquality().equals(other.units, _units)&&const DeepCollectionEquality().equals(other.levels, _levels)&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,language,const DeepCollectionEquality().hash(_units),const DeepCollectionEquality().hash(_levels),const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'ContentPack(language: $language, units: $units, levels: $levels, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ContentPackCopyWith<$Res> implements $ContentPackCopyWith<$Res> {
  factory _$ContentPackCopyWith(_ContentPack value, $Res Function(_ContentPack) _then) = __$ContentPackCopyWithImpl;
@override @useResult
$Res call({
 String language, List<Unit> units, List<Level> levels, List<Item> items
});




}
/// @nodoc
class __$ContentPackCopyWithImpl<$Res>
    implements _$ContentPackCopyWith<$Res> {
  __$ContentPackCopyWithImpl(this._self, this._then);

  final _ContentPack _self;
  final $Res Function(_ContentPack) _then;

/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? language = null,Object? units = null,Object? levels = null,Object? items = null,}) {
  return _then(_ContentPack(
language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,units: null == units ? _self._units : units // ignore: cast_nullable_to_non_nullable
as List<Unit>,levels: null == levels ? _self._levels : levels // ignore: cast_nullable_to_non_nullable
as List<Level>,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Item>,
  ));
}


}

// dart format on
