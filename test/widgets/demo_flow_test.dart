// End-to-end "done when" walkthrough in mock mode, driven entirely by the
// answer simulator: real router, DI, blocs, mock engine and screens. Only
// platform audio is faked.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ooru/app/app.dart';
import 'package:ooru/app/config/env.dart';
import 'package:ooru/app/di.dart';
import 'package:ooru/core/analytics/analytics_service.dart';
import 'package:ooru/features/session/presentation/screens/session_screen.dart';
import 'package:ooru/features/settings/data/debug_repository.dart';
import 'package:ooru/mocks/answer_simulator.dart';
import 'package:ooru/mocks/bundled_content_source.dart';
import 'package:ooru/mocks/mock_backend_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/fakes.dart';

void main() {
  late FakeAudioService audio;

  Future<void> boot(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    audio = FakeAudioService();
    await tester.runAsync(() async {
      SharedPreferences.setMockInitialValues({});
      await configureDependencies(
        prefs: await SharedPreferences.getInstance(),
        audio: audio,
        backend: BackendKind.mock,
        timing: fastTiming,
      );
      final content = getIt<BundledContentSource>();
      await content.languages();
      await content.pack('kn');
    });
    await tester.pumpWidget(const OoruApp());
    await tester.pumpAndSettle();
  }

  /// Pumps the live call (which animates forever) until [done] appears.
  Future<void> pumpUntil(WidgetTester tester, Finder done, {int maxSeconds = 600}) async {
    for (var i = 0; i < maxSeconds * 5; i++) {
      await tester.pump(const Duration(milliseconds: 200));
      if (done.evaluate().isNotEmpty) return;
    }
    fail('Timed out waiting for $done');
  }

  testWidgets('onboarding → level 1 by voice with a question → role-play with a retry → vocab + report',
      (tester) async {
    await boot(tester);

    // 1. Onboarding.
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start talking'));
    await tester.pumpAndSettle();
    expect(find.text('Getting around'), findsOneWidget);

    // 2. Getting around · level 1, Auto mode (wrong, then right).
    final sim = getIt<AnswerSimulator>();
    expect(find.text('Demo mode'), findsOneWidget);
    final level1 = find.byKey(const ValueKey('level-ga_1'));
    await tester.ensureVisible(level1);
    await tester.pumpAndSettle();
    await tester.tap(level1);
    await pumpUntil(tester, find.text('Listening… tap when you’re done'));
    expect(find.byType(SessionScreen), findsOneWidget);

    // 3. Ask a question mid-lesson.
    sim.mode = SimulatorMode.userQuestion;
    await pumpUntil(tester, find.textContaining('means "'));
    expect(sim.mode, SimulatorMode.auto, reason: 'question asked, back to normal');

    await pumpUntil(tester, find.text('Level complete!'));
    expect(find.text('4/4 steps completed'), findsOneWidget);
    await tester.tap(find.text('Back home'));
    await tester.pumpAndSettle();

    // Home shows the unseen report; level 2 is now open.
    await tester.scrollUntilVisible(find.text('Your last session'), -200);
    expect(find.text('Your last session'), findsOneWidget);
    expect(find.textContaining('Level 1: Hello, where?'), findsOneWidget);

    // 4. Jump to level 4 (debug unlock) and pass the role-play, which
    //    Auto mode fails once on the surprise and passes on the retry.
    await tester.runAsync(() => getIt<DebugRepository>().unlockAllLevels());
    await tester.pumpAndSettle();
    final level4 = find.byKey(const ValueKey('level-ga_4'));
    await tester.scrollUntilVisible(level4, 200);
    await tester.ensureVisible(level4);
    await tester.pumpAndSettle();
    await tester.tap(level4);
    await tester.pump(const Duration(milliseconds: 500));
    await pumpUntil(tester, find.text('Manju'));
    expect(find.text('Role-play'), findsWidgets);
    await pumpUntil(tester, find.text('Level complete!'));
    expect(find.bySemanticsLabel('2 of 3 stars'), findsOneWidget);

    final store = getIt<MockBackendStore>();
    expect(store.progress().of('ga_4')!.completed, isTrue);
    expect(store.progress().of('ga_4')!.stars, 2);

    // 5. Report, then updated vocabulary.
    await tester.tap(find.text('See report'));
    await tester.pumpAndSettle();
    expect(find.text('Session report'), findsOneWidget);
    expect(find.textContaining('Auto ride'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('How was this session?'), 200);
    expect(find.text('How was this session?'), findsOneWidget);

    await tester.tap(find.text('Words'));
    await tester.pumpAndSettle();
    expect(find.text('Your words'), findsOneWidget);
    expect(find.text('All ${store.wordStats().length}'), findsOneWidget);
    expect(store.wordStats().length, greaterThanOrEqualTo(12));
    expect(store.wordStats()['ga_majestic_hogbeku']!.timesUsedInOwnSentences, greaterThan(0));

    expect(audio.recordedWhileSpeaking, isFalse);
    expect(getIt<AnalyticsService>(), isA<ConsoleAnalyticsService>());
  });
}
