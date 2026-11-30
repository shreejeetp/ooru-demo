import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ooru/features/session/domain/session_protocol.dart';
import 'package:ooru/mocks/answer_simulator.dart';
import 'package:ooru/mocks/bundled_content_source.dart';
import 'package:ooru/mocks/mock_backend_store.dart';
import 'package:ooru/mocks/mock_session_engine.dart';

import '../helpers/fakes.dart';

/// Drives the engine like a client would: answers every Listening after
/// [endpoint] (the client's end-of-utterance timer).
class Harness {
  Harness(this.engine, {this.endpoint = const Duration(milliseconds: 1500)}) {
    engine.events.listen((e) {
      events.add((e, _elapsed));
      if (e is Listening && autoAnswer) {
        _pending?.cancel();
        _pending = Timer(endpoint, () => engine.handle(UserAudio(bytes: Uint8List(4), turnId: e.turnId)));
      }
      if (e is Speak) _pending?.cancel();
      if (e is SessionEnded) ended = true;
    });
  }

  final MockSessionEngine engine;
  final Duration endpoint;
  final events = <(ServerEvent, Duration)>[];
  bool autoAnswer = true;
  bool ended = false;
  Timer? _pending;
  Duration _elapsed = Duration.zero;

  void tick(FakeAsync a, Duration d) {
    final step = const Duration(milliseconds: 50);
    var left = d;
    while (left > Duration.zero && !ended) {
      a.elapse(step);
      _elapsed += step;
      left -= step;
    }
  }

  List<T> all<T extends ServerEvent>() => events.map((e) => e.$1).whereType<T>().toList();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late BundledContentSource content;
  late MockBackendStore store;
  late AnswerSimulator sim;

  setUp(() async {
    final b = await mockBackend();
    content = b.$1;
    store = b.$2;
    sim = AnswerSimulator(random: Random(1));
  });

  MockSessionEngine engine({EngineTiming timing = EngineTiming.instant}) => MockSessionEngine(
        sessionId: 's1',
        language: 'kn',
        content: content,
        store: store,
        simulator: sim,
        timing: timing,
        random: Random(7),
      );

  Harness runLevel(FakeAsync a, String levelId, {Duration budget = const Duration(minutes: 60)}) {
    final h = Harness(engine());
    h.engine.handle(SessionStart(levelId: levelId));
    h.tick(a, budget);
    return h;
  }

  group('content pack', () {
    test('every level follows the 3:1 learning:revision pattern, role-play last', () async {
      final pack = await content.pack('kn');
      for (final level in pack.levels) {
        final core = level.steps.where((s) => s.type != StepType.roleplay).map((s) => s.type).toList();
        expect(core, [StepType.learning, StepType.learning, StepType.learning, StepType.revision],
            reason: level.id);
        final rp = level.steps.indexWhere((s) => s.type == StepType.roleplay);
        if (rp != -1) {
          expect(rp, level.steps.length - 1, reason: '${level.id}: role-play must be last');
          expect(level.roleplay, isNotNull);
        }
        for (final s in level.steps.where((s) => s.type == StepType.learning)) {
          expect(s.itemIds.length, inInclusiveRange(2, 3), reason: level.id);
          for (final id in s.itemIds) {
            expect(pack.item(id), isNotNull, reason: '$id in ${level.id}');
          }
        }
      }
      expect(pack.levels.where((l) => l.unitId == 'getting_around').last.roleplay?.surprise, isNotNull);
    });
  });

  group('step script', () {
    test('plays steps in the 3:1 order and passes with 3 stars when always correct', () {
      fakeAsync((a) {
        sim.mode = SimulatorMode.alwaysCorrect;
        final h = runLevel(a, 'ga_1');
        expect(h.ended, isTrue);
        expect(h.all<StepStarted>().map((s) => s.stepType),
            [StepType.learning, StepType.learning, StepType.learning, StepType.revision]);
        expect(h.all<StepCompleted>().every((s) => s.correct), isTrue);
        final result = h.all<LevelResult>().single;
        expect(result.passed, isTrue);
        expect(result.stars, 3);
        expect(h.all<Hint>(), isEmpty);
      });
    });

    test('learning step speaks each item slowly, then normally, then asks to repeat', () {
      fakeAsync((a) {
        sim.mode = SimulatorMode.alwaysCorrect;
        final h = runLevel(a, 'ga_1');
        final speaks = h.all<Speak>().where((s) => s.lineId == 'ga_namaskara').toList();
        expect(speaks.length, greaterThanOrEqualTo(2));
        expect(speaks[0].pace, Pace.slow);
        expect(speaks[1].pace, Pace.normal);
        expect(speaks[0].language, 'kn-IN');
        expect(speaks[0].audioRef, 'kn/ga_namaskara.mp3');
      });
    });

    test('Auto mode: exactly one demo mistake per lesson, everything else right first time', () {
      fakeAsync((a) {
        final h = runLevel(a, 'ga_1');
        final byTurn = <String, int>{};
        for (final t in h.all<TranscriptFinal>()) {
          byTurn[t.turnId] = (byTurn[t.turnId] ?? 0) + 1;
        }
        expect(byTurn.values.where((n) => n == 2).length, 1, reason: '$byTurn');
        expect(byTurn.values.where((n) => n > 2), isEmpty);
        expect(h.all<Hint>(), isEmpty);
        expect(h.all<ModelAnswer>(), isEmpty);
        final r = h.all<LevelResult>().single;
        expect(r.stars, 3);
        // Revision picks the item missed this session.
        expect(r.weakItemIds.length, 1);
      });
    });
  });

  group('never-stuck rules', () {
    test('max 3 tries: hint after the 2nd, model answer after the 3rd, then move on', () {
      fakeAsync((a) {
        sim.mode = SimulatorMode.alwaysWrong;
        final h = runLevel(a, 'ga_1');
        expect(h.ended, isTrue);
        final seq = h.events.map((e) => e.$1).toList();
        final firstTurn = seq.whereType<Listening>().first.turnId;
        final turnEvents = seq
            .where((e) =>
                (e is TranscriptFinal && e.turnId == firstTurn) || e is Hint || e is ModelAnswer)
            .take(5)
            .map((e) => e.runtimeType)
            .toList();
        expect(turnEvents, [TranscriptFinal, TranscriptFinal, Hint, TranscriptFinal, ModelAnswer]);
        expect(seq.whereType<TranscriptFinal>().where((t) => t.turnId == firstTurn).length, 3);
        // Still finishes every step; the level passes with 1 star.
        expect(h.all<StepCompleted>().length, 4);
        expect(h.all<LevelResult>().single.stars, 1);
      });
    });

    test('silence: hint after 6 s, model answer after 12 s, then moves on', () {
      fakeAsync((a) {
        sim.mode = SimulatorMode.silence;
        final h = Harness(engine());
        h.engine.handle(const SessionStart(levelId: 'ga_1'));
        h.tick(a, const Duration(seconds: 20));
        final firstListen = h.events.firstWhere((e) => e.$1 is Listening).$2;
        final hint = h.events.firstWhere((e) => e.$1 is Hint);
        final model = h.events.firstWhere((e) => e.$1 is ModelAnswer);
        expect((hint.$1 as Hint).reason, HintReason.silence);
        expect((hint.$2 - firstListen).inMilliseconds, closeTo(6000, 400));
        expect((model.$2 - firstListen).inMilliseconds, closeTo(12000 + 6000 * 0, 600));
        final turns = h.all<Listening>().map((l) => l.turnId).toSet();
        expect(turns.length, greaterThan(1), reason: 'moved on to the next turn');
        h.engine.handle(const End());
        h.tick(a, const Duration(seconds: 1));
      });
    });

    test('role-play: Auto mode fails the surprise once, retries and passes with 2 stars', () {
      fakeAsync((a) {
        final h = runLevel(a, 'ga_4');
        expect(h.ended, isTrue);
        final rpCompletions = h.all<StepCompleted>().where((s) => s.stepType == StepType.roleplay).toList();
        expect(rpCompletions.map((s) => s.correct), [false, true]);
        expect(h.all<StepStarted>().where((s) => s.stepType == StepType.roleplay).length, 2);
        final modes = h.all<ModeChanged>().map((m) => m.mode).toList();
        expect(modes, containsAllInOrder([SessionMode.roleplay, SessionMode.tutor, SessionMode.roleplay]));
        expect(h.all<ModeChanged>().firstWhere((m) => m.mode == SessionMode.roleplay).characterName, 'Manju');
        final r = h.all<LevelResult>().single;
        expect(r.forcedPass, isFalse);
        expect(r.stars, 2);
        // The surprise line was played.
        expect(h.all<Speak>().any((s) => s.transliteration == 'meter kettogide saar.'), isTrue);
        // The surprise is the lesson's only mistake: every other turn is right first time.
        final byTurn = <String, int>{};
        for (final t in h.all<TranscriptFinal>()) {
          byTurn[t.turnId] = (byTurn[t.turnId] ?? 0) + 1;
        }
        expect(byTurn.values.where((n) => n > 1).length, 1, reason: '$byTurn');
        expect(h.all<Hint>(), isEmpty);
      });
    });

    test('role-play: after 2 retries the learner is force-passed at 1 star', () {
      fakeAsync((a) {
        sim.mode = SimulatorMode.alwaysWrong;
        final h = runLevel(a, 'ga_4');
        final rp = h.all<StepCompleted>().where((s) => s.stepType == StepType.roleplay).toList();
        expect(rp.length, 3);
        expect(rp.every((s) => !s.correct), isTrue);
        final r = h.all<LevelResult>().single;
        expect(r.forcedPass, isTrue);
        expect(r.passed, isTrue);
        expect(r.stars, 1);
      });
    });
  });

  group('two-way conversation', () {
    test('a question mid-lesson is answered from the glossary, then the turn resumes', () {
      fakeAsync((a) {
        sim.mode = SimulatorMode.alwaysCorrect;
        final h = Harness(engine());
        h.engine.handle(const SessionStart(levelId: 'ga_1'));
        h.tick(a, const Duration(seconds: 3));
        sim.mode = SimulatorMode.userQuestion;
        h.tick(a, const Duration(minutes: 30));
        final q = h.all<TranscriptFinal>().firstWhere((t) => t.intent == UtteranceIntent.question);
        expect(q.text, startsWith('What does'));
        final captions = h.all<Caption>().map((c) => c.script).toList();
        expect(captions.any((c) => c.contains('means')), isTrue);
        // The same turn is asked again and answered (one-shot mode reverts).
        final sameTurn = h.all<TranscriptFinal>().where((t) => t.turnId == q.turnId).toList();
        expect(sameTurn.first.intent, UtteranceIntent.question);
        expect(sameTurn.last.intent, UtteranceIntent.answer, reason: 'the turn resumes and is answered');
        expect(sim.mode, SimulatorMode.auto);
        expect(h.ended, isTrue);
      });
    });

    test('repeat / slower / skip requests are honoured without keywords on the client', () {
      fakeAsync((a) {
        sim.mode = SimulatorMode.askSlower;
        final h = Harness(engine());
        h.engine.handle(const SessionStart(levelId: 'ga_1'));
        h.tick(a, const Duration(seconds: 20));
        expect(h.all<TranscriptFinal>().first.intent, UtteranceIntent.slower);
        final afterSlower = h.all<Speak>().where((s) => s.pace == Pace.slow).length;
        expect(afterSlower, greaterThanOrEqualTo(2));
        sim.mode = SimulatorMode.askSkip;
        h.tick(a, const Duration(seconds: 20));
        expect(h.all<TranscriptFinal>().any((t) => t.intent == UtteranceIntent.skip), isTrue);
        expect(h.all<ModelAnswer>(), isNotEmpty);
        h.engine.handle(const End());
        h.tick(a, const Duration(seconds: 1));
      });
    });

    test('low confidence triggers a read-back; confirming accepts the answer', () {
      fakeAsync((a) {
        sim.mode = SimulatorMode.lowConfidence;
        final h = Harness(engine());
        h.engine.handle(const SessionStart(levelId: 'ga_1'));
        h.tick(a, const Duration(seconds: 20));
        final rb = h.all<ReadbackRequest>().first;
        expect(rb.heardText, 'namaskaara');
        final turn = h.all<TranscriptFinal>().where((t) => t.turnId == rb.turnId).toList();
        expect(turn.map((t) => t.intent), [UtteranceIntent.answer, UtteranceIntent.confirm]);
        expect(h.all<Hint>(), isEmpty, reason: 'confirmed answer was correct');
        h.engine.handle(const End());
        h.tick(a, const Duration(seconds: 1));
      });
    });
  });

  group('pause, end and persistence', () {
    test('pause freezes the script and the silence clock; resume re-prompts', () {
      fakeAsync((a) {
        sim.mode = SimulatorMode.silence;
        final h = Harness(engine());
        h.engine.handle(const SessionStart(levelId: 'ga_1'));
        h.tick(a, const Duration(seconds: 2));
        final before = h.events.length;
        h.engine.handle(const Pause());
        h.tick(a, const Duration(seconds: 30));
        expect(h.events.length, before, reason: 'nothing emitted while paused');
        expect(h.all<Hint>(), isEmpty);
        h.engine.handle(const Resume());
        h.tick(a, const Duration(milliseconds: 500));
        expect(h.events.length, greaterThan(before));
        expect(h.all<Listening>().length, greaterThan(1));
        h.engine.handle(const End());
        h.tick(a, const Duration(seconds: 1));
        expect(h.ended, isTrue);
      });
    });

    test('ending early saves partial progress and an "ended early" report', () {
      fakeAsync((a) {
        sim.mode = SimulatorMode.alwaysCorrect;
        final h = Harness(engine());
        h.engine.handle(const SessionStart(levelId: 'ga_1'));
        h.tick(a, const Duration(seconds: 15));
        h.engine.handle(const End());
        h.tick(a, const Duration(seconds: 1));
        final ended = h.all<SessionEnded>().single;
        expect(ended.reportId, isNotNull);
        final report = store.report(ended.reportId!)!;
        expect(report.endedEarly, isTrue);
        expect(store.progress().isCompleted('ga_1'), isFalse);
      });
    });

    test('a finished level updates progress, vocabulary and reports', () {
      fakeAsync((a) {
        final h = runLevel(a, 'ga_1');
        final reportId = h.all<SessionEnded>().single.reportId!;
        final p = store.progress().of('ga_1')!;
        expect(p.completed, isTrue);
        expect(p.stepsCompleted, 4);
        expect(p.stars, greaterThan(0));
        expect(store.wordStats().keys,
            containsAll(['ga_namaskara', 'ga_elli', 'ga_hogi', 'ga_banni', 'ga_illi', 'ga_alli']));
        final r = store.report(reportId)!;
        expect(r.levelsCompleted, ['ga_1']);
        expect(r.turns, greaterThan(0));
        expect(r.seen, isFalse);
        expect(store.progress().streakDays, 1);
      });
    });

    test('single-word replay runs one learning step and reports it', () {
      fakeAsync((a) {
        sim.mode = SimulatorMode.alwaysCorrect;
        final h = Harness(engine());
        h.engine.handle(const SessionStart(wordReplayId: 'ga_balakke'));
        h.tick(a, const Duration(minutes: 5));
        expect(h.all<StepStarted>().single.totalSteps, 1);
        expect(h.all<LevelResult>(), isEmpty);
        final r = store.report(h.all<SessionEnded>().single.reportId!)!;
        expect(r.wordsPractised, ['ga_balakke']);
      });
    });
  });
}
