import 'package:freezed_annotation/freezed_annotation.dart';

part 'progress_models.freezed.dart';
part 'progress_models.g.dart';

@freezed
abstract class LevelProgress with _$LevelProgress {
  const LevelProgress._();

  const factory LevelProgress({
    required String levelId,
    @Default(0) int stepsCompleted,
    required int totalSteps,
    @Default(false) bool completed,
    @Default(0) int stars,
  }) = _LevelProgress;

  factory LevelProgress.fromJson(Map<String, dynamic> json) =>
      _$LevelProgressFromJson(json);

  double get fraction => totalSteps == 0 ? 0 : stepsCompleted / totalSteps;
}

@freezed
abstract class ProgressSnapshot with _$ProgressSnapshot {
  const ProgressSnapshot._();

  const factory ProgressSnapshot({
    @Default(<String, LevelProgress>{}) Map<String, LevelProgress> levels,
    @Default(0) int streakDays,

    /// Debug: every level is playable regardless of order.
    @Default(false) bool allUnlocked,
  }) = _ProgressSnapshot;

  factory ProgressSnapshot.fromJson(Map<String, dynamic> json) =>
      _$ProgressSnapshotFromJson(json);

  int get totalStars => levels.values.fold(0, (a, l) => a + l.stars);

  LevelProgress? of(String levelId) => levels[levelId];

  bool isCompleted(String levelId) => levels[levelId]?.completed ?? false;
}
