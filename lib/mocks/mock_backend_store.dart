import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:shared_preferences/shared_preferences.dart';

import '../features/home/domain/progress_models.dart';
import '../features/reports/domain/report_models.dart';
import '../features/vocabulary/domain/vocabulary_models.dart';

typedef Clock = DateTime Function();

/// What the FastAPI backend will own: progress, word stats and reports.
///
/// In mock mode this lives on device in shared_preferences so the demo
/// survives restarts. The mock repositories read from it and the mock
/// session engine writes to it, exactly as a real server would.
class MockBackendStore {
  MockBackendStore(this._prefs, {Clock? clock}) : now = clock ?? DateTime.now {
    _load();
  }

  static const _key = 'ooru.mock_backend.v1';

  final SharedPreferences _prefs;
  final Clock now;
  final _changes = StreamController<void>.broadcast();

  Map<String, LevelProgress> _levels = {};
  Map<String, WordStats> _words = {};
  List<SessionReport> _reports = [];
  List<String> _activityDays = [];
  bool _allUnlocked = false;

  Stream<void> get changes => _changes.stream;

  // ---- progress ------------------------------------------------------------

  ProgressSnapshot progress() => ProgressSnapshot(
        levels: Map.unmodifiable(_levels),
        streakDays: _streak(),
        allUnlocked: _allUnlocked,
      );

  Future<void> recordLevelProgress({
    required String levelId,
    required int stepsCompleted,
    required int totalSteps,
    required bool completed,
    required int stars,
  }) async {
    final prev = _levels[levelId];
    _levels[levelId] = LevelProgress(
      levelId: levelId,
      totalSteps: totalSteps,
      stepsCompleted: math.max(prev?.stepsCompleted ?? 0, stepsCompleted),
      completed: (prev?.completed ?? false) || completed,
      stars: math.max(prev?.stars ?? 0, stars),
    );
    await _save();
  }

  Future<void> markActiveToday() async {
    final today = _day(now());
    if (!_activityDays.contains(today)) _activityDays.add(today);
    await _save();
  }

  Future<void> unlockAll() async {
    _allUnlocked = true;
    await _save();
  }

  int _streak() {
    if (_activityDays.isEmpty) return 0;
    final days = _activityDays.toSet();
    var cursor = DateTime(now().year, now().month, now().day);
    // A streak survives until the end of the day after the last activity.
    if (!days.contains(_day(cursor))) cursor = cursor.subtract(const Duration(days: 1));
    var n = 0;
    while (days.contains(_day(cursor))) {
      n++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return n;
  }

  // ---- vocabulary ----------------------------------------------------------

  Map<String, WordStats> wordStats() => Map.unmodifiable(_words);

  Future<void> recordPractice(
    String itemId, {
    required bool correct,
    bool ownSentence = false,
  }) async {
    final t = now();
    final s = _words[itemId] ?? WordStats(itemId: itemId, firstLearnedAt: t, lastPractisedAt: t);
    _words[itemId] = s.copyWith(
      timesPractised: s.timesPractised + 1,
      timesCorrect: s.timesCorrect + (correct ? 1 : 0),
      timesUsedInOwnSentences: s.timesUsedInOwnSentences + (ownSentence ? 1 : 0),
      lastPractisedAt: t,
    );
  }

  /// Ages every word and activity day by [days] (demo of decay).
  Future<void> simulateDaysPassed(int days) async {
    final d = Duration(days: days);
    _words = {
      for (final e in _words.entries)
        e.key: e.value.copyWith(
          lastPractisedAt: e.value.lastPractisedAt.subtract(d),
          firstLearnedAt: e.value.firstLearnedAt.subtract(d),
        ),
    };
    _activityDays = [for (final day in _activityDays) _day(DateTime.parse(day).subtract(d))];
    await _save();
  }

  // ---- reports -------------------------------------------------------------

  List<SessionReport> reports() =>
      List.unmodifiable([..._reports]..sort((a, b) => b.endedAt.compareTo(a.endedAt)));

  SessionReport? report(String id) => _reports.where((r) => r.id == id).firstOrNull;

  Future<void> putReport(SessionReport r) async {
    _reports = [..._reports.where((x) => x.id != r.id), r];
    await _save();
  }

  // ---- persistence ---------------------------------------------------------

  Future<void> flush() => _save();

  Future<void> reset() async {
    _levels = {};
    _words = {};
    _reports = [];
    _activityDays = [];
    _allUnlocked = false;
    await _prefs.remove(_key);
    _changes.add(null);
  }

  void _load() {
    final raw = _prefs.getString(_key);
    if (raw == null) return;
    try {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      _levels = (j['levels'] as Map<String, dynamic>).map(
        (k, v) => MapEntry(k, LevelProgress.fromJson(v as Map<String, dynamic>)),
      );
      _words = (j['words'] as Map<String, dynamic>).map(
        (k, v) => MapEntry(k, WordStats.fromJson(v as Map<String, dynamic>)),
      );
      _reports = [
        for (final r in j['reports'] as List) SessionReport.fromJson(r as Map<String, dynamic>),
      ];
      _activityDays = (j['activity_days'] as List).cast<String>();
      _allUnlocked = j['all_unlocked'] as bool? ?? false;
    } catch (_) {
      // Corrupt or old-format mock data: start fresh.
    }
  }

  Future<void> _save() async {
    await _prefs.setString(
      _key,
      jsonEncode({
        'levels': _levels.map((k, v) => MapEntry(k, v.toJson())),
        'words': _words.map((k, v) => MapEntry(k, v.toJson())),
        'reports': [for (final r in _reports) r.toJson()],
        'activity_days': _activityDays,
        'all_unlocked': _allUnlocked,
      }),
    );
    _changes.add(null);
  }

  static String _day(DateTime t) =>
      '${t.year.toString().padLeft(4, '0')}-${t.month.toString().padLeft(2, '0')}-${t.day.toString().padLeft(2, '0')}';
}

/// Server-side comprehension model (mocked).
///
/// Accuracy is Laplace-smoothed, then decays with a half-life that grows the
/// more a word has been practised. A word "expires" once it has decayed
/// enough that it needs revision.
class ComprehensionModel {
  const ComprehensionModel();

  static const expiredThreshold = 0.35;

  ({double comprehension, bool expired}) evaluate(WordStats s, DateTime now) {
    final accuracy = (s.timesCorrect + 1) / (s.timesPractised + 2);
    final usage = math.min(0.15, s.timesUsedInOwnSentences * 0.05);
    final days = now.difference(s.lastPractisedAt).inHours / 24.0;
    final halfLife = math.min(14.0, 2.0 + 1.5 * s.timesPractised);
    final retention = math.pow(0.5, days / halfLife).toDouble();
    final c = ((accuracy + usage) * retention).clamp(0.0, 1.0);
    return (comprehension: c, expired: c < expiredThreshold && days >= 2);
  }
}
