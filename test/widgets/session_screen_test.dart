import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ooru/app/theme/app_theme.dart';
import 'package:ooru/features/session/domain/session_protocol.dart';
import 'package:ooru/features/session/presentation/bloc/session_bloc.dart';
import 'package:ooru/features/session/presentation/screens/session_screen.dart';

class MockSessionBloc extends MockBloc<SessionEvent, SessionState> implements SessionBloc {}

void main() {
  late MockSessionBloc bloc;

  setUp(() => bloc = MockSessionBloc());

  Future<void> pump(WidgetTester tester, SessionState state) async {
    when(() => bloc.state).thenReturn(state);
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.light(),
      home: BlocProvider<SessionBloc>.value(value: bloc, child: const SessionView()),
    ));
    await tester.pump(const Duration(milliseconds: 100));
  }

  const live = SessionState(
    status: SessionStatus.active,
    target: SessionTarget.level('ga_1'),
    totalSteps: 4,
    stepIndex: 1,
    completedSteps: 1,
    stepType: StepType.learning,
    turnId: 't3',
    captions: [
      CaptionEntry(id: 1, speaker: Speaker.tutor, script: 'Here’s how you say "where"…'),
      CaptionEntry(
        id: 2,
        speaker: Speaker.tutor,
        script: 'ಎಲ್ಲಿ',
        transliteration: 'elli',
        translation: 'where',
      ),
      CaptionEntry(id: 3, speaker: Speaker.user, script: 'elli'),
    ],
  );

  testWidgets('connecting', (tester) async {
    await pump(tester, const SessionState(status: SessionStatus.connecting));
    expect(find.text('Calling your tutor…'), findsOneWidget);
  });

  testWidgets('listening: mic prompt, captions in three layers, progress; tap mic to finish', (tester) async {
    await pump(tester, live.copyWith(mic: MicState.listening));
    expect(find.text('Listening… tap when you’re done'), findsOneWidget);
    expect(find.text('Tutor'), findsWidgets);
    expect(find.text('Step 2 of 4 · Learning'), findsOneWidget);
    expect(find.text('ಎಲ್ಲಿ'), findsOneWidget);
    expect(find.text('where'), findsOneWidget);
    expect(find.text('You'), findsOneWidget);
    expect(find.text('Pause'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('mic-orb')));
    verify(() => bloc.add(const SessionMicTapped())).called(1);
  });

  testWidgets('thinking state', (tester) async {
    await pump(tester, live.copyWith(mic: MicState.thinking));
    expect(find.text('Thinking…'), findsOneWidget);
  });

  testWidgets('speaking state', (tester) async {
    await pump(tester, live.copyWith(mic: MicState.speaking));
    expect(find.text('Speaking…'), findsOneWidget);
  });

  testWidgets('fits a small phone with every prompt showing', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pump(
      tester,
      live.copyWith(
        mic: MicState.listening,
        micPermissionDenied: true,
        hint: () => 'It rhymes with "Delhi".',
        modelAnswer: () => 'elli',
        readbackText: () => 'elli',
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.byKey(const ValueKey('end-button')), findsOneWidget);
  });

  testWidgets('role-play mode shows the character and badge', (tester) async {
    await pump(
      tester,
      live.copyWith(
        mode: SessionMode.roleplay,
        characterName: () => 'Manju',
        characterRole: () => 'Auto driver',
        stepType: StepType.roleplay,
        mic: MicState.speaking,
      ),
    );
    expect(find.text('Role-play'), findsWidgets);
    expect(find.text('Manju'), findsOneWidget);
    expect(find.text('Auto driver'), findsOneWidget);
  });

  testWidgets('hint, model answer and read-back prompts', (tester) async {
    await pump(
      tester,
      live.copyWith(
        mic: MicState.listening,
        hint: () => 'It rhymes with "Delhi".',
        modelAnswer: () => 'elli',
        readbackText: () => 'elli',
      ),
    );
    expect(find.byKey(const ValueKey('hint-chip')), findsOneWidget);
    expect(find.text('Answer: elli'), findsOneWidget);
    expect(find.text('Did you say “elli”?'), findsOneWidget);
  });

  testWidgets('paused: resume button sends resume', (tester) async {
    await pump(tester, live.copyWith(status: SessionStatus.paused));
    expect(find.text('Paused'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.play_arrow_rounded));
    verify(() => bloc.add(const SessionResumeRequested())).called(1);
  });

  testWidgets('end call asks for confirmation', (tester) async {
    await pump(tester, live.copyWith(mic: MicState.listening));
    await tester.tap(find.byKey(const ValueKey('end-button')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('End the call?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'End call'));
    await tester.pump(const Duration(milliseconds: 300));
    verify(() => bloc.add(const SessionEndRequested())).called(1);
  });

  testWidgets('mic blocked in mock mode shows a banner but keeps going', (tester) async {
    await pump(tester, live.copyWith(micPermissionDenied: true, mic: MicState.listening));
    expect(find.byKey(const ValueKey('mic-denied-banner')), findsOneWidget);
    await tester.tap(find.text('Allow'));
    verify(() => bloc.add(const SessionMicPermissionRetried())).called(1);
  });

  testWidgets('mic permission required (real mode) blocks with guidance', (tester) async {
    await pump(tester, const SessionState(status: SessionStatus.failed, failure: 'mic_permission'));
    expect(find.text('Ooru needs your microphone'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('backend failure shows the message', (tester) async {
    await pump(
      tester,
      const SessionState(status: SessionStatus.failed, failure: 'SessionGateway.connect is not implemented yet'),
    );
    expect(find.text('The call couldn’t connect'), findsOneWidget);
    expect(find.textContaining('not implemented'), findsOneWidget);
  });

  testWidgets('ended with result: stars and report link', (tester) async {
    await pump(
      tester,
      live.copyWith(
        status: SessionStatus.ended,
        completedSteps: 4,
        result: const LevelResult(passed: true, stars: 2, forcedPass: false),
        reportId: 'r1',
      ),
    );
    expect(find.text('Level complete!'), findsOneWidget);
    expect(find.text('4/4 steps completed'), findsOneWidget);
    expect(find.text('See report'), findsOneWidget);
    expect(find.text('Back home'), findsOneWidget);
    expect(find.bySemanticsLabel('2 of 3 stars'), findsOneWidget);
  });
}
