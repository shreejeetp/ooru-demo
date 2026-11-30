import 'dart:async';
import 'dart:typed_data';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talker/talker.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/analytics/analytics_service.dart';
import '../../../../core/audio/audio_service.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/identity/identity_repository.dart';
import '../../../../core/logging/log_context.dart';
import '../../../onboarding/data/preferences_repository.dart';
import '../../data/session_gateway.dart';
import '../../domain/session_protocol.dart';

part 'session_event.dart';
part 'session_state.dart';

class SessionConfig {
  const SessionConfig({
    this.endpointAfter = const Duration(milliseconds: 1600),
    this.requireMic = false,
    this.endTimeout = const Duration(seconds: 4),
    this.maxCaptions = 80,
  });

  /// Client-side end-of-utterance: recording stops after this long unless
  /// the learner taps the mic first. (The real backend may add server VAD.)
  final Duration endpointAfter;

  /// When false (mock mode) the call continues without a mic: the simulator
  /// supplies the words. When true, denial blocks the call.
  final bool requireMic;

  /// How long to wait for SessionEnded after End before closing anyway.
  final Duration endTimeout;
  final int maxCaptions;
}

/// Runs one live call: consumes [ServerEvent]s, plays speech, records turns
/// and reports progress. Talks only to interfaces.
class SessionBloc extends Bloc<SessionEvent, SessionState> {
  SessionBloc({
    required SessionGateway gateway,
    required AudioService audio,
    required AnalyticsService analytics,
    required IdentityRepository identity,
    required PreferencesRepository prefs,
    required LogContext logContext,
    required Talker talker,
    this.config = const SessionConfig(),
    DateTime Function()? clock,
  })  : _gateway = gateway,
        _audio = audio,
        _analytics = analytics,
        _identity = identity,
        _prefs = prefs,
        _log = logContext,
        _talker = talker,
        _now = clock ?? DateTime.now,
        super(const SessionState()) {
    on<SessionStarted>(_onStarted, transformer: droppable());
    on<_ServerEventReceived>(_onServerEvent, transformer: sequential());
    on<_UtteranceEnded>(_onUtteranceEnded, transformer: sequential());
    on<SessionMicTapped>(_onMicTapped);
    on<SessionPauseRequested>(_onPause);
    on<SessionResumeRequested>(_onResume);
    on<SessionEndRequested>(_onEnd, transformer: droppable());
    on<SessionMicPermissionRetried>(_onPermissionRetry);
    on<_MicLevelChanged>((e, emit) => emit(state.copyWith(micLevel: e.level)));
    on<_ConnectionLost>(_onConnectionLost);
  }

  final SessionConfig config;
  final SessionGateway _gateway;
  final AudioService _audio;
  final AnalyticsService _analytics;
  final IdentityRepository _identity;
  final PreferencesRepository _prefs;
  final LogContext _log;
  final Talker _talker;
  final DateTime Function() _now;

  SessionConnection? _conn;
  StreamSubscription<ServerEvent>? _sub;
  StreamSubscription<double>? _levelSub;
  Timer? _endpointTimer;
  Timer? _endTimer;
  Completer<void>? _resumeGate;
  bool _micAllowed = false;
  int _captionSeq = 0;
  int _queued = 0;
  bool _streamDone = false;
  DateTime? _startedAt;

  // Per-turn analytics.
  String? _turnId;
  int _tries = 0;
  DateTime? _audioSentAt;
  final _latencies = <int>[];

  // ---------------------------------------------------------------------------
  // Lifecycle
  // ---------------------------------------------------------------------------

  Future<void> _onStarted(SessionStarted e, Emitter<SessionState> emit) async {
    if (state.status != SessionStatus.initial) return;
    final sessionId = const Uuid().v4();
    emit(state.copyWith(status: SessionStatus.connecting, target: e.target, sessionId: sessionId));
    try {
      _log.userId ??= await _identity.getOrCreateUserId();
      _log.startSession(sessionId);
      _talker.info('session starting ${e.target.levelId ?? 'word:${e.target.wordId}'}');

      _micAllowed = await _audio.ensureMicPermission();
      if (!_micAllowed) {
        _talker.warning('microphone permission denied');
        emit(state.copyWith(micPermissionDenied: true));
        if (config.requireMic) {
          emit(state.copyWith(status: SessionStatus.failed, failure: 'mic_permission'));
          return;
        }
      }
      _levelSub = _audio.inputLevel.listen((l) => add(_MicLevelChanged(l)));

      final lang = _prefs.current.learningLanguage ?? 'kn';
      final conn = _conn = await _gateway.connect(
        sessionId: sessionId,
        userId: _log.userId!,
        language: lang,
      );
      _sub = conn.events.listen(
        (ev) {
          _queued++;
          add(_ServerEventReceived(ev));
        },
        onError: (Object err, StackTrace st) {
          _talker.handle(err, st, 'session stream error');
          add(_ConnectionLost('$err'));
        },
        onDone: () {
          _streamDone = true;
          _checkStreamClosed();
        },
      );
      conn.send(SessionStart(
        levelId: e.target.levelId,
        wordReplayId: e.target.wordId,
        explanationLanguage: _prefs.current.explanationLanguage,
      ));
      _startedAt = _now();
      emit(state.copyWith(status: SessionStatus.active));
      await _analytics.track(AnalyticsEvent.sessionStarted, {
        'session_id': sessionId,
        'target': e.target.isReplay ? 'word_replay' : 'level',
        if (e.target.levelId != null) 'level_id': e.target.levelId!,
        if (e.target.wordId != null) 'item_id': e.target.wordId!,
        'mic_allowed': _micAllowed,
      });
      if (e.target.isReplay) {
        await _analytics.track(AnalyticsEvent.wordReplayed, {'item_id': e.target.wordId!});
      }
    } catch (err, st) {
      _talker.handle(err, st, 'session failed to start');
      await _analytics.track(AnalyticsEvent.providerError, {'stage': 'connect', 'error': err.runtimeType.toString()});
      emit(state.copyWith(status: SessionStatus.failed, failure: Failure.from(err).message));
    }
  }

  Future<void> _onPermissionRetry(SessionMicPermissionRetried e, Emitter<SessionState> emit) async {
    _micAllowed = await _audio.ensureMicPermission();
    emit(state.copyWith(micPermissionDenied: !_micAllowed));
    final target = state.target;
    if (_micAllowed && target != null && state.status == SessionStatus.failed && state.failure == 'mic_permission') {
      emit(const SessionState());
      add(SessionStarted(target));
    }
  }

  // ---------------------------------------------------------------------------
  // Server events — processed strictly in order. Speak awaits playback, so a
  // following Listening never starts recording while the app is talking.
  // ---------------------------------------------------------------------------

  /// Stream closure is only an error if it happens before SessionEnded has
  /// been processed, so it is evaluated once the event queue has drained.
  void _checkStreamClosed() {
    if (_streamDone && _queued == 0 && !isClosed && state.status != SessionStatus.ended) {
      add(const _ConnectionLost('Connection closed'));
    }
  }

  Future<void> _onServerEvent(_ServerEventReceived e, Emitter<SessionState> emit) async {
    try {
      await _handleServerEvent(e, emit);
    } finally {
      _queued--;
      _checkStreamClosed();
    }
  }

  Future<void> _handleServerEvent(_ServerEventReceived e, Emitter<SessionState> emit) async {
    while (_resumeGate != null && state.status == SessionStatus.paused) {
      await _resumeGate!.future;
    }
    if (state.status == SessionStatus.ended) return;
    final ev = e.event;
    switch (ev) {
      case ModeChanged():
        emit(state.copyWith(
          mode: ev.mode,
          characterName: () => ev.characterName,
          characterRole: () => ev.characterRole,
        ));
      case Caption():
        final entry = CaptionEntry(
          id: ++_captionSeq,
          speaker: ev.speaker,
          script: ev.script,
          transliteration: ev.transliteration,
          translation: ev.translation,
        );
        final list = [...state.captions, entry];
        emit(state.copyWith(
          captions: list.length > config.maxCaptions ? list.sublist(list.length - config.maxCaptions) : list,
        ));
      case Speak():
        await _stopListening();
        if (state.status == SessionStatus.ending) return;
        emit(state.copyWith(mic: MicState.speaking));
        await _audio.speak(SpeechRequest(
          text: ev.text,
          voice: ev.voice == Voice.character ? SpeechVoice.character : SpeechVoice.tutor,
          audioRef: ev.audioRef,
          language: ev.language,
          pace: ev.pace == Pace.slow ? SpeechPace.slow : SpeechPace.normal,
        ));
        if (state.mic == MicState.speaking) emit(state.copyWith(mic: MicState.idle));
      case Listening():
        if (ev.turnId != _turnId) {
          await _completeTurn();
          _turnId = ev.turnId;
          emit(state.copyWith(readbackText: () => null, hint: () => null, modelAnswer: () => null));
        }
        _log.turnId = ev.turnId;
        if (state.status != SessionStatus.active) return;
        emit(state.copyWith(mic: MicState.listening, turnId: ev.turnId, micLevel: 0));
        await _startListening(ev.turnId);
      case TranscriptFinal():
        _recordLatency();
        emit(state.copyWith(mic: MicState.thinking));
        if (ev.intent == UtteranceIntent.question) {
          await _analytics.track(AnalyticsEvent.userQuestionAsked, {'turn_id': ev.turnId});
        }
      case ReadbackRequest():
        emit(state.copyWith(readbackText: () => ev.heardText));
        await _analytics.track(AnalyticsEvent.readbackTriggered, {'turn_id': ev.turnId});
      case Hint():
        emit(state.copyWith(hint: () => ev.text));
        if (ev.reason == HintReason.silence) {
          await _analytics.track(AnalyticsEvent.silenceHintGiven, {'turn_id': _turnId ?? ''});
        }
      case ModelAnswer():
        emit(state.copyWith(modelAnswer: () => ev.text));
      case StepStarted():
        emit(state.copyWith(
          stepIndex: ev.stepIndex,
          totalSteps: ev.totalSteps,
          stepType: ev.stepType,
          completedSteps: ev.stepIndex < state.completedSteps ? null : ev.stepIndex,
          hint: () => null,
          modelAnswer: () => null,
        ));
      case StepCompleted():
        await _completeTurn();
        final failedRoleplay = ev.stepType == StepType.roleplay && !ev.correct;
        if (!failedRoleplay) emit(state.copyWith(completedSteps: ev.stepIndex + 1));
        await _analytics.track(AnalyticsEvent.stepCompleted, {
          'step_index': ev.stepIndex,
          'type': ev.stepType.name,
          'correct': ev.correct,
          'attempts': ev.attempts,
        });
        if (failedRoleplay) {
          await _analytics.track(AnalyticsEvent.roleplayFailed, {'step_index': ev.stepIndex});
        }
      case LevelResult():
        emit(state.copyWith(result: ev, completedSteps: state.totalSteps));
        await _analytics.track(
          ev.forcedPass ? AnalyticsEvent.forcePassed : AnalyticsEvent.levelPassed,
          {'stars': ev.stars, 'level_id': state.target?.levelId ?? ''},
        );
      case SessionEnded():
        await _completeTurn();
        await _finish(emit, reportId: ev.reportId);
      case ErrorEvent():
        _talker.error('server error ${ev.code}: ${ev.message}');
        await _analytics.track(AnalyticsEvent.providerError, {'code': ev.code, 'recoverable': ev.recoverable});
        if (!ev.recoverable) emit(state.copyWith(failure: ev.message));
    }
  }

  // ---------------------------------------------------------------------------
  // Recording
  // ---------------------------------------------------------------------------

  Future<void> _startListening(String turnId) async {
    _endpointTimer?.cancel();
    if (_micAllowed) {
      try {
        await _audio.startRecording();
      } catch (err, st) {
        _talker.handle(err, st, 'startRecording failed; continuing without audio');
      }
    }
    _endpointTimer = Timer(config.endpointAfter, () {
      if (!isClosed) add(_UtteranceEnded(turnId));
    });
  }

  Future<void> _stopListening() async {
    _endpointTimer?.cancel();
    _endpointTimer = null;
    if (_audio.isRecording) await _audio.cancelRecording();
  }

  void _onMicTapped(SessionMicTapped e, Emitter<SessionState> emit) {
    final turn = state.turnId;
    if (state.mic == MicState.listening && turn != null) {
      _endpointTimer?.cancel();
      add(_UtteranceEnded(turn));
    }
  }

  Future<void> _onUtteranceEnded(_UtteranceEnded e, Emitter<SessionState> emit) async {
    if (state.status != SessionStatus.active || state.mic != MicState.listening || state.turnId != e.turnId) {
      return;
    }
    _endpointTimer?.cancel();
    final bytes = _audio.isRecording ? await _audio.stopRecording() : Uint8List(0);
    emit(state.copyWith(mic: MicState.thinking, micLevel: 0));
    _tries++;
    _audioSentAt = _now();
    _talker.debug('sending audio (${bytes.length} bytes)');
    _conn?.send(UserAudio(bytes: bytes, turnId: e.turnId));
  }

  void _recordLatency() {
    final sent = _audioSentAt;
    if (sent != null) {
      _latencies.add(_now().difference(sent).inMilliseconds);
      _audioSentAt = null;
    }
  }

  Future<void> _completeTurn() async {
    if (_turnId == null || _tries == 0) return;
    final avg = _latencies.isEmpty ? 0 : _latencies.reduce((a, b) => a + b) ~/ _latencies.length;
    await _analytics.track(AnalyticsEvent.turnCompleted, {
      'turn_id': _turnId!,
      'tries': _tries,
      'latency_ms': avg,
    });
    _tries = 0;
    _latencies.clear();
  }

  // ---------------------------------------------------------------------------
  // Pause / resume / end
  // ---------------------------------------------------------------------------

  Future<void> _onPause(SessionPauseRequested e, Emitter<SessionState> emit) async {
    if (state.status != SessionStatus.active) return;
    _resumeGate = Completer<void>();
    emit(state.copyWith(status: SessionStatus.paused, mic: MicState.idle, micLevel: 0));
    _conn?.send(const Pause());
    await _stopListening();
    await _audio.stopSpeaking();
    await _analytics.track(AnalyticsEvent.sessionPaused, {'step_index': state.stepIndex});
  }

  Future<void> _onResume(SessionResumeRequested e, Emitter<SessionState> emit) async {
    if (state.status != SessionStatus.paused) return;
    emit(state.copyWith(status: SessionStatus.active));
    _conn?.send(const Resume());
    _resumeGate?.complete();
    _resumeGate = null;
    await _analytics.track(AnalyticsEvent.sessionResumed, {'step_index': state.stepIndex});
  }

  Future<void> _onEnd(SessionEndRequested e, Emitter<SessionState> emit) async {
    if (!state.isLive) return;
    if (_conn == null) {
      await _finish(emit);
      return;
    }
    emit(state.copyWith(status: SessionStatus.ending, mic: MicState.idle));
    _resumeGate?.complete();
    _resumeGate = null;
    await _stopListening();
    await _audio.stopSpeaking();
    _conn!.send(const End());
    _endTimer = Timer(config.endTimeout, () {
      if (!isClosed && state.status == SessionStatus.ending) {
        add(const _ConnectionLost('Timed out waiting for the session to end'));
      }
    });
  }

  Future<void> _onConnectionLost(_ConnectionLost e, Emitter<SessionState> emit) async {
    if (state.status == SessionStatus.ended) return;
    if (state.status == SessionStatus.ending) {
      await _finish(emit);
      return;
    }
    await _analytics.track(AnalyticsEvent.providerError, {'stage': 'stream'});
    await _cleanup();
    emit(state.copyWith(status: SessionStatus.failed, failure: e.message, mic: MicState.idle));
  }

  Future<void> _finish(Emitter<SessionState> emit, {String? reportId}) async {
    _endTimer?.cancel();
    final duration = _startedAt == null ? 0 : _now().difference(_startedAt!).inSeconds;
    emit(state.copyWith(status: SessionStatus.ended, mic: MicState.idle, reportId: reportId, micLevel: 0));
    await _analytics.track(AnalyticsEvent.sessionEnded, {
      'duration': duration,
      'completed_steps': state.completedSteps,
      'total_steps': state.totalSteps,
      'has_report': reportId != null,
    });
    _talker.info('session ended (report ${reportId ?? 'none'})');
    await _cleanup();
  }

  Future<void> _cleanup() async {
    _endpointTimer?.cancel();
    _endTimer?.cancel();
    await _sub?.cancel();
    _sub = null;
    await _levelSub?.cancel();
    _levelSub = null;
    if (_audio.isRecording) await _audio.cancelRecording();
    await _conn?.close();
    _conn = null;
    _log.endSession();
  }

  @override
  Future<void> close() async {
    if (state.isLive || state.status == SessionStatus.ending) {
      _conn?.send(const End());
      await _audio.stopSpeaking();
    }
    await _cleanup();
    return super.close();
  }
}
