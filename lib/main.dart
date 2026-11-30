import 'dart:async';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talker_bloc_logger/talker_bloc_logger.dart';
import 'package:talker/talker.dart';

import 'app/app.dart';
import 'app/config/env.dart';
import 'app/di.dart';
import 'core/analytics/analytics_service.dart';
import 'core/crash/crash_reporter.dart';
import 'core/identity/identity_repository.dart';
import 'core/logging/log_context.dart';

Future<void> main() async {
  if (Env.sentryDsn.isNotEmpty) {
    await SentryCrashReporter.init(Env.sentryDsn, _bootstrap);
  } else {
    await _bootstrap();
  }
}

Future<void> _bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  final usePosthog = Env.posthogKey.isNotEmpty && !Env.isMock;
  if (usePosthog) {
    await PosthogAnalyticsService.setup(key: Env.posthogKey, host: Env.posthogHost);
  }

  await configureDependencies(
    prefs: prefs,
    crash: Env.sentryDsn.isNotEmpty ? const SentryCrashReporter() : const NoopCrashReporter(),
    usePosthog: usePosthog,
  );

  final talker = getIt<Talker>();
  final logContext = getIt<LogContext>();
  final crash = getIt<CrashReporter>();
  final analytics = getIt<AnalyticsService>();

  final userId = await getIt<IdentityRepository>().getOrCreateUserId();
  logContext.userId = userId;
  await crash.setUser(userId);
  await analytics.identify(userId);

  Bloc.observer = TalkerBlocObserver(
    talker: talker,
    settings: const TalkerBlocLoggerSettings(printStateFullData: false, printEventFullData: false),
  );

  FlutterError.onError = (details) {
    talker.handle(details.exception, details.stack, 'FlutterError');
    crash.captureException(details.exception, details.stack, context: logContext.toMap());
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    talker.handle(error, stack, 'Uncaught');
    crash.captureException(error, stack, context: logContext.toMap());
    return true;
  };

  talker.info('Ooru starting (backend=${Env.backend.name})');
  unawaited(analytics.track(AnalyticsEvent.appOpened, {'backend': Env.backend.name}));
  runApp(const OoruApp());
}
