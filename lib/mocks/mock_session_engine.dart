import 'dart:async';
import 'dart:math';

import 'package:talker/talker.dart';
import 'package:uuid/uuid.dart';

import '../features/home/domain/content_models.dart';
import '../features/reports/domain/report_models.dart';
import '../features/session/domain/session_protocol.dart';
import 'answer_matcher.dart';
import 'answer_simulator.dart';
import 'bundled_content_source.dart';
import 'mock_backend_store.dart';
import 'tutor_lines.dart';

/// Timing knobs. [EngineTiming.realistic] feels like a call; tests use
/// [EngineTiming.instant] with fake_async.
class EngineTiming {
  const EngineTiming({
    this.thinkMin = const Duration(milliseconds: 300),
    this.thinkMax = const Duration(milliseconds: 1200),
    this.speechBase = const Duration(milliseconds: 350),
    this.speechPerChar = const Duration(milliseconds: 55),
    this.silenceHint = const Duration(seconds: 6),
    this.silenceGiveUp = const Duration(seconds: 12),
    this.tick = const Duration(milliseconds: 100),
  });

  static const realistic = EngineTiming();
  static const instant = EngineTiming(
    thinkMin: Duration.zero,
    thinkMax: Duration.zero,
    speechBase: Duration.zero,
    speechPerChar: Duration.zero,
  );

  final Duration thinkMin, thinkMax, speechBase, speechPerChar;
  final Duration silenceHint, silenceGiveUp, tick;
}

/// Never-stuck limits.
class EngineRules {
  static const maxTriesPerTurn = 3; // hint after 2nd, model answer after 3rd
  static const maxRoleplayTriesPerTurn = 2; // in-character re-prompt once
  static const maxRoleplayRetries = 2; // then forced pass at 1 star
  static const readbackBelow = 0.6;
  static const maxRevisionItems = 3;
}

class _Cancelled implements Exception {}

sealed class _ListenOutcome {}

class _Heard extends _ListenOutcome {
  _Heard(this.utterance);
  final SimulatedUtterance utterance;
}

class _SilenceHint extends _ListenOutcome {}

class _SilenceTimeout extends _ListenOutcome {}

class _SilenceClock {
  Duration elapsed = Duration.zero;
  bool hintGiven = false;
}

class _TurnOutcome {
  _TurnOutcome({required this.correct, required this.attempts, this.skipped = false});
  final bool correct;
  final int attempts;
  final bool skipped;

  /// 1.0 first try … 0 when the model answer was needed.
  double get score => !correct ? 0 : switch (attempts) { 1 => 1.0, 2 => 0.75, _ => 0.4 };
}

class _StepOutcome {
  _StepOutcome(this.turns, {this.roleplay = false, this.roleplayRetries = 0, this.forcedPass = false});
  final List<_TurnOutcome> turns;
  final bool roleplay;
  final int roleplayRetries;
  final bool forcedPass;

  /// A role-play step is correct when its final run passed; earlier failed
  /// runs were already reported.
  bool get correct => roleplay ? !forcedPass : turns.every((t) => t.correct);
  int get attempts => turns.fold(0, (a, t) => a + t.attempts);
}

/// Plays a level as a timed script of [ServerEvent]s, reacting to
/// [ClientEvent]s exactly like the real backend will over WebSocket.
class MockSessionEngine {
  MockSessionEngine({
    required this.sessionId,
    required this.language,
    required BundledContentSource content,
    required MockBackendStore store,
    required AnswerSimulator simulator,
    Talker? talker,
    this.timing = EngineTiming.realistic,
    Random? random,
  })  : _content = content,
        _store = store,
        _sim = simulator,
        _talker = talker,
        _random = random ?? Random();

  final String sessionId;
  final String language;
  final EngineTiming timing;
  final BundledContentSource _content;
  final MockBackendStore _store;
  final AnswerSimulator _sim;
  final Talker? _talker;
  final Random _random;

  final _matcher = const AnswerMatcher();
  final _classifier = const MockIntentClassifier();
  final _out = StreamController<ServerEvent>();

  late ContentPack _pack;
  late TutorLines _lines;
  late String _targetLocale;

  bool _started = false;
  bool _paused = false;
  bool _cancelled = false;
  bool _closed = false;
  Completer<void>? _resume;
  Completer<UserAudio>? _pendingAudio;
  String? _listeningTurn;
  int _turnCounter = 0;

  /// Auto mode makes exactly one mistake per lesson. In a level with a
  /// role-play surprise, the surprise is that mistake.
  bool _demoMistakeUsed = false;

  // Session bookkeeping for the report and revision.
  late DateTime _startedAt;
  final _taught = <String>[];
  final _missed = <String>[];
  final _practised = <String>{};
  final _allTurns = <_TurnOutcome>[];
  int _stepsCompleted = 0;
  int _totalSteps = 0;
  Level? _level;
  Item? _replayItem;
  int? _stars;
  bool _forcedPass = false;
  bool _levelPassed = false;

  Stream<ServerEvent> get events => _out.stream;

  void handle(ClientEvent e) {
    switch (e) {
      case SessionStart():
        if (_started) return;
        _started = true;
        unawaited(_run(e));
      case UserAudio():
        final pending = _pendingAudio;
        if (pending != null && !pending.isCompleted && e.turnId == _listeningTurn) {
          pending.complete(e);
        } else {
          _log('ignoring stale audio for ${e.turnId}');
        }
      case Pause():
        _paused = true;
        _resume ??= Completer<void>();
      case Resume():
        _paused = false;
        _resume?.complete();
        _resume = null;
      case End():
        _cancelled = true;
        _resume?.complete();
        _resume = null;
    }
  }

  Future<void> dispose() async {
    _cancelled = true;
    _resume?.complete();
    _resume = null;
  }

  // ---------------------------------------------------------------------------
  // Script
  // ---------------------------------------------------------------------------

  Future<void> _run(SessionStart start) async {
    _startedAt = _store.now();
    _lines = TutorLines(start.explanationLanguage, random: _random);
    try {
      _pack = await _content.pack(language);
      final catalog = await _content.languages();
      _targetLocale =
          catalog.learningLanguages.firstWhere((l) => l.code == language).ttsLocale;
      if (start.levelId != null) {
        final level = _pack.level(start.levelId!);
        if (level == null) throw StateError('Unknown level ${start.levelId}');
        await _runLevel(level);
      } else {
        final item = _pack.item(start.wordReplayId!);
        if (item == null) throw StateError('Unknown word ${start.wordReplayId}');
        await _runReplay(item);
      }
    } on _Cancelled {
      _log('session ended by user');
    } catch (e, st) {
      _talker?.handle(e, st, 'mock engine failure');
      _emitFinal(ErrorEvent(code: 'engine_error', message: '$e', recoverable: false));
    } finally {
      await _finish();
    }
  }

  Future<void> _runLevel(Level level) async {
    _level = level;
    _totalSteps = level.totalSteps;
    _demoMistakeUsed = level.roleplay?.surprise != null;
    final prior = _store.progress().of(level.id);
    final start = (prior == null || prior.completed) ? 0 : prior.stepsCompleted.clamp(0, _totalSteps - 1);
    _stepsCompleted = start;

    _emit(const ModeChanged(SessionMode.tutor));
    await _say(start == 0 ? _lines.greet(level.title) : _lines.welcomeBack(level.title));

    _StepOutcome? roleplay;
    for (var i = start; i < level.steps.length; i++) {
      final step = level.steps[i];
      _emit(StepStarted(stepIndex: i, totalSteps: _totalSteps, stepType: step.type));
      final outcome = switch (step.type) {
        StepType.learning => await _learningStep(step.itemIds),
        StepType.revision => await _revisionStep(level, i),
        StepType.roleplay => await _roleplayStep(level, i),
      };
      if (step.type == StepType.roleplay) roleplay = outcome;
      _emit(StepCompleted(
        stepIndex: i,
        correct: outcome.correct,
        attempts: outcome.attempts,
        stepType: step.type,
      ));
      _stepsCompleted = i + 1;
      await _store.recordLevelProgress(
        levelId: level.id,
        stepsCompleted: _stepsCompleted,
        totalSteps: _totalSteps,
        completed: false,
        stars: 0,
      );
    }

    _forcedPass = roleplay?.forcedPass ?? false;
    _stars = _computeStars(roleplay);
    _levelPassed = true;
    _emit(LevelResult(
      passed: true,
      stars: _stars!,
      forcedPass: _forcedPass,
      weakItemIds: _missed.toSet().toList(),
    ));
    await _say(_lines.levelDone(_stars!));
  }

  int _computeStars(_StepOutcome? roleplay) {
    if (roleplay != null && roleplay.forcedPass) return 1;
    final scores = _allTurns.map((t) => t.score).toList();
    final avg = scores.isEmpty ? 1.0 : scores.reduce((a, b) => a + b) / scores.length;
    var stars = avg >= 0.75 ? 3 : avg >= 0.5 ? 2 : 1;
    if (roleplay != null) stars = min(stars, max(1, 3 - roleplay.roleplayRetries));
    return stars;
  }

  Future<void> _runReplay(Item item) async {
    _replayItem = item;
    _totalSteps = 1;
    _emit(const ModeChanged(SessionMode.tutor));
    _emit(const StepStarted(stepIndex: 0, totalSteps: 1, stepType: StepType.learning));
    final outcome = await _learningStep([item.id]);
    _emit(StepCompleted(stepIndex: 0, correct: outcome.correct, attempts: outcome.attempts));
    _stepsCompleted = 1;
    await _say(_lines.replayDone());
  }

  // ---- learning --------------------------------------------------------------

  Future<_StepOutcome> _learningStep(List<String> itemIds) async {
    final items = [for (final id in itemIds) ?_pack.item(id)];
    final turns = <_TurnOutcome>[];
    await _say(_lines.newWords(items.length));
    for (final item in items) {
      _taught.add(item.id);
      await _say(_lines.introduce(item.meaningIn(_lines.lang)));
      await _sayTarget(item, pace: Pace.slow);
      await _sayTarget(item);
      await _say(_lines.yourTurn(item.transliteration));
      turns.add(await _tutorTurn(item, prompt: _targetSpeak(item)));
    }
    await _say(_lines.testIntro());
    for (final item in [...items]..shuffle(_random)) {
      final q = _lines.howDoYouSay(item.meaningIn(_lines.lang));
      await _say(q);
      final demo = !_demoMistakeUsed;
      _demoMistakeUsed = true;
      turns.add(await _tutorTurn(item, prompt: _tutorSpeak(q), demoMistake: demo));
    }
    return _StepOutcome(turns);
  }

  // ---- revision --------------------------------------------------------------

  Future<_StepOutcome> _revisionStep(Level level, int stepIndex) async {
    final picks = revisionCandidates(level, stepIndex);
    final turns = <_TurnOutcome>[];
    await _say(_lines.revisionIntro());
    for (final item in picks) {
      final q = _lines.howDoYouSay(item.meaningIn(_lines.lang));
      await _say(q);
      turns.add(await _tutorTurn(item, prompt: _tutorSpeak(q)));
    }
    return _StepOutcome(turns);
  }

  /// Missed this session first, then "expired" words, then earlier items of
  /// this level.
  List<Item> revisionCandidates(Level level, int stepIndex) {
    final ids = <String>[..._missed];
    if (ids.isEmpty) {
      final now = _store.now();
      const model = ComprehensionModel();
      for (final s in _store.wordStats().values) {
        if (model.evaluate(s, now).expired) ids.add(s.itemId);
      }
    }
    if (ids.isEmpty) {
      ids.addAll([
        for (final st in level.steps.take(stepIndex))
          if (st.type == StepType.learning) ...st.itemIds,
      ]..shuffle(_random));
    }
    return [for (final id in ids.toSet()) ?_pack.item(id)].take(EngineRules.maxRevisionItems).toList();
  }

  // ---- role-play -------------------------------------------------------------

  Future<_StepOutcome> _roleplayStep(Level level, int stepIndex) async {
    final rp = level.roleplay;
    if (rp == null) return _StepOutcome(const []);
    final script = [...rp.turns];
    if (rp.surprise != null) {
      script.insert(rp.surpriseAfter.clamp(0, script.length), rp.surprise!);
    }
    final turns = <_TurnOutcome>[];
    await _say(_lines.roleplayIntro(rp.scene, rp.characterName, rp.characterRole.toLowerCase()));

    for (var run = 0; run <= EngineRules.maxRoleplayRetries; run++) {
      if (run > 0) {
        _emit(StepStarted(stepIndex: stepIndex, totalSteps: _totalSteps, stepType: StepType.roleplay));
      }
      _emit(ModeChanged(SessionMode.roleplay, characterName: rp.characterName, characterRole: rp.characterRole));
      RoleplayTurn? failedAt;
      var runAttempts = 0;
      for (final t in script) {
        final hard = run == 0 && identical(t, rp.surprise);
        final outcome = await _roleplayTurn(rp, t, hard: hard);
        turns.add(outcome);
        _allTurns.add(outcome);
        runAttempts += outcome.attempts;
        if (!outcome.correct) {
          failedAt = t;
          break;
        }
      }
      _emit(const ModeChanged(SessionMode.tutor));
      if (failedAt == null) {
        await _say(_lines.roleplayPassed(rp.characterName));
        return _StepOutcome(turns, roleplay: true, roleplayRetries: run);
      }
      if (run < EngineRules.maxRoleplayRetries) {
        _emit(StepCompleted(
          stepIndex: stepIndex,
          correct: false,
          attempts: runAttempts,
          stepType: StepType.roleplay,
        ));
        await _say(_lines.roleplayRetry(failedAt.goal.toLowerCase(), _canonical(failedAt)));
      }
    }
    await _say(_lines.forcedPass());
    return _StepOutcome(turns, roleplay: true, roleplayRetries: EngineRules.maxRoleplayRetries, forcedPass: true);
  }

  String _canonical(RoleplayTurn t) {
    final item = t.expectedItemIds.map(_pack.item).nonNulls.firstOrNull;
    return item?.transliteration ?? (t.accept.isEmpty ? '' : t.accept.first);
  }

  Speak _characterSpeak(Line l, {Pace pace = Pace.normal}) => Speak(
        text: l.script,
        transliteration: l.transliteration,
        translation: l.translation,
        audioRef: l.audioRef,
        voice: Voice.character,
        language: _targetLocale,
        pace: pace,
      );

  Future<_TurnOutcome> _roleplayTurn(Roleplay rp, RoleplayTurn t, {required bool hard}) async {
    final line = _characterSpeak(t.line);
    await _speak(line, Speaker.character);
    final turnId = _nextTurnId();
    final clock = _SilenceClock();
    final accepted = [
      ...t.accept,
      for (final id in t.expectedItemIds) ..._acceptedFor(_pack.item(id)),
    ];
    final expected = _canonical(t);
    var attempt = 1;
    while (true) {
      final outcome = await _listen(
        turnId,
        clock,
        line,
        () => SimRequest(
          kind: SimKind.answer,
          expected: expected,
          attempt: attempt,
          hard: hard,
          distractors: _distractors(accepted),
          askAbout: _askAbout(),
        ),
      );
      switch (outcome) {
        case _SilenceHint():
          _emit(Hint(t.goal, reason: HintReason.silence));
          await _speak(_characterSpeak(rp.reprompt), Speaker.character);
          continue;
        case _SilenceTimeout():
          return _TurnOutcome(correct: false, attempts: attempt);
        case _Heard(:final utterance):
          final c = await _hear(turnId, utterance);
          switch (c.intent) {
            case UtteranceIntent.question:
              await _answerQuestion(c.subject, aside: true);
              await _speak(line, Speaker.character);
              continue;
            case UtteranceIntent.repeat:
            case UtteranceIntent.slower:
              await _speak(
                _characterSpeak(t.line, pace: c.intent == UtteranceIntent.slower ? Pace.slow : Pace.normal),
                Speaker.character,
              );
              continue;
            case UtteranceIntent.skip:
              await _say(_lines.aside(_lines.noSkipInRoleplay()));
              continue;
            default:
          }
          if (utterance.confidence < EngineRules.readbackBelow &&
              !await _readback(turnId, utterance.text, clock)) {
            await _say(_lines.sayAgain());
            continue;
          }
          await _think();
          if (_matcher.match(utterance.text, accepted) == MatchResult.correct) {
            for (final id in t.expectedItemIds) {
              await _store.recordPractice(id, correct: true, ownSentence: true);
              _practised.add(id);
            }
            return _TurnOutcome(correct: true, attempts: attempt);
          }
          if (attempt >= EngineRules.maxRoleplayTriesPerTurn) {
            for (final id in t.expectedItemIds) {
              await _store.recordPractice(id, correct: false, ownSentence: true);
              _practised.add(id);
              _missed.add(id);
            }
            return _TurnOutcome(correct: false, attempts: attempt);
          }
          attempt++;
          await _speak(_characterSpeak(rp.reprompt), Speaker.character);
      }
    }
  }

  // ---- tutor turn (max 3 tries) ---------------------------------------------

  Future<_TurnOutcome> _tutorTurn(Item item, {required Speak prompt, bool demoMistake = false}) async {
    final turnId = _nextTurnId();
    final clock = _SilenceClock();
    final accepted = _acceptedFor(item);
    var attempt = 1;

    Future<_TurnOutcome> done(bool correct, {bool skipped = false}) async {
      final o = _TurnOutcome(correct: correct, attempts: attempt, skipped: skipped);
      _allTurns.add(o);
      _practised.add(item.id);
      if (!correct || attempt > 1) _missed.add(item.id);
      await _store.recordPractice(item.id, correct: correct && attempt == 1);
      return o;
    }

    while (true) {
      final outcome = await _listen(
        turnId,
        clock,
        prompt,
        () => SimRequest(
          kind: SimKind.answer,
          expected: item.transliteration,
          attempt: attempt,
          demoMistake: demoMistake,
          distractors: _distractors(accepted),
          askAbout: _askAbout(),
        ),
      );
      switch (outcome) {
        case _SilenceHint():
          final h = _hintFor(item);
          _emit(Hint(h, reason: HintReason.silence));
          await _say(_lines.silenceNudge(h));
          continue;
        case _SilenceTimeout():
          _emit(ModelAnswer(item.transliteration));
          await _say(_lines.modelAnswer(item.transliteration));
          await _sayTarget(item);
          return done(false);
        case _Heard(:final utterance):
          final c = await _hear(turnId, utterance);
          switch (c.intent) {
            case UtteranceIntent.question:
              await _answerQuestion(c.subject);
              await _say(_lines.backToIt());
              await _speak(prompt, _speakerOf(prompt));
              continue;
            case UtteranceIntent.repeat:
              await _say(_lines.repeating());
              await _speak(prompt, _speakerOf(prompt));
              continue;
            case UtteranceIntent.slower:
              await _say(_lines.slower());
              await _sayTarget(item, pace: Pace.slow);
              continue;
            case UtteranceIntent.skip:
              _emit(ModelAnswer(item.transliteration));
              await _say(_lines.skipping(item.transliteration));
              return done(false, skipped: true);
            default:
          }
          if (utterance.confidence < EngineRules.readbackBelow &&
              !await _readback(turnId, utterance.text, clock)) {
            await _say(_lines.sayAgain());
            continue;
          }
          await _think();
          final result = _matcher.match(utterance.text, accepted);
          if (result == MatchResult.correct) {
            await _say(_lines.praise());
            return done(true);
          }
          if (attempt == 1) {
            await _say(result == MatchResult.partial ? _lines.almost(utterance.text) : _lines.notQuite());
          } else if (attempt == 2) {
            final h = _hintFor(item);
            _emit(Hint(h));
            await _say(_lines.hint(h));
          } else {
            _emit(ModelAnswer(item.transliteration));
            await _say(_lines.modelAnswer(item.transliteration));
            await _sayTarget(item);
            return done(false);
          }
          attempt++;
      }
    }
  }

  /// Emits the transcript + caption and classifies the utterance.
  Future<ClassifiedUtterance> _hear(String turnId, SimulatedUtterance u) async {
    final c = _classifier.classify(u.text);
    _emit(TranscriptFinal(turnId: turnId, text: u.text, confidence: u.confidence, intent: c.intent));
    _emit(Caption(speaker: Speaker.user, script: u.text));
    return c;
  }

  Future<bool> _readback(String turnId, String heard, _SilenceClock clock) async {
    _emit(ReadbackRequest(turnId: turnId, heardText: heard));
    final q = _lines.readback(heard);
    await _say(q);
    final outcome = await _listen(turnId, clock, _tutorSpeak(q), () => const SimRequest(kind: SimKind.readbackConfirm));
    if (outcome is! _Heard) return false;
    final c = _classifier.classify(outcome.utterance.text, expectingConfirmation: true);
    _emit(TranscriptFinal(
      turnId: turnId,
      text: outcome.utterance.text,
      confidence: outcome.utterance.confidence,
      intent: c.intent,
    ));
    _emit(Caption(speaker: Speaker.user, script: outcome.utterance.text));
    return c.intent == UtteranceIntent.confirm;
  }

  Future<void> _answerQuestion(String? subject, {bool aside = false}) async {
    await _think();
    final item = subject == null ? null : _lookup(subject);
    final text = item == null
        ? _lines.unknownWord()
        : _lines.explain(item.transliteration, item.meaningIn(_lines.lang), item.glossary);
    await _say(aside ? _lines.aside(text) : text);
  }

  Item? _lookup(String subject) {
    final s = AnswerMatcher.normalize(subject);
    if (s.isEmpty) return null;
    final candidates = [
      ..._taught.map(_pack.item).nonNulls,
      ..._pack.items,
    ];
    for (final i in candidates) {
      final forms = [i.transliteration, ...i.accept].map(AnswerMatcher.normalize);
      if (forms.contains(s) || i.script == subject.trim()) return i;
    }
    for (final i in candidates) {
      if (AnswerMatcher.normalize(i.transliteration).contains(s)) return i;
    }
    return null;
  }

  // ---------------------------------------------------------------------------
  // Listening, speaking and timing primitives
  // ---------------------------------------------------------------------------

  /// Waits for the learner. Silent audio (the client's endpointer fired with
  /// no speech) keeps the turn open; the silence clock keeps running across
  /// it and only stops while paused.
  Future<_ListenOutcome> _listen(
    String turnId,
    _SilenceClock clock,
    Speak prompt,
    SimRequest Function() request,
  ) async {
    _emit(Listening(turnId));
    _listeningTurn = turnId;
    var pending = _pendingAudio = Completer<UserAudio>();
    try {
      while (true) {
        _checkCancel();
        if (_paused) {
          await _waitResume();
          await _say(_lines.resumed());
          await _speak(prompt, _speakerOf(prompt));
          _emit(Listening(turnId));
          _listeningTurn = turnId;
          pending = _pendingAudio = Completer<UserAudio>();
          continue;
        }
        if (pending.isCompleted) {
          final u = _sim.respond(request());
          _log('simulated answer $u');
          if (!u.isSilent) return _Heard(u);
          _emit(Listening(turnId));
          pending = _pendingAudio = Completer<UserAudio>();
          continue;
        }
        if (!clock.hintGiven && clock.elapsed >= timing.silenceHint) {
          clock.hintGiven = true;
          return _SilenceHint();
        }
        if (clock.elapsed >= timing.silenceGiveUp) return _SilenceTimeout();
        await Future<void>.delayed(timing.tick);
        if (!_paused) clock.elapsed += timing.tick;
      }
    } finally {
      _listeningTurn = null;
      _pendingAudio = null;
    }
  }

  Speaker _speakerOf(Speak s) => s.voice == Voice.character ? Speaker.character : Speaker.tutor;

  Speak _tutorSpeak(String text) =>
      Speak(text: text, voice: Voice.tutor, language: _lines.locale);

  Speak _targetSpeak(Item item, {Pace pace = Pace.normal}) => Speak(
        lineId: item.id,
        text: item.script,
        transliteration: item.transliteration,
        translation: item.meaningIn(_lines.lang),
        audioRef: item.audioRef,
        voice: Voice.tutor,
        language: _targetLocale,
        pace: pace,
      );

  Future<void> _say(String text) => _speak(_tutorSpeak(text), Speaker.tutor);

  Future<void> _sayTarget(Item item, {Pace pace = Pace.normal}) =>
      _speak(_targetSpeak(item, pace: pace), Speaker.tutor);

  Future<void> _speak(Speak s, Speaker speaker) async {
    _emit(Caption(
      speaker: speaker,
      script: s.text,
      transliteration: s.transliteration,
      translation: s.translation,
    ));
    _emit(s);
    var d = timing.speechBase + timing.speechPerChar * s.text.length;
    if (s.pace == Pace.slow) d = d * 1.6;
    await _sleep(d);
  }

  Future<void> _think() {
    final span = timing.thinkMax - timing.thinkMin;
    final extra = span.inMilliseconds <= 0 ? 0 : _random.nextInt(span.inMilliseconds);
    return _sleep(timing.thinkMin + Duration(milliseconds: extra));
  }

  /// Sleeps for [d] of *unpaused* time.
  Future<void> _sleep(Duration d) async {
    var remaining = d;
    while (remaining > Duration.zero) {
      _checkCancel();
      if (_paused) {
        await _waitResume();
        continue;
      }
      final step = remaining < timing.tick ? remaining : timing.tick;
      await Future<void>.delayed(step);
      remaining -= step;
    }
    _checkCancel();
    if (_paused) await _waitResume();
  }

  Future<void> _waitResume() async {
    while (_paused && !_cancelled) {
      await (_resume ??= Completer<void>()).future;
    }
    _checkCancel();
  }

  void _checkCancel() {
    if (_cancelled) throw _Cancelled();
  }

  void _emit(ServerEvent e) {
    _checkCancel();
    if (!_closed) _out.add(e);
  }

  void _emitFinal(ServerEvent e) {
    if (!_closed) _out.add(e);
  }

  String _nextTurnId() => 't${++_turnCounter}';

  List<String> _acceptedFor(Item? item) =>
      item == null ? const [] : [item.transliteration, ...item.accept];

  /// Plausible wrong answers: other taught words that don't match.
  List<String> _distractors(List<String> accepted) {
    final pool = (_taught.isEmpty ? _pack.items.map((i) => i.id) : _taught)
        .map(_pack.item)
        .nonNulls
        .map((i) => i.transliteration)
        .toSet();
    return [
      for (final p in pool)
        if (_matcher.match(p, accepted) != MatchResult.correct) p,
    ];
  }

  String? _askAbout() =>
      _taught.isEmpty ? null : _pack.item(_taught[_random.nextInt(_taught.length)])?.transliteration;

  String _hintFor(Item item) {
    if (item.hint != null && item.hint!.isNotEmpty) return item.hint!;
    final t = item.transliteration;
    return 'It starts with "${t.substring(0, min(3, t.length))}…"';
  }

  void _log(String msg) => _talker?.debug('[mock-engine] $msg');

  // ---------------------------------------------------------------------------
  // Finalisation: persist like the server would, then report.
  // ---------------------------------------------------------------------------

  Future<void> _finish() async {
    String? reportId;
    try {
      final level = _level;
      if (level != null) {
        await _store.recordLevelProgress(
          levelId: level.id,
          stepsCompleted: _stepsCompleted,
          totalSteps: _totalSteps,
          completed: _levelPassed,
          stars: _stars ?? 0,
        );
      }
      if (_allTurns.isNotEmpty || _practised.isNotEmpty) {
        await _store.markActiveToday();
        reportId = const Uuid().v4();
        final turns = _allTurns.length;
        await _store.putReport(SessionReport(
          id: reportId,
          sessionId: sessionId,
          kind: level != null ? ReportKind.level : ReportKind.wordReplay,
          title: level != null
              ? '${_pack.unit(level.unitId)?.title ?? ''} · Level ${level.number}: ${level.title}'
              : 'Word replay: ${_replayItem?.transliteration ?? ''}',
          levelId: level?.id,
          startedAt: _startedAt,
          endedAt: _store.now(),
          levelsCompleted: [if (_levelPassed && level != null) level.id],
          stepsCompleted: _stepsCompleted,
          totalSteps: _totalSteps,
          turns: turns,
          correctFirstTry: _allTurns.where((t) => t.correct && t.attempts == 1).length,
          correctTotal: _allTurns.where((t) => t.correct).length,
          wordsPractised: _practised.toList(),
          weakItemIds: _missed.toSet().toList(),
          stars: _stars,
          passed: level == null ? null : _levelPassed,
          forcedPass: _forcedPass,
          endedEarly: _cancelled,
        ));
      } else {
        await _store.flush();
      }
    } catch (e, st) {
      _talker?.handle(e, st, 'mock engine finalisation failed');
    }
    _emitFinal(SessionEnded(reportId));
    _closed = true;
    await _out.close();
  }
}
