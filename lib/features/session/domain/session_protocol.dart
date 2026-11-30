// Live-session protocol shared by the mock engine and the future WebSocket
// backend. Each event has a stable `type` tag and JSON form so the real
// gateway can (de)serialise frames without touching the bloc or UI.
import 'dart:convert';
import 'dart:typed_data';

import 'package:equatable/equatable.dart';

import '../../home/domain/content_models.dart' show StepType;

export '../../home/domain/content_models.dart' show StepType;

enum SessionMode { tutor, roleplay }

enum Voice { tutor, character }

enum Speaker { user, tutor, character }

enum Pace { normal, slow }

enum HintReason { tries, silence }

/// How the backend understood an utterance. Free-form speech is classified
/// server-side; there are no trigger keywords on the client.
enum UtteranceIntent { answer, question, repeat, slower, skip, confirm, deny, silence }

// ---------------------------------------------------------------------------
// Client → server
// ---------------------------------------------------------------------------

sealed class ClientEvent extends Equatable {
  const ClientEvent();
  String get type;
  Map<String, dynamic> toJson();

  @override
  List<Object?> get props => [toJson().toString()];
}

class SessionStart extends ClientEvent {
  const SessionStart({this.levelId, this.wordReplayId, this.explanationLanguage = 'en'})
      : assert((levelId == null) != (wordReplayId == null), 'exactly one target');

  final String? levelId;
  final String? wordReplayId;
  final String explanationLanguage;

  @override
  String get type => 'session_start';

  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'level_id': levelId,
        'word_replay_id': wordReplayId,
        'explanation_language': explanationLanguage,
      };
}

class UserAudio extends ClientEvent {
  const UserAudio({required this.bytes, required this.turnId});
  final Uint8List bytes;
  final String turnId;

  @override
  String get type => 'user_audio';

  @override
  Map<String, dynamic> toJson() =>
      {'type': type, 'turn_id': turnId, 'audio_b64': base64Encode(bytes)};

  @override
  List<Object?> get props => [turnId, bytes.length];
}

class Pause extends ClientEvent {
  const Pause();
  @override
  String get type => 'pause';
  @override
  Map<String, dynamic> toJson() => {'type': type};
}

class Resume extends ClientEvent {
  const Resume();
  @override
  String get type => 'resume';
  @override
  Map<String, dynamic> toJson() => {'type': type};
}

class End extends ClientEvent {
  const End();
  @override
  String get type => 'end';
  @override
  Map<String, dynamic> toJson() => {'type': type};
}

// ---------------------------------------------------------------------------
// Server → client
// ---------------------------------------------------------------------------

sealed class ServerEvent extends Equatable {
  const ServerEvent();
  String get type;
  Map<String, dynamic> toJson();

  @override
  List<Object?> get props => [jsonEncode(toJson())];

  static ServerEvent fromJson(Map<String, dynamic> j) => switch (j['type']) {
        'mode_changed' => ModeChanged(
            SessionMode.values.byName(j['mode'] as String),
            characterName: j['character_name'] as String?,
          ),
        'speak' => Speak(
            lineId: j['line_id'] as String?,
            text: j['text'] as String,
            transliteration: j['transliteration'] as String?,
            translation: j['translation'] as String?,
            audioRef: j['audio_ref'] as String?,
            voice: Voice.values.byName(j['voice'] as String),
            language: j['language'] as String? ?? 'en-IN',
            pace: Pace.values.byName(j['pace'] as String? ?? 'normal'),
          ),
        'caption' => Caption(
            speaker: Speaker.values.byName(j['speaker'] as String),
            script: j['script'] as String,
            transliteration: j['transliteration'] as String?,
            translation: j['translation'] as String?,
          ),
        'listening' => Listening(j['turn_id'] as String),
        'transcript_final' => TranscriptFinal(
            turnId: j['turn_id'] as String,
            text: j['text'] as String,
            confidence: (j['confidence'] as num).toDouble(),
            intent: UtteranceIntent.values.byName(j['intent'] as String? ?? 'answer'),
          ),
        'readback_request' =>
          ReadbackRequest(turnId: j['turn_id'] as String, heardText: j['heard_text'] as String),
        'hint' => Hint(
            j['text'] as String,
            reason: HintReason.values.byName(j['reason'] as String? ?? 'tries'),
          ),
        'model_answer' => ModelAnswer(j['text'] as String),
        'step_started' => StepStarted(
            stepIndex: j['step_index'] as int,
            totalSteps: j['total_steps'] as int,
            stepType: StepType.values.byName(j['step_type'] as String),
          ),
        'step_completed' => StepCompleted(
            stepIndex: j['step_index'] as int,
            correct: j['correct'] as bool,
            attempts: j['attempts'] as int,
            stepType: StepType.values.byName(j['step_type'] as String? ?? 'learning'),
          ),
        'level_result' => LevelResult(
            passed: j['passed'] as bool,
            stars: j['stars'] as int,
            forcedPass: j['forced_pass'] as bool,
            weakItemIds: (j['weak_item_ids'] as List).cast<String>(),
          ),
        'session_ended' => SessionEnded(j['report_id'] as String?),
        'error' => ErrorEvent(
            code: j['code'] as String,
            message: j['message'] as String,
            recoverable: j['recoverable'] as bool,
          ),
        final t => ErrorEvent(code: 'unknown_event', message: 'Unknown event $t', recoverable: true),
      };
}

class ModeChanged extends ServerEvent {
  const ModeChanged(this.mode, {this.characterName, this.characterRole});
  final SessionMode mode;
  final String? characterName;
  final String? characterRole;

  @override
  String get type => 'mode_changed';
  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'mode': mode.name,
        'character_name': characterName,
        'character_role': characterRole,
      };
}

/// The client plays [audioRef] via just_audio if present, else TTS.
class Speak extends ServerEvent {
  const Speak({
    this.lineId,
    required this.text,
    this.transliteration,
    this.translation,
    this.audioRef,
    required this.voice,
    this.language = 'en-IN',
    this.pace = Pace.normal,
  });

  final String? lineId;
  final String text;
  final String? transliteration;
  final String? translation;
  final String? audioRef;
  final Voice voice;

  /// BCP-47 locale for TTS fallback.
  final String language;
  final Pace pace;

  @override
  String get type => 'speak';
  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'line_id': lineId,
        'text': text,
        'transliteration': transliteration,
        'translation': translation,
        'audio_ref': audioRef,
        'voice': voice.name,
        'language': language,
        'pace': pace.name,
      };
}

class Caption extends ServerEvent {
  const Caption({
    required this.speaker,
    required this.script,
    this.transliteration,
    this.translation,
  });

  final Speaker speaker;
  final String script;
  final String? transliteration;
  final String? translation;

  @override
  String get type => 'caption';
  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'speaker': speaker.name,
        'script': script,
        'transliteration': transliteration,
        'translation': translation,
      };
}

/// Start recording for [turnId].
class Listening extends ServerEvent {
  const Listening(this.turnId);
  final String turnId;
  @override
  String get type => 'listening';
  @override
  Map<String, dynamic> toJson() => {'type': type, 'turn_id': turnId};
}

class TranscriptFinal extends ServerEvent {
  const TranscriptFinal({
    required this.turnId,
    required this.text,
    required this.confidence,
    this.intent = UtteranceIntent.answer,
  });

  final String turnId;
  final String text;
  final double confidence;
  final UtteranceIntent intent;

  @override
  String get type => 'transcript_final';
  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'turn_id': turnId,
        'text': text,
        'confidence': confidence,
        'intent': intent.name,
      };
}

/// Low-confidence transcript: the tutor asks "did you say …?".
class ReadbackRequest extends ServerEvent {
  const ReadbackRequest({required this.turnId, required this.heardText});
  final String turnId;
  final String heardText;
  @override
  String get type => 'readback_request';
  @override
  Map<String, dynamic> toJson() => {'type': type, 'turn_id': turnId, 'heard_text': heardText};
}

class Hint extends ServerEvent {
  const Hint(this.text, {this.reason = HintReason.tries});
  final String text;
  final HintReason reason;
  @override
  String get type => 'hint';
  @override
  Map<String, dynamic> toJson() => {'type': type, 'text': text, 'reason': reason.name};
}

class ModelAnswer extends ServerEvent {
  const ModelAnswer(this.text);
  final String text;
  @override
  String get type => 'model_answer';
  @override
  Map<String, dynamic> toJson() => {'type': type, 'text': text};
}

class StepStarted extends ServerEvent {
  const StepStarted({required this.stepIndex, required this.totalSteps, required this.stepType});
  final int stepIndex;
  final int totalSteps;
  final StepType stepType;
  @override
  String get type => 'step_started';
  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'step_index': stepIndex,
        'total_steps': totalSteps,
        'step_type': stepType.name,
      };
}

class StepCompleted extends ServerEvent {
  const StepCompleted({
    required this.stepIndex,
    required this.correct,
    required this.attempts,
    this.stepType = StepType.learning,
  });

  final int stepIndex;

  /// True when every turn in the step ended correct (no model answer needed).
  final bool correct;
  final int attempts;
  final StepType stepType;

  @override
  String get type => 'step_completed';
  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'step_index': stepIndex,
        'correct': correct,
        'attempts': attempts,
        'step_type': stepType.name,
      };
}

class LevelResult extends ServerEvent {
  const LevelResult({
    required this.passed,
    required this.stars,
    required this.forcedPass,
    this.weakItemIds = const [],
  });

  final bool passed;
  final int stars;
  final bool forcedPass;
  final List<String> weakItemIds;

  @override
  String get type => 'level_result';
  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'passed': passed,
        'stars': stars,
        'forced_pass': forcedPass,
        'weak_item_ids': weakItemIds,
      };
}

class SessionEnded extends ServerEvent {
  const SessionEnded(this.reportId);
  final String? reportId;
  @override
  String get type => 'session_ended';
  @override
  Map<String, dynamic> toJson() => {'type': type, 'report_id': reportId};
}

class ErrorEvent extends ServerEvent {
  const ErrorEvent({required this.code, required this.message, required this.recoverable});
  final String code;
  final String message;
  final bool recoverable;
  @override
  String get type => 'error';
  @override
  Map<String, dynamic> toJson() =>
      {'type': type, 'code': code, 'message': message, 'recoverable': recoverable};
}
