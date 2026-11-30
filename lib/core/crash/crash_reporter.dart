import 'package:sentry_flutter/sentry_flutter.dart';

/// Crash reporting behind an interface so it can be disabled or swapped.
/// Never attach raw audio or transcripts to reports.
abstract interface class CrashReporter {
  Future<void> setUser(String userId);
  Future<void> captureException(
    Object error,
    StackTrace? stackTrace, {
    Map<String, String> context,
  });
}

class NoopCrashReporter implements CrashReporter {
  const NoopCrashReporter();

  @override
  Future<void> setUser(String userId) async {}

  @override
  Future<void> captureException(
    Object error,
    StackTrace? stackTrace, {
    Map<String, String> context = const {},
  }) async {}
}

class SentryCrashReporter implements CrashReporter {
  const SentryCrashReporter();

  /// Initialises Sentry and then runs [appRunner] inside its zone.
  static Future<void> init(String dsn, Future<void> Function() appRunner) =>
      SentryFlutter.init(
        (o) {
          o.dsn = dsn;
          o.sendDefaultPii = false;
          o.tracesSampleRate = 0.2;
          // Belt and braces: strip breadcrumb payloads that could contain
          // speech. We never add them, but third-party code might.
          o.beforeBreadcrumb = (crumb, hint) {
            crumb?.data?.clear();
            return crumb;
          };
        },
        appRunner: appRunner,
      );

  @override
  Future<void> setUser(String userId) async =>
      Sentry.configureScope((s) => s.setUser(SentryUser(id: userId)));

  @override
  Future<void> captureException(
    Object error,
    StackTrace? stackTrace, {
    Map<String, String> context = const {},
  }) =>
      Sentry.captureException(
        error,
        stackTrace: stackTrace,
        withScope: (scope) {
          for (final e in context.entries) {
            scope.setTag(e.key, e.value);
          }
        },
      );
}
