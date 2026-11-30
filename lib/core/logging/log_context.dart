/// Correlation ids attached to every log line.
///
/// `userId` is set once at startup; `sessionId` and `turnId` are set by the
/// session feature while a call is active and cleared afterwards.
class LogContext {
  String? userId;
  String? sessionId;
  String? turnId;

  void startSession(String id) {
    sessionId = id;
    turnId = null;
  }

  void endSession() {
    sessionId = null;
    turnId = null;
  }

  /// e.g. `[user_id=1f2c… session_id=9ab… turn_id=t3]`
  String get prefix {
    final b = StringBuffer('[user_id=${userId ?? 'unknown'}');
    if (sessionId != null) {
      b.write(' session_id=$sessionId');
      b.write(' turn_id=${turnId ?? '-'}');
    }
    b.write(']');
    return b.toString();
  }

  Map<String, String> toMap() => {
        'user_id': userId ?? 'unknown',
        'session_id': ?sessionId,
        'turn_id': ?turnId,
      };
}
