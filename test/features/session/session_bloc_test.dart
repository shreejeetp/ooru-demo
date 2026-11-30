import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ooru/core/analytics/analytics_service.dart';
import 'package:ooru/core/identity/identity_repository.dart';
import 'package:ooru/core/logging/context_talker.dart';
import 'package:ooru/core/logging/log_context.dart';
import 'package:ooru/features/onboarding/data/preferences_repository.dart';
import 'package:ooru/features/session/data/session_gateway.dart';
import 'package:ooru/features/session/domain/session_protocol.dart';
import 'package:ooru/features/session/presentation/bloc/session_bloc.dart';
import 'package:ooru/mocks/answer_simulator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talker/talker.dart';

import '../../helpers/fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SharedPreferences sp;
  late FakeAudioService audio;
  late RecordingAnalytics analytics;
  late LogContext logContext;
  late ContextTalker talker;
  late AnswerSimulator sim;
  late MockSessionGateway mockGateway;

  setUp(() async {
    final b = await mockBackend(prefs: {
      'ooru.learning_language': 'kn',
      'ooru.onboarding_done': true,
      'ooru.user_id': 'user-123',
    });
    sp = b.$3;
    audio = FakeAudioService();
    analytics = RecordingAnalytics();
    logContext = LogContext();
    talker = ContextTalker(logContext, settings: TalkerSettings(useConsoleLogs: false));
    sim = AnswerSimulator();
    mockGateway = MockSessionGateway(content: b.$1, store: b.$2, simulator: sim, talker: talker, timing: fastTiming);
  });

  SessionBloc build({SessionGateway? gateway, bool requireMic = false}) => SessionBloc(
        gateway: gateway ?? mockGateway,
        audio: audio,
        analytics: analytics,
        identity: LocalIdentityRepository(sp),
        prefs: LocalPreferencesRepository(sp),
        logContext: logContext,
        talker: talker,
        config: SessionConfig(
          endpointAfter: const Duration(milliseconds: 10),
          endTimeout: const Duration(milliseconds: 300),
          requireMic: requireMic,
        ),
      );

  /// Runs a level to the end, collecting every state.
  Future<List<SessionState>> runToEnd(SessionBloc bloc, SessionTarget target) async {
    final states = <SessionState>[];
    final sub = bloc.stream.listen(states.add);
    bloc.add(SessionStarted(target));
    await bloc.stream
        .firstWhere((s) => s.status == SessionStatus.ended || s.status == SessionStatus.failed)
        .timeout(const Duration(seconds: 60));
    await sub.cancel();
    return states;
  }

  group('against the mock engine', () {
    test('happy path: completes a level by voice and ends with a report', () async {
      sim.mode = SimulatorMode.alwaysCorrect;
      final bloc = build();
      final states = await runToEnd(bloc, const SessionTarget.level('ga_1'));
      final s = bloc.state;
      expect(s.status, SessionStatus.ended, reason: s.failure);
      expect(s.result?.passed, isTrue);
      expect(s.result?.stars, 3);
      expect(s.completedSteps, 4);
      expect(s.totalSteps, 4);
      expect(s.reportId, isNotNull);
      expect(s.captions.any((c) => c.speaker == Speaker.user), isTrue);
      expect(s.captions.any((c) => c.transliteration == 'namaskaara'), isTrue);
      expect(states.map((x) => x.mic), containsAll([MicState.speaking, MicState.listening, MicState.thinking]));
      expect(audio.spoken, isNotEmpty);
      expect(audio.recordingsStarted, greaterThan(0));
      expect(audio.recordedWhileSpeaking, isFalse, reason: 'never record while speaking');
      expect(analytics.count(AnalyticsEvent.sessionStarted), 1);
      expect(analytics.count(AnalyticsEvent.stepCompleted), 4);
      expect(analytics.of(AnalyticsEvent.levelPassed).single['stars'], 3);
      expect(analytics.of(AnalyticsEvent.sessionEnded).single.containsKey('duration'), isTrue);
      expect(analytics.of(AnalyticsEvent.turnCompleted).every((p) => p['tries'] == 1), isTrue);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(logContext.sessionId, isNull, reason: 'session context cleared');
      await bloc.close();
    });

    test('wrong answers → hint → model answer, then moves on', () async {
      sim.mode = SimulatorMode.alwaysWrong;
      final bloc = build();
      final states = await runToEnd(bloc, const SessionTarget.level('ga_1'));
      final firstHint = states.indexWhere((s) => s.hint != null);
      final firstAnswer = states.indexWhere((s) => s.modelAnswer != null);
      expect(firstHint, isNot(-1));
      expect(firstAnswer, greaterThan(firstHint));
      expect(states[firstAnswer].modelAnswer, 'namaskaara');
      expect(analytics.of(AnalyticsEvent.turnCompleted).first['tries'], 3);
      expect(bloc.state.result?.stars, 1);
      expect(bloc.state.status, SessionStatus.ended);
      await bloc.close();
    });

    test('low confidence shows a read-back prompt', () async {
      sim.mode = SimulatorMode.lowConfidence;
      final bloc = build();
      final seen = Completer<SessionState>();
      final sub = bloc.stream.listen((s) {
        if (s.readbackText != null && !seen.isCompleted) seen.complete(s);
      });
      bloc.add(const SessionStarted(SessionTarget.level('ga_1')));
      final s = await seen.future.timeout(const Duration(seconds: 20));
      expect(s.readbackText, 'namaskaara');
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(analytics.count(AnalyticsEvent.readbackTriggered), greaterThan(0));
      await sub.cancel();
      await bloc.close();
    });

    test('role-play forced pass after repeated failure', () async {
      sim.mode = SimulatorMode.alwaysWrong;
      final bloc = build();
      final states = await runToEnd(bloc, const SessionTarget.level('ga_4'));
      expect(states.any((s) => s.mode == SessionMode.roleplay && s.characterName == 'Manju'), isTrue);
      expect(bloc.state.result?.forcedPass, isTrue);
      expect(bloc.state.result?.stars, 1);
      expect(analytics.count(AnalyticsEvent.roleplayFailed), 3);
      expect(analytics.count(AnalyticsEvent.forcePassed), 1);
      expect(analytics.count(AnalyticsEvent.levelPassed), 0);
      await bloc.close();
    });

    test('every session log line carries user_id, session_id and turn_id', () async {
      sim.mode = SimulatorMode.alwaysCorrect;
      final bloc = build();
      await runToEnd(bloc, const SessionTarget.level('ga_1'));
      final lines = talker.history.map((d) => d.generateTextMessage()).toList();
      expect(lines, isNotEmpty);
      expect(lines.every((l) => l.contains('user_id=user-123')), isTrue);
      final sessionLines = lines.where((l) => l.contains('[mock-engine]') || l.contains('sending audio'));
      expect(sessionLines, isNotEmpty);
      expect(sessionLines.every((l) => l.contains('session_id=') && l.contains('turn_id=')), isTrue);
      expect(lines.any((l) => RegExp(r'turn_id=t\d+').hasMatch(l)), isTrue);
      await bloc.close();
    });
  });

  group('scripted server', () {
    late ScriptedGateway gw;
    setUp(() => gw = ScriptedGateway());

    blocTest<SessionBloc, SessionState>(
      'Listening starts recording; the endpoint sends UserAudio and shows thinking',
      build: () => build(gateway: gw),
      act: (b) async {
        b.add(const SessionStarted(SessionTarget.level('ga_1')));
        await Future<void>.delayed(const Duration(milliseconds: 20));
        gw.connection.push(const Listening('t1'));
        await Future<void>.delayed(const Duration(milliseconds: 60));
      },
      verify: (b) {
        expect(gw.connection.sent.first, isA<SessionStart>());
        final audioSent = gw.connection.sent.whereType<UserAudio>().single;
        expect(audioSent.turnId, 't1');
        expect(audioSent.bytes, isNotEmpty);
        expect(b.state.mic, MicState.thinking);
      },
    );

    blocTest<SessionBloc, SessionState>(
      'pause stops recording and holds speech until resume',
      build: () => build(gateway: gw),
      act: (b) async {
        b.add(const SessionStarted(SessionTarget.level('ga_1')));
        await Future<void>.delayed(const Duration(milliseconds: 20));
        gw.connection.push(const Listening('t1'));
        await Future<void>.delayed(const Duration(milliseconds: 2));
        b.add(const SessionPauseRequested());
        await Future<void>.delayed(const Duration(milliseconds: 20));
        gw.connection.push(const Speak(text: 'Okay', voice: Voice.tutor));
        await Future<void>.delayed(const Duration(milliseconds: 30));
        expect(audio.spoken, isEmpty, reason: 'held while paused');
        b.add(const SessionResumeRequested());
        await Future<void>.delayed(const Duration(milliseconds: 30));
      },
      expect: () => [
        isA<SessionState>().having((s) => s.status, 'status', SessionStatus.connecting),
        isA<SessionState>().having((s) => s.status, 'status', SessionStatus.active),
        isA<SessionState>().having((s) => s.mic, 'mic', MicState.listening),
        isA<SessionState>().having((s) => s.status, 'status', SessionStatus.paused),
        isA<SessionState>().having((s) => s.status, 'status', SessionStatus.active),
        isA<SessionState>().having((s) => s.mic, 'mic', MicState.speaking),
        isA<SessionState>().having((s) => s.mic, 'mic', MicState.idle),
      ],
      verify: (_) {
        expect(gw.connection.sent.map((e) => e.runtimeType), containsAllInOrder([SessionStart, Pause, Resume]));
        expect(gw.connection.sent.whereType<UserAudio>(), isEmpty, reason: 'recording was cancelled');
        expect(audio.spoken.single.text, 'Okay');
        expect(analytics.count(AnalyticsEvent.sessionPaused), 1);
        expect(analytics.count(AnalyticsEvent.sessionResumed), 1);
      },
    );

    blocTest<SessionBloc, SessionState>(
      'tracks mode, steps, hints, model answers and the level result',
      build: () => build(gateway: gw),
      act: (b) async {
        b.add(const SessionStarted(SessionTarget.level('ga_4')));
        await Future<void>.delayed(const Duration(milliseconds: 20));
        for (final e in const <ServerEvent>[
          StepStarted(stepIndex: 4, totalSteps: 5, stepType: StepType.roleplay),
          ModeChanged(SessionMode.roleplay, characterName: 'Manju', characterRole: 'Auto driver'),
          Hint('Ask for the meter'),
          ModelAnswer('meter haaki'),
          StepCompleted(stepIndex: 4, correct: false, attempts: 2, stepType: StepType.roleplay),
          LevelResult(passed: true, stars: 1, forcedPass: true),
          SessionEnded('r1'),
        ]) {
          gw.connection.push(e);
        }
        await Future<void>.delayed(const Duration(milliseconds: 50));
      },
      verify: (b) {
        final s = b.state;
        expect(s.status, SessionStatus.ended, reason: s.failure);
        expect(s.characterName, 'Manju');
        expect(s.result?.forcedPass, isTrue);
        expect(s.completedSteps, 5);
        expect(s.reportId, 'r1');
        expect(analytics.count(AnalyticsEvent.roleplayFailed), 1);
        expect(analytics.count(AnalyticsEvent.forcePassed), 1);
        expect(gw.connection.closed, isTrue);
      },
    );

    blocTest<SessionBloc, SessionState>(
      'end call sends End and finishes when the server confirms',
      build: () => build(gateway: gw),
      act: (b) async {
        b.add(const SessionStarted(SessionTarget.level('ga_1')));
        await Future<void>.delayed(const Duration(milliseconds: 20));
        b.add(const SessionEndRequested());
        await Future<void>.delayed(const Duration(milliseconds: 20));
        gw.connection.push(const SessionEnded('r9'));
        await Future<void>.delayed(const Duration(milliseconds: 20));
      },
      verify: (b) {
        expect(gw.connection.sent.last, isA<End>());
        expect(b.state.status, SessionStatus.ended);
        expect(b.state.reportId, 'r9');
      },
    );
  });

  group('mic permission and backend errors', () {
    blocTest<SessionBloc, SessionState>(
      'mock mode: denied mic keeps the call going with the simulator',
      setUp: () => audio.permission = false,
      build: () => build(gateway: ScriptedGateway()),
      act: (b) async {
        b.add(const SessionStarted(SessionTarget.level('ga_1')));
        await Future<void>.delayed(const Duration(milliseconds: 30));
      },
      verify: (b) {
        expect(b.state.micPermissionDenied, isTrue);
        expect(b.state.status, SessionStatus.active);
      },
    );

    blocTest<SessionBloc, SessionState>(
      'real mode: denied mic blocks the call',
      setUp: () => audio.permission = false,
      build: () => build(gateway: ScriptedGateway(), requireMic: true),
      act: (b) => b.add(const SessionStarted(SessionTarget.level('ga_1'))),
      wait: const Duration(milliseconds: 30),
      verify: (b) {
        expect(b.state.status, SessionStatus.failed);
        expect(b.state.failure, 'mic_permission');
      },
    );

    blocTest<SessionBloc, SessionState>(
      'BACKEND=real stub fails clearly with UnimplementedError message',
      build: () => build(gateway: RealSessionGateway()),
      act: (b) => b.add(const SessionStarted(SessionTarget.level('ga_1'))),
      wait: const Duration(milliseconds: 30),
      verify: (b) {
        expect(b.state.status, SessionStatus.failed);
        expect(b.state.failure, contains('RealSessionGateway'));
        expect(analytics.count(AnalyticsEvent.providerError), 1);
      },
    );
  });
}
