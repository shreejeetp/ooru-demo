import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talker/talker.dart';

import '../core/analytics/analytics_service.dart';
import '../core/audio/audio_service.dart';
import '../core/crash/crash_reporter.dart';
import '../core/identity/identity_repository.dart';
import '../core/logging/context_talker.dart';
import '../core/logging/log_context.dart';
import '../features/home/data/content_repository.dart';
import '../features/home/data/progress_repository.dart';
import '../features/onboarding/data/preferences_repository.dart';
import '../features/reports/data/reports_repository.dart';
import '../features/session/data/session_gateway.dart';
import '../features/session/presentation/bloc/session_bloc.dart';
import '../features/settings/data/debug_repository.dart';
import '../features/vocabulary/data/vocabulary_repository.dart';
import '../mocks/answer_simulator.dart';
import '../mocks/bundled_content_source.dart';
import '../mocks/mock_backend_store.dart';
import '../mocks/mock_session_engine.dart';
import 'config/env.dart';

final getIt = GetIt.instance;

/// Wires every interface to its Mock* or Real* implementation.
///
/// Tests can override [audio] (no platform channels) and [timing].
Future<void> configureDependencies({
  required SharedPreferences prefs,
  BackendKind? backend,
  AudioService? audio,
  EngineTiming timing = EngineTiming.realistic,
  CrashReporter crash = const NoopCrashReporter(),
  bool usePosthog = false,
}) async {
  await getIt.reset();
  final kind = backend ?? Env.backend;
  final isMock = kind == BackendKind.mock;

  final logContext = LogContext()
    ..userId = await LocalIdentityRepository(prefs).getOrCreateUserId();
  final talker = ContextTalker(logContext);
  getIt
    ..registerSingleton<SharedPreferences>(prefs)
    ..registerSingleton<LogContext>(logContext)
    ..registerSingleton<Talker>(talker)
    ..registerSingleton<CrashReporter>(crash)
    ..registerSingleton<AnalyticsService>(
      usePosthog ? PosthogAnalyticsService(talker) : ConsoleAnalyticsService(talker),
    )
    ..registerSingleton<IdentityRepository>(LocalIdentityRepository(prefs))
    ..registerSingleton<PreferencesRepository>(LocalPreferencesRepository(prefs))
    ..registerLazySingleton<AudioService>(
      () => audio ?? DeviceAudioService(talker: talker, analytics: getIt()),
      dispose: (a) => a.dispose(),
    )
    ..registerSingleton<SessionConfig>(SessionConfig(requireMic: !isMock));

  if (isMock) {
    final content = BundledContentSource();
    final store = MockBackendStore(prefs);
    final simulator = AnswerSimulator();
    getIt
      ..registerSingleton<BundledContentSource>(content)
      ..registerSingleton<MockBackendStore>(store)
      ..registerSingleton<AnswerSimulator>(simulator)
      ..registerSingleton<ContentRepository>(MockContentRepository(content))
      ..registerSingleton<ProgressRepository>(MockProgressRepository(store))
      ..registerSingleton<VocabularyRepository>(MockVocabularyRepository(store, content))
      ..registerSingleton<ReportsRepository>(MockReportsRepository(store))
      ..registerSingleton<SessionGateway>(MockSessionGateway(
        content: content,
        store: store,
        simulator: simulator,
        talker: talker,
        timing: timing,
      ))
      ..registerSingleton<DebugRepository>(MockDebugRepository(
        simulator: simulator,
        store: store,
        vocabulary: getIt(),
        progress: getIt(),
        prefs: getIt(),
        sharedPreferences: prefs,
      ));
  } else {
    getIt
      ..registerSingleton<ContentRepository>(RealContentRepository())
      ..registerSingleton<ProgressRepository>(RealProgressRepository())
      ..registerSingleton<VocabularyRepository>(RealVocabularyRepository())
      ..registerSingleton<ReportsRepository>(RealReportsRepository())
      ..registerSingleton<SessionGateway>(RealSessionGateway())
      ..registerSingleton<DebugRepository>(
        RealDebugRepository(prefs: getIt(), sharedPreferences: prefs),
      );
  }
  talker.info('DI configured (backend=${kind.name})');
}

/// Factory for a per-screen SessionBloc.
SessionBloc createSessionBloc() => SessionBloc(
      gateway: getIt(),
      audio: getIt(),
      analytics: getIt(),
      identity: getIt(),
      prefs: getIt(),
      logContext: getIt(),
      talker: getIt(),
      config: getIt(),
    );
