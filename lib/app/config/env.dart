import 'package:flutter/foundation.dart';

/// Build-time environment, selected with `--dart-define`.
///
/// ```sh
/// flutter run                              # mock backend (default)
/// flutter run --dart-define=BACKEND=real   # real backend stubs
/// flutter run --dart-define=SENTRY_DSN=... --dart-define=POSTHOG_KEY=...
/// ```
enum BackendKind { mock, real }

class Env {
  const Env._();

  static const String _backend = String.fromEnvironment(
    'BACKEND',
    defaultValue: 'mock',
  );

  static BackendKind get backend =>
      _backend.toLowerCase() == 'real' ? BackendKind.real : BackendKind.mock;

  static bool get isMock => backend == BackendKind.mock;

  /// Debug tools (answer simulator switch, Settings → Debug, log viewer).
  /// Always on in debug builds; `--dart-define=DEMO_TOOLS=true` keeps them in
  /// release builds for demos.
  static const bool debugTools = kDebugMode || bool.fromEnvironment('DEMO_TOOLS');

  /// Base URL of the FastAPI backend (used by Real* implementations later).
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8000',
  );

  /// Sentry is disabled when empty.
  static const String sentryDsn = String.fromEnvironment('SENTRY_DSN');

  /// PostHog is used only when a key is set and BACKEND=real.
  static const String posthogKey = String.fromEnvironment('POSTHOG_KEY');
  static const String posthogHost = String.fromEnvironment(
    'POSTHOG_HOST',
    defaultValue: 'https://eu.i.posthog.com',
  );
}
