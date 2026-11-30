part of 'session_bloc.dart';

sealed class SessionEvent extends Equatable {
  const SessionEvent();
  @override
  List<Object?> get props => [];
}

class SessionStarted extends SessionEvent {
  const SessionStarted(this.target);
  final SessionTarget target;
  @override
  List<Object?> get props => [target];
}

class SessionPauseRequested extends SessionEvent {
  const SessionPauseRequested();
}

class SessionResumeRequested extends SessionEvent {
  const SessionResumeRequested();
}

class SessionEndRequested extends SessionEvent {
  const SessionEndRequested();
}

/// The learner tapped the mic to say "I'm done speaking".
class SessionMicTapped extends SessionEvent {
  const SessionMicTapped();
}

class SessionMicPermissionRetried extends SessionEvent {
  const SessionMicPermissionRetried();
}

class _ServerEventReceived extends SessionEvent {
  const _ServerEventReceived(this.event);
  final ServerEvent event;
  @override
  List<Object?> get props => [event];
}

class _UtteranceEnded extends SessionEvent {
  const _UtteranceEnded(this.turnId);
  final String turnId;
  @override
  List<Object?> get props => [turnId];
}

class _MicLevelChanged extends SessionEvent {
  const _MicLevelChanged(this.level);
  final double level;
  @override
  List<Object?> get props => [level];
}

class _ConnectionLost extends SessionEvent {
  const _ConnectionLost(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
