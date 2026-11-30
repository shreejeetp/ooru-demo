import 'package:talker/talker.dart';

import 'log_context.dart';

/// A [Talker] that stamps every line with the current [LogContext]
/// (user_id, and session_id/turn_id during a session).
///
/// This covers our own logs *and* third-party ones that go through Talker,
/// such as `TalkerBlocObserver`.
class ContextTalker extends Talker {
  ContextTalker(this.context, {super.settings, super.logger});

  final LogContext context;

  String _p(dynamic msg) => '${context.prefix} ${msg ?? ''}';

  @override
  void logCustom(TalkerLog log) => super.logCustom(_ContextualLog(log, context.prefix));

  @override
  void handle(Object exception, [StackTrace? stackTrace, dynamic msg]) =>
      super.handle(exception, stackTrace, _p(msg));

  @override
  void log(
    dynamic message, {
    LogLevel logLevel = LogLevel.debug,
    Object? exception,
    StackTrace? stackTrace,
    AnsiPen? pen,
  }) =>
      super.log(
        _p(message),
        logLevel: logLevel,
        exception: exception,
        stackTrace: stackTrace,
        pen: pen,
      );

  @override
  void critical(dynamic msg, [Object? exception, StackTrace? stackTrace]) =>
      super.critical(_p(msg), exception, stackTrace);

  @override
  void debug(dynamic msg, [Object? exception, StackTrace? stackTrace]) =>
      super.debug(_p(msg), exception, stackTrace);

  @override
  void error(dynamic msg, [Object? exception, StackTrace? stackTrace]) =>
      super.error(_p(msg), exception, stackTrace);

  @override
  void info(dynamic msg, [Object? exception, StackTrace? stackTrace]) =>
      super.info(_p(msg), exception, stackTrace);

  @override
  void verbose(dynamic msg, [Object? exception, StackTrace? stackTrace]) =>
      super.verbose(_p(msg), exception, stackTrace);

  @override
  void warning(dynamic msg, [Object? exception, StackTrace? stackTrace]) =>
      super.warning(_p(msg), exception, stackTrace);
}

/// Wraps a custom log (e.g. a bloc event log) and prefixes its text.
class _ContextualLog extends TalkerLog {
  _ContextualLog(this.inner, this.prefix)
      : super(
          '$prefix ${inner.message ?? ''}',
          key: inner.key,
          title: inner.title,
          exception: inner.exception,
          error: inner.error,
          stackTrace: inner.stackTrace,
          time: inner.time,
          pen: inner.pen,
          logLevel: inner.logLevel,
        );

  final TalkerLog inner;
  final String prefix;

  @override
  String generateTextMessage({
    TimeFormat timeFormat = TimeFormat.timeAndSeconds,
  }) {
    inner.title = title;
    final text = inner.generateTextMessage(timeFormat: timeFormat);
    final head = inner.displayTitleWithTime(timeFormat: timeFormat);
    if (text.startsWith(head)) {
      return '$head$prefix ${text.substring(head.length)}';
    }
    return '$prefix $text';
  }
}
