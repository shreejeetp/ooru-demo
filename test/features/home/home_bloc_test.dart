import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ooru/core/errors/failure.dart';
import 'package:ooru/features/home/data/content_repository.dart';
import 'package:ooru/features/home/data/progress_repository.dart';
import 'package:ooru/features/home/domain/course_map.dart';
import 'package:ooru/features/home/presentation/bloc/home_bloc.dart';
import 'package:ooru/features/onboarding/data/preferences_repository.dart';
import 'package:ooru/features/reports/data/reports_repository.dart';
import 'package:ooru/features/reports/domain/report_models.dart';
import 'package:ooru/mocks/bundled_content_source.dart';
import 'package:ooru/mocks/mock_backend_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late BundledContentSource content;
  late MockBackendStore store;
  late SharedPreferences sp;
  late RecordingAnalytics analytics;

  setUp(() async {
    final b = await mockBackend(prefs: {'ooru.learning_language': 'kn', 'ooru.onboarding_done': true});
    (content, store, sp) = b;
    analytics = RecordingAnalytics();
  });

  HomeBloc build({bool real = false}) => HomeBloc(
        content: real ? RealContentRepository() : MockContentRepository(content),
        progress: real ? RealProgressRepository() : MockProgressRepository(store),
        reports: real ? RealReportsRepository() : MockReportsRepository(store),
        prefs: LocalPreferencesRepository(sp),
        analytics: analytics,
      );

  UnitNode unit(HomeState s, String id) => s.units.firstWhere((u) => u.unit.id == id);
  LevelNode level(HomeState s, String id) =>
      s.units.expand((u) => u.levels).firstWhere((l) => l.level.id == id);

  Future<void> complete(String levelId, {int stars = 3}) => store.recordLevelProgress(
        levelId: levelId,
        stepsCompleted: 5,
        totalSteps: 5,
        completed: true,
        stars: stars,
      );

  blocTest<HomeBloc, HomeState>(
    'fresh user: first level of each active unit is open, the rest locked',
    build: build,
    act: (b) => b.add(const HomeStarted()),
    wait: const Duration(milliseconds: 50),
    verify: (b) {
      final s = b.state;
      expect(s.status, HomeStatus.ready);
      expect(s.currentLanguage?.code, 'kn');
      expect(s.units.map((u) => u.unit.id), ['getting_around', 'shopping', 'day_out', 'eating_out', 'small_talk']);
      expect(level(s, 'ga_1').unlocked, isTrue);
      expect(level(s, 'ga_2').unlocked, isFalse);
      expect(level(s, 'sh_1').unlocked, isTrue);
      expect(unit(s, 'day_out').unlocked, isFalse, reason: 'merge level needs both units');
      expect(unit(s, 'eating_out').comingSoon, isTrue);
      expect(unit(s, 'small_talk').unlocked, isFalse);
      expect(s.streakDays, 0);
      expect(s.unseenReport, isNull);
    },
  );

  blocTest<HomeBloc, HomeState>(
    'refreshes when progress changes: completing level 1 unlocks level 2',
    build: build,
    act: (b) async {
      b.add(const HomeStarted());
      await Future<void>.delayed(const Duration(milliseconds: 30));
      await complete('ga_1', stars: 2);
      await store.markActiveToday();
      await Future<void>.delayed(const Duration(milliseconds: 30));
    },
    verify: (b) {
      final s = b.state;
      expect(level(s, 'ga_1').completed, isTrue);
      expect(level(s, 'ga_1').stars, 2);
      expect(level(s, 'ga_2').unlocked, isTrue);
      expect(s.totalStars, 2);
      expect(s.streakDays, 1);
    },
  );

  blocTest<HomeBloc, HomeState>(
    'merge level unlocks after both units are complete',
    setUp: () async {
      for (final id in ['ga_1', 'ga_2', 'ga_3', 'ga_4', 'sh_1', 'sh_2', 'sh_3', 'sh_4']) {
        await complete(id);
      }
    },
    build: build,
    act: (b) => b.add(const HomeStarted()),
    wait: const Duration(milliseconds: 50),
    verify: (b) {
      expect(unit(b.state, 'day_out').unlocked, isTrue);
      expect(level(b.state, 'mg_1').unlocked, isTrue);
    },
  );

  blocTest<HomeBloc, HomeState>(
    'shows the last report until dismissed, then marks it seen',
    setUp: () => store.putReport(SessionReport(
      id: 'r1',
      sessionId: 's1',
      kind: ReportKind.level,
      title: 'Getting around · Level 1',
      startedAt: DateTime(2026, 11, 30, 10),
      endedAt: DateTime(2026, 11, 30, 10, 6),
      turns: 10,
      correctTotal: 9,
    )),
    build: build,
    act: (b) async {
      b.add(const HomeStarted());
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(b.state.unseenReport?.id, 'r1');
      b.add(const HomeReportBannerDismissed());
      await Future<void>.delayed(const Duration(milliseconds: 30));
    },
    verify: (b) {
      expect(b.state.unseenReport, isNull);
      expect(store.report('r1')!.seen, isTrue);
    },
  );

  blocTest<HomeBloc, HomeState>(
    'BACKEND=real: fails with a clear not-implemented message',
    build: () => build(real: true),
    act: (b) => b.add(const HomeStarted()),
    wait: const Duration(milliseconds: 30),
    verify: (b) {
      expect(b.state.status, HomeStatus.failure);
      expect(b.state.failure, isA<NotImplementedFailure>());
      expect(b.state.failure!.message, contains('RealContentRepository'));
    },
  );
}
