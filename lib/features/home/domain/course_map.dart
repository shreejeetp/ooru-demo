import 'package:equatable/equatable.dart';

import 'content_models.dart';
import 'progress_models.dart';

class LevelNode extends Equatable {
  const LevelNode({required this.level, required this.progress, required this.unlocked});

  final Level level;
  final LevelProgress? progress;
  final bool unlocked;

  bool get completed => progress?.completed ?? false;
  int get stars => progress?.stars ?? 0;
  int get stepsCompleted => progress?.stepsCompleted ?? 0;
  int get totalSteps => level.totalSteps;
  bool get inProgress => !completed && stepsCompleted > 0;

  @override
  List<Object?> get props => [level, progress, unlocked];
}

class UnitNode extends Equatable {
  const UnitNode({required this.unit, required this.levels, required this.unlocked});

  final Unit unit;
  final List<LevelNode> levels;

  /// False for coming-soon units and merge units whose prerequisites
  /// aren't finished.
  final bool unlocked;

  bool get comingSoon => unit.status == UnitStatus.locked;
  bool get isMerge => unit.kind == UnitKind.merge;
  int get completedLevels => levels.where((l) => l.completed).length;
  bool get completed => levels.isNotEmpty && completedLevels == levels.length;

  @override
  List<Object?> get props => [unit, levels, unlocked];
}

/// Unlock rules: within a unit, levels unlock in order. A merge unit
/// unlocks once every unit it requires is complete.
List<UnitNode> buildCourseMap(ContentPack pack, ProgressSnapshot progress) {
  bool unitDone(String unitId) {
    final levels = pack.levelsOf(unitId);
    return levels.isNotEmpty && levels.every((l) => progress.isCompleted(l.id));
  }

  return [
    for (final unit in pack.units)
      () {
        final unitUnlocked = unit.status == UnitStatus.active &&
            (progress.allUnlocked || unit.requires.every(unitDone));
        final levels = pack.levelsOf(unit.id);
        return UnitNode(
          unit: unit,
          unlocked: unitUnlocked,
          levels: [
            for (var i = 0; i < levels.length; i++)
              LevelNode(
                level: levels[i],
                progress: progress.of(levels[i].id),
                unlocked: unitUnlocked &&
                    (progress.allUnlocked || i == 0 || progress.isCompleted(levels[i - 1].id)),
              ),
          ],
        );
      }(),
  ];
}
