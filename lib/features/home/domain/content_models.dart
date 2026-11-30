import 'package:freezed_annotation/freezed_annotation.dart';

part 'content_models.freezed.dart';
part 'content_models.g.dart';

/// A language the user can learn (e.g. Kannada) or be taught in (e.g. English).
@freezed
abstract class Language with _$Language {
  const factory Language({
    required String code,
    required String name,
    required String nativeName,
    required String ttsLocale,
    String? city,
    @Default(true) bool available,
  }) = _Language;

  factory Language.fromJson(Map<String, dynamic> json) => _$LanguageFromJson(json);
}

@freezed
abstract class LanguageCatalog with _$LanguageCatalog {
  const factory LanguageCatalog({
    required List<Language> learningLanguages,
    required List<Language> explanationLanguages,
  }) = _LanguageCatalog;

  factory LanguageCatalog.fromJson(Map<String, dynamic> json) =>
      _$LanguageCatalogFromJson(json);
}

/// One word or phrase taught in a lesson.
@freezed
abstract class Item with _$Item {
  const Item._();

  const factory Item({
    required String id,
    required String script,
    required String transliteration,
    required String meaning,
    String? meaningHi,
    @Default('') String glossary,
    @Default(<String>[]) List<String> accept,
    String? hint,
    String? audioRef,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);

  String meaningIn(String explanationLanguage) =>
      explanationLanguage == 'hi' && meaningHi != null ? meaningHi! : meaning;
}

enum UnitStatus { active, locked }

enum UnitKind { standard, merge }

@freezed
abstract class Unit with _$Unit {
  const factory Unit({
    required String id,
    required String title,
    String? nativeTitle,
    @Default('') String description,
    @Default('') String icon,
    required int order,
    @Default(UnitStatus.active) UnitStatus status,
    @Default(UnitKind.standard) UnitKind kind,
    @Default(<String>[]) List<String> requires,
    @Default(<String>[]) List<String> levelIds,
  }) = _Unit;

  factory Unit.fromJson(Map<String, dynamic> json) => _$UnitFromJson(json);
}

enum StepType { learning, revision, roleplay }

@freezed
abstract class StepSpec with _$StepSpec {
  const factory StepSpec({
    required StepType type,
    @Default(<String>[]) List<String> itemIds,
  }) = _StepSpec;

  factory StepSpec.fromJson(Map<String, dynamic> json) => _$StepSpecFromJson(json);
}

/// A spoken line with its three caption layers.
@freezed
abstract class Line with _$Line {
  const factory Line({
    required String script,
    required String transliteration,
    required String translation,
    String? audioRef,
  }) = _Line;

  factory Line.fromJson(Map<String, dynamic> json) => _$LineFromJson(json);
}

@freezed
abstract class RoleplayTurn with _$RoleplayTurn {
  const factory RoleplayTurn({
    required String id,
    required Line line,
    required String goal,
    @Default(<String>[]) List<String> expectedItemIds,

    /// Phrases that count as a correct reply. A reply is correct when it
    /// contains every word of any one of these phrases.
    @Default(<String>[]) List<String> accept,
  }) = _RoleplayTurn;

  factory RoleplayTurn.fromJson(Map<String, dynamic> json) =>
      _$RoleplayTurnFromJson(json);
}

@freezed
abstract class Roleplay with _$Roleplay {
  const factory Roleplay({
    required String characterId,
    required String characterName,
    required String characterRole,
    required String scene,
    required Line reprompt,
    required List<RoleplayTurn> turns,
    RoleplayTurn? surprise,

    /// The surprise is inserted after this many regular turns.
    @Default(0) int surpriseAfter,
  }) = _Roleplay;

  factory Roleplay.fromJson(Map<String, dynamic> json) => _$RoleplayFromJson(json);
}

@freezed
abstract class Level with _$Level {
  const Level._();

  const factory Level({
    required String id,
    required String unitId,
    required int number,
    required String title,
    @Default('') String description,
    required List<StepSpec> steps,
    Roleplay? roleplay,
  }) = _Level;

  factory Level.fromJson(Map<String, dynamic> json) => _$LevelFromJson(json);

  int get totalSteps => steps.length;
  bool get hasRoleplay => steps.any((s) => s.type == StepType.roleplay);
}

/// Everything bundled for one learning language.
@freezed
abstract class ContentPack with _$ContentPack {
  const ContentPack._();

  const factory ContentPack({
    required String language,
    required List<Unit> units,
    required List<Level> levels,
    required List<Item> items,
  }) = _ContentPack;

  Item? item(String id) => items.where((i) => i.id == id).firstOrNull;
  Level? level(String id) => levels.where((l) => l.id == id).firstOrNull;
  Unit? unit(String id) => units.where((u) => u.id == id).firstOrNull;
  List<Level> levelsOf(String unitId) =>
      levels.where((l) => l.unitId == unitId).toList()..sort((a, b) => a.number.compareTo(b.number));
}
