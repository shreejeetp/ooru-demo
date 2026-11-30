import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/home/presentation/screens/home_screen.dart';
import '../features/onboarding/presentation/bloc/app_prefs_cubit.dart';
import '../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../features/reports/presentation/screens/report_detail_screen.dart';
import '../features/reports/presentation/screens/reports_screen.dart';
import '../features/session/presentation/bloc/session_bloc.dart';
import '../features/session/presentation/screens/session_screen.dart';
import '../features/settings/presentation/screens/log_viewer_screen.dart';
import '../features/settings/presentation/screens/settings_screen.dart';
import '../features/vocabulary/presentation/screens/vocabulary_screen.dart';
import '../features/vocabulary/presentation/screens/word_detail_screen.dart';
import 'shell_scaffold.dart';

class Routes {
  const Routes._();
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const vocabulary = '/vocabulary';
  static const reports = '/reports';
  static const settings = '/settings';
  static const logs = '/settings/logs';

  static String session(String levelId) => '/session/$levelId';
  static String replay(String itemId) => '/replay/$itemId';
  static String word(String itemId) => '/vocabulary/$itemId';
  static String report(String id) => '/reports/$id';
}

/// Redirects to onboarding until it's done; never back to it afterwards.
String? onboardingRedirect(bool onboardingDone, String location) {
  final atOnboarding = location == Routes.onboarding;
  if (!onboardingDone) return atOnboarding ? null : Routes.onboarding;
  if (atOnboarding || location == '/') return Routes.home;
  return null;
}

GoRouter createRouter(AppPrefsCubit prefs, {String initialLocation = Routes.home}) => GoRouter(
      initialLocation: initialLocation,
      refreshListenable: _StreamListenable(prefs.stream),
      redirect: (context, state) => onboardingRedirect(prefs.state.onboardingDone, state.matchedLocation),
      routes: [
        GoRoute(path: '/', redirect: (_, _) => Routes.home),
        GoRoute(path: Routes.onboarding, builder: (_, _) => const OnboardingScreen()),
        StatefulShellRoute.indexedStack(
          builder: (context, state, shell) => ShellScaffold(shell: shell),
          branches: [
            StatefulShellBranch(routes: [
              GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                path: Routes.vocabulary,
                builder: (_, _) => const VocabularyScreen(),
                routes: [
                  GoRoute(
                    path: ':itemId',
                    builder: (_, s) => WordDetailScreen(itemId: s.pathParameters['itemId']!),
                  ),
                ],
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                path: Routes.reports,
                builder: (_, _) => const ReportsScreen(),
                routes: [
                  GoRoute(
                    path: ':id',
                    builder: (_, s) => ReportDetailScreen(reportId: s.pathParameters['id']!),
                  ),
                ],
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                path: Routes.settings,
                builder: (_, _) => const SettingsScreen(),
                routes: [GoRoute(path: 'logs', builder: (_, _) => const LogViewerScreen())],
              ),
            ]),
          ],
        ),
        GoRoute(
          path: '/session/:levelId',
          builder: (_, s) => SessionScreen(target: SessionTarget.level(s.pathParameters['levelId']!)),
        ),
        GoRoute(
          path: '/replay/:itemId',
          builder: (_, s) => SessionScreen(target: SessionTarget.word(s.pathParameters['itemId']!)),
        ),
      ],
    );

class _StreamListenable extends ChangeNotifier {
  _StreamListenable(Stream<Object?> stream) {
    _sub = stream.listen((_) => notifyListeners());
  }
  late final StreamSubscription<Object?> _sub;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}

extension RouterContext on BuildContext {
  AppPrefsCubit get prefs => read<AppPrefsCubit>();
}
