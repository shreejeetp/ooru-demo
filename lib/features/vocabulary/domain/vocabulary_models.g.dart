// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vocabulary_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WordStats _$WordStatsFromJson(Map<String, dynamic> json) => _WordStats(
  itemId: json['item_id'] as String,
  timesPractised: (json['times_practised'] as num?)?.toInt() ?? 0,
  timesUsedInOwnSentences:
      (json['times_used_in_own_sentences'] as num?)?.toInt() ?? 0,
  timesCorrect: (json['times_correct'] as num?)?.toInt() ?? 0,
  firstLearnedAt: DateTime.parse(json['first_learned_at'] as String),
  lastPractisedAt: DateTime.parse(json['last_practised_at'] as String),
);

Map<String, dynamic> _$WordStatsToJson(_WordStats instance) =>
    <String, dynamic>{
      'item_id': instance.itemId,
      'times_practised': instance.timesPractised,
      'times_used_in_own_sentences': instance.timesUsedInOwnSentences,
      'times_correct': instance.timesCorrect,
      'first_learned_at': instance.firstLearnedAt.toIso8601String(),
      'last_practised_at': instance.lastPractisedAt.toIso8601String(),
    };
