part of 'session_bloc.dart';

/// What the call is doing overall.
enum SessionStatus { initial, connecting, active, paused, ending, ended, failed }

/// What the mic/speaker is doing right now.
enum MicState { idle, listening, thinking, speaking }

/// Either a level or a single-word replay.
class SessionTarget extends Equatable {
  const SessionTarget.level(String this.levelId) : wordId = null;
  const SessionTarget.word(String this.wordId) : levelId = null;

  final String? levelId;
  final String? wordId;
  bool get isReplay => wordId != null;

  @override
  List<Object?> get props => [levelId, wordId];
}

class CaptionEntry extends Equatable {
  const CaptionEntry({
    required this.id,
    required this.speaker,
    required this.script,
    this.transliteration,
    this.translation,
  });

  final int id;
  final Speaker speaker;
  final String script;
  final String? transliteration;
  final String? translation;

  @override
  List<Object?> get props => [id, speaker, script, transliteration, translation];
}

class SessionState extends Equatable {
  const SessionState({
    this.status = SessionStatus.initial,
    this.target,
    this.mic = MicState.idle,
    this.micLevel = 0,
    this.mode = SessionMode.tutor,
    this.characterName,
    this.characterRole,
    this.captions = const [],
    this.stepIndex = 0,
    this.totalSteps = 0,
    this.completedSteps = 0,
    this.stepType,
    this.turnId,
    this.hint,
    this.modelAnswer,
    this.readbackText,
    this.result,
    this.reportId,
    this.failure,
    this.micPermissionDenied = false,
    this.sessionId,
  });

  final SessionStatus status;
  final SessionTarget? target;
  final MicState mic;
  final double micLevel;
  final SessionMode mode;
  final String? characterName;
  final String? characterRole;
  final List<CaptionEntry> captions;
  final int stepIndex;
  final int totalSteps;
  final int completedSteps;
  final StepType? stepType;
  final String? turnId;
  final String? hint;
  final String? modelAnswer;
  final String? readbackText;
  final LevelResult? result;
  final String? reportId;
  final String? failure;
  final bool micPermissionDenied;
  final String? sessionId;

  double get progress => totalSteps == 0 ? 0 : completedSteps / totalSteps;
  bool get isLive =>
      status == SessionStatus.active || status == SessionStatus.paused || status == SessionStatus.connecting;

  SessionState copyWith({
    SessionStatus? status,
    SessionTarget? target,
    MicState? mic,
    double? micLevel,
    SessionMode? mode,
    String? Function()? characterName,
    String? Function()? characterRole,
    List<CaptionEntry>? captions,
    int? stepIndex,
    int? totalSteps,
    int? completedSteps,
    StepType? stepType,
    String? turnId,
    String? Function()? hint,
    String? Function()? modelAnswer,
    String? Function()? readbackText,
    LevelResult? result,
    String? reportId,
    String? failure,
    bool? micPermissionDenied,
    String? sessionId,
  }) =>
      SessionState(
        status: status ?? this.status,
        target: target ?? this.target,
        mic: mic ?? this.mic,
        micLevel: micLevel ?? this.micLevel,
        mode: mode ?? this.mode,
        characterName: characterName != null ? characterName() : this.characterName,
        characterRole: characterRole != null ? characterRole() : this.characterRole,
        captions: captions ?? this.captions,
        stepIndex: stepIndex ?? this.stepIndex,
        totalSteps: totalSteps ?? this.totalSteps,
        completedSteps: completedSteps ?? this.completedSteps,
        stepType: stepType ?? this.stepType,
        turnId: turnId ?? this.turnId,
        hint: hint != null ? hint() : this.hint,
        modelAnswer: modelAnswer != null ? modelAnswer() : this.modelAnswer,
        readbackText: readbackText != null ? readbackText() : this.readbackText,
        result: result ?? this.result,
        reportId: reportId ?? this.reportId,
        failure: failure ?? this.failure,
        micPermissionDenied: micPermissionDenied ?? this.micPermissionDenied,
        sessionId: sessionId ?? this.sessionId,
      );

  @override
  List<Object?> get props => [
        status,
        target,
        mic,
        micLevel,
        mode,
        characterName,
        characterRole,
        captions,
        stepIndex,
        totalSteps,
        completedSteps,
        stepType,
        turnId,
        hint,
        modelAnswer,
        readbackText,
        result,
        reportId,
        failure,
        micPermissionDenied,
        sessionId,
      ];
}
