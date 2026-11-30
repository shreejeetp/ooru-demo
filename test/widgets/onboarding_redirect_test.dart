import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ooru/app/app.dart';
import 'package:ooru/app/config/env.dart';
import 'package:ooru/app/di.dart';
import 'package:ooru/app/router.dart';
import 'package:ooru/features/home/presentation/screens/home_screen.dart';
import 'package:ooru/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:ooru/mocks/bundled_content_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/fakes.dart';

void main() {
  group('onboardingRedirect', () {
    test('sends everything to onboarding until done', () {
      expect(onboardingRedirect(false, '/home'), Routes.onboarding);
      expect(onboardingRedirect(false, '/session/ga_1'), Routes.onboarding);
      expect(onboardingRedirect(false, Routes.onboarding), isNull);
    });

    test('never returns to onboarding once done', () {
      expect(onboardingRedirect(true, Routes.onboarding), Routes.home);
      expect(onboardingRedirect(true, '/'), Routes.home);
      expect(onboardingRedirect(true, '/vocabulary'), isNull);
    });
  });

  Future<void> boot(WidgetTester tester, Map<String, Object> prefs, {BackendKind backend = BackendKind.mock}) async {
    await tester.runAsync(() async {
      SharedPreferences.setMockInitialValues(prefs);
      await configureDependencies(
        prefs: await SharedPreferences.getInstance(),
        audio: FakeAudioService(),
        backend: backend,
      );
      if (backend == BackendKind.mock) {
        final content = getIt<BundledContentSource>();
        await content.languages();
        await content.pack('kn');
      }
    });
    await tester.pumpWidget(const OoruApp());
    await tester.pumpAndSettle();
  }

  testWidgets('first launch redirects to onboarding, then lands on home', (tester) async {
    await boot(tester, {});
    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text('Which city do you want to talk like?'), findsOneWidget);

    // Coming-soon languages are shown but disabled; Kannada is preselected.
    expect(find.text('Marathi'), findsOneWidget);
    expect(find.text('Coming soon'), findsNWidgets(3));

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Which language should I explain things in?'), findsOneWidget);
    await tester.tap(find.text('Hindi'));
    await tester.pump();
    await tester.tap(find.text('Start talking'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Getting around'), findsOneWidget);
    expect(getIt<SharedPreferences>().getString('ooru.explanation_language'), 'hi');
  });

  testWidgets('returning user goes straight home', (tester) async {
    await boot(tester, {'ooru.onboarding_done': true, 'ooru.learning_language': 'kn'});
    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byKey(const ValueKey('level-ga_1')), findsOneWidget);

    // Demo notice explains what's mocked.
    expect(find.text('Demo mode'), findsOneWidget);
    await tester.tap(find.text('What’s mocked?'));
    await tester.pumpAndSettle();
    expect(find.text('What’s mocked in this demo'), findsOneWidget);
    expect(find.text('Your answers'), findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Shopping'), 300);
    expect(find.text('Shopping'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Small talk'), 300);
    expect(find.text('Coming soon'), findsNWidgets(2));
  });

  testWidgets('BACKEND=real shows the Real* stub error on onboarding', (tester) async {
    await boot(tester, {}, backend: BackendKind.real);
    expect(find.text('Backend not connected yet'), findsOneWidget);
    expect(find.textContaining('RealContentRepository'), findsOneWidget);
  });
}
