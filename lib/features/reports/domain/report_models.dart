import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_models.freezed.dart';
part 'report_models.g.dart';

enum ReportKind { level, wordReplay }

@freezed
abstract class ReportFeedback with _$ReportFeedback {
  const factory ReportFeedback({
    required int rating,
    String? comment,
    required DateTime submittedAt,
  }) = _ReportFeedback;

  factory ReportFeedback.fromJson(Map<String, dynamic> json) =>
      _$ReportFeedbackFromJson(json);
}

@freezed
abstract class SessionReport with _$SessionReport {
  const SessionReport._();

  const factory SessionReport({
    required String id,
    required String sessionId,
    required ReportKind kind,
    required String title,
    String? levelId,
    required DateTime startedAt,
    required DateTime endedAt,
    @Default(<String>[]) List<String> levelsCompleted,
    @Default(0) int stepsCompleted,
    @Default(0) int totalSteps,
    @Default(0) int turns,
    @Default(0) int correctFirstTry,
    @Default(0) int correctTotal,
    @Default(<String>[]) List<String> wordsPractised,
    @Default(<String>[]) List<String> weakItemIds,
    int? stars,
    bool? passed,
    @Default(false) bool forcedPass,
    @Default(false) bool endedEarly,
    @Default(false) bool seen,
    ReportFeedback? feedback,
  }) = _SessionReport;

  factory SessionReport.fromJson(Map<String, dynamic> json) =>
      _$SessionReportFromJson(json);

  Duration get duration => endedAt.difference(startedAt);

  /// Share of turns eventually answered correctly.
  double get accuracy => turns == 0 ? 0 : correctTotal / turns;
}
