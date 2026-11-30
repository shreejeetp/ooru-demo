// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LevelProgress _$LevelProgressFromJson(Map<String, dynamic> json) =>
    _LevelProgress(
      levelId: json['level_id'] as String,
      stepsCompleted: (json['steps_completed'] as num?)?.toInt() ?? 0,
      totalSteps: (json['total_steps'] as num).toInt(),
      completed: json['completed'] as bool? ?? false,
      stars: (json['stars'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$LevelProgressToJson(_LevelProgress instance) =>
    <String, dynamic>{
      'level_id': instance.levelId,
      'steps_completed': instance.stepsCompleted,
      'total_steps': instance.totalSteps,
      'completed': instance.completed,
      'stars': instance.stars,
    };

_ProgressSnapshot _$ProgressSnapshotFromJson(Map<String, dynamic> json) =>
    _ProgressSnapshot(
      levels:
          (json['levels'] as Map<String, dynamic>?)?.map(
            (k, e) =>
                MapEntry(k, LevelProgress.fromJson(e as Map<String, dynamic>)),
          ) ??
          const <String, LevelProgress>{},
      streakDays: (json['streak_days'] as num?)?.toInt() ?? 0,
      allUnlocked: json['all_unlocked'] as bool? ?? false,
    );

Map<String, dynamic> _$ProgressSnapshotToJson(_ProgressSnapshot instance) =>
    <String, dynamic>{
      'levels': instance.levels.map((k, e) => MapEntry(k, e.toJson())),
      'streak_days': instance.streakDays,
      'all_unlocked': instance.allUnlocked,
    };
