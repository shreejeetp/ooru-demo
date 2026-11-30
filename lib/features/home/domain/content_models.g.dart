// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Language _$LanguageFromJson(Map<String, dynamic> json) => _Language(
  code: json['code'] as String,
  name: json['name'] as String,
  nativeName: json['native_name'] as String,
  ttsLocale: json['tts_locale'] as String,
  city: json['city'] as String?,
  available: json['available'] as bool? ?? true,
);

Map<String, dynamic> _$LanguageToJson(_Language instance) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'native_name': instance.nativeName,
  'tts_locale': instance.ttsLocale,
  'city': instance.city,
  'available': instance.available,
};

_LanguageCatalog _$LanguageCatalogFromJson(Map<String, dynamic> json) =>
    _LanguageCatalog(
      learningLanguages: (json['learning_languages'] as List<dynamic>)
          .map((e) => Language.fromJson(e as Map<String, dynamic>))
          .toList(),
      explanationLanguages: (json['explanation_languages'] as List<dynamic>)
          .map((e) => Language.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LanguageCatalogToJson(_LanguageCatalog instance) =>
    <String, dynamic>{
      'learning_languages': instance.learningLanguages
          .map((e) => e.toJson())
          .toList(),
      'explanation_languages': instance.explanationLanguages
          .map((e) => e.toJson())
          .toList(),
    };

_Item _$ItemFromJson(Map<String, dynamic> json) => _Item(
  id: json['id'] as String,
  script: json['script'] as String,
  transliteration: json['transliteration'] as String,
  meaning: json['meaning'] as String,
  meaningHi: json['meaning_hi'] as String?,
  glossary: json['glossary'] as String? ?? '',
  accept:
      (json['accept'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  hint: json['hint'] as String?,
  audioRef: json['audio_ref'] as String?,
);

Map<String, dynamic> _$ItemToJson(_Item instance) => <String, dynamic>{
  'id': instance.id,
  'script': instance.script,
  'transliteration': instance.transliteration,
  'meaning': instance.meaning,
  'meaning_hi': instance.meaningHi,
  'glossary': instance.glossary,
  'accept': instance.accept,
  'hint': instance.hint,
  'audio_ref': instance.audioRef,
};

_Unit _$UnitFromJson(Map<String, dynamic> json) => _Unit(
  id: json['id'] as String,
  title: json['title'] as String,
  nativeTitle: json['native_title'] as String?,
  description: json['description'] as String? ?? '',
  icon: json['icon'] as String? ?? '',
  order: (json['order'] as num).toInt(),
  status:
      $enumDecodeNullable(_$UnitStatusEnumMap, json['status']) ??
      UnitStatus.active,
  kind:
      $enumDecodeNullable(_$UnitKindEnumMap, json['kind']) ?? UnitKind.standard,
  requires:
      (json['requires'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  levelIds:
      (json['level_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$UnitToJson(_Unit instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'native_title': instance.nativeTitle,
  'description': instance.description,
  'icon': instance.icon,
  'order': instance.order,
  'status': _$UnitStatusEnumMap[instance.status]!,
  'kind': _$UnitKindEnumMap[instance.kind]!,
  'requires': instance.requires,
  'level_ids': instance.levelIds,
};

const _$UnitStatusEnumMap = {
  UnitStatus.active: 'active',
  UnitStatus.locked: 'locked',
};

const _$UnitKindEnumMap = {
  UnitKind.standard: 'standard',
  UnitKind.merge: 'merge',
};

_StepSpec _$StepSpecFromJson(Map<String, dynamic> json) => _StepSpec(
  type: $enumDecode(_$StepTypeEnumMap, json['type']),
  itemIds:
      (json['item_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$StepSpecToJson(_StepSpec instance) => <String, dynamic>{
  'type': _$StepTypeEnumMap[instance.type]!,
  'item_ids': instance.itemIds,
};

const _$StepTypeEnumMap = {
  StepType.learning: 'learning',
  StepType.revision: 'revision',
  StepType.roleplay: 'roleplay',
};

_Line _$LineFromJson(Map<String, dynamic> json) => _Line(
  script: json['script'] as String,
  transliteration: json['transliteration'] as String,
  translation: json['translation'] as String,
  audioRef: json['audio_ref'] as String?,
);

Map<String, dynamic> _$LineToJson(_Line instance) => <String, dynamic>{
  'script': instance.script,
  'transliteration': instance.transliteration,
  'translation': instance.translation,
  'audio_ref': instance.audioRef,
};

_RoleplayTurn _$RoleplayTurnFromJson(Map<String, dynamic> json) =>
    _RoleplayTurn(
      id: json['id'] as String,
      line: Line.fromJson(json['line'] as Map<String, dynamic>),
      goal: json['goal'] as String,
      expectedItemIds:
          (json['expected_item_ids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      accept:
          (json['accept'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$RoleplayTurnToJson(_RoleplayTurn instance) =>
    <String, dynamic>{
      'id': instance.id,
      'line': instance.line.toJson(),
      'goal': instance.goal,
      'expected_item_ids': instance.expectedItemIds,
      'accept': instance.accept,
    };

_Roleplay _$RoleplayFromJson(Map<String, dynamic> json) => _Roleplay(
  characterId: json['character_id'] as String,
  characterName: json['character_name'] as String,
  characterRole: json['character_role'] as String,
  scene: json['scene'] as String,
  reprompt: Line.fromJson(json['reprompt'] as Map<String, dynamic>),
  turns: (json['turns'] as List<dynamic>)
      .map((e) => RoleplayTurn.fromJson(e as Map<String, dynamic>))
      .toList(),
  surprise: json['surprise'] == null
      ? null
      : RoleplayTurn.fromJson(json['surprise'] as Map<String, dynamic>),
  surpriseAfter: (json['surprise_after'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$RoleplayToJson(_Roleplay instance) => <String, dynamic>{
  'character_id': instance.characterId,
  'character_name': instance.characterName,
  'character_role': instance.characterRole,
  'scene': instance.scene,
  'reprompt': instance.reprompt.toJson(),
  'turns': instance.turns.map((e) => e.toJson()).toList(),
  'surprise': instance.surprise?.toJson(),
  'surprise_after': instance.surpriseAfter,
};

_Level _$LevelFromJson(Map<String, dynamic> json) => _Level(
  id: json['id'] as String,
  unitId: json['unit_id'] as String,
  number: (json['number'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String? ?? '',
  steps: (json['steps'] as List<dynamic>)
      .map((e) => StepSpec.fromJson(e as Map<String, dynamic>))
      .toList(),
  roleplay: json['roleplay'] == null
      ? null
      : Roleplay.fromJson(json['roleplay'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LevelToJson(_Level instance) => <String, dynamic>{
  'id': instance.id,
  'unit_id': instance.unitId,
  'number': instance.number,
  'title': instance.title,
  'description': instance.description,
  'steps': instance.steps.map((e) => e.toJson()).toList(),
  'roleplay': instance.roleplay?.toJson(),
};
