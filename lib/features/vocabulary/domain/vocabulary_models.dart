import 'package:freezed_annotation/freezed_annotation.dart';

import '../../home/domain/content_models.dart';

part 'vocabulary_models.freezed.dart';
part 'vocabulary_models.g.dart';

/// Raw per-word counters, as stored by the backend.
@freezed
abstract class WordStats with _$WordStats {
  const factory WordStats({
    required String itemId,
    @Default(0) int timesPractised,
    @Default(0) int timesUsedInOwnSentences,
    @Default(0) int timesCorrect,
    required DateTime firstLearnedAt,
    required DateTime lastPractisedAt,
  }) = _WordStats;

  factory WordStats.fromJson(Map<String, dynamic> json) => _$WordStatsFromJson(json);
}

/// A learned word as shown in the UI.
@freezed
abstract class VocabularyWord with _$VocabularyWord {
  const VocabularyWord._();

  const factory VocabularyWord({
    required Item item,
    required WordStats stats,

    /// 0..1, decays with time since last practice.
    required double comprehension,
    required bool expired,
  }) = _VocabularyWord;

  static const weakThreshold = 0.6;

  bool get weak => comprehension < weakThreshold;
  String get id => item.id;
}
