// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReportFeedback _$ReportFeedbackFromJson(Map<String, dynamic> json) =>
    _ReportFeedback(
      rating: (json['rating'] as num).toInt(),
      comment: json['comment'] as String?,
      submittedAt: DateTime.parse(json['submitted_at'] as String),
    );

Map<String, dynamic> _$ReportFeedbackToJson(_ReportFeedback instance) =>
    <String, dynamic>{
      'rating': instance.rating,
      'comment': instance.comment,
      'submitted_at': instance.submittedAt.toIso8601String(),
    };

_SessionReport _$SessionReportFromJson(Map<String, dynamic> json) =>
    _SessionReport(
      id: json['id'] as String,
      sessionId: json['session_id'] as String,
      kind: $enumDecode(_$ReportKindEnumMap, json['kind']),
      title: json['title'] as String,
      levelId: json['level_id'] as String?,
      startedAt: DateTime.parse(json['started_at'] as String),
      endedAt: DateTime.parse(json['ended_at'] as String),
      levelsCompleted:
          (json['levels_completed'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      stepsCompleted: (json['steps_completed'] as num?)?.toInt() ?? 0,
      totalSteps: (json['total_steps'] as num?)?.toInt() ?? 0,
      turns: (json['turns'] as num?)?.toInt() ?? 0,
      correctFirstTry: (json['correct_first_try'] as num?)?.toInt() ?? 0,
      correctTotal: (json['correct_total'] as num?)?.toInt() ?? 0,
      wordsPractised:
          (json['words_practised'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      weakItemIds:
          (json['weak_item_ids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      stars: (json['stars'] as num?)?.toInt(),
      passed: json['passed'] as bool?,
      forcedPass: json['forced_pass'] as bool? ?? false,
      endedEarly: json['ended_early'] as bool? ?? false,
      seen: json['seen'] as bool? ?? false,
      feedback: json['feedback'] == null
          ? null
          : ReportFeedback.fromJson(json['feedback'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SessionReportToJson(_SessionReport instance) =>
    <String, dynamic>{
      'id': instance.id,
      'session_id': instance.sessionId,
      'kind': _$ReportKindEnumMap[instance.kind]!,
      'title': instance.title,
      'level_id': instance.levelId,
      'started_at': instance.startedAt.toIso8601String(),
      'ended_at': instance.endedAt.toIso8601String(),
      'levels_completed': instance.levelsCompleted,
      'steps_completed': instance.stepsCompleted,
      'total_steps': instance.totalSteps,
      'turns': instance.turns,
      'correct_first_try': instance.correctFirstTry,
      'correct_total': instance.correctTotal,
      'words_practised': instance.wordsPractised,
      'weak_item_ids': instance.weakItemIds,
      'stars': instance.stars,
      'passed': instance.passed,
      'forced_pass': instance.forcedPass,
      'ended_early': instance.endedEarly,
      'seen': instance.seen,
      'feedback': instance.feedback?.toJson(),
    };

const _$ReportKindEnumMap = {
  ReportKind.level: 'level',
  ReportKind.wordReplay: 'wordReplay',
};
