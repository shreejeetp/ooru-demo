import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/onboarding/presentation/bloc/app_prefs_cubit.dart';
import '../features/settings/presentation/bloc/settings_cubit.dart';
import 'di.dart';
import 'router.dart';
import 'theme/app_theme.dart';

class OoruApp extends StatefulWidget {
  const OoruApp({super.key, this.initialLocation = Routes.home});
  final String initialLocation;

  @override
  State<OoruApp> createState() => _OoruAppState();
}

class _OoruAppState extends State<OoruApp> {
  late final AppPrefsCubit _prefs = AppPrefsCubit(getIt());
  late final SettingsCubit _settings = SettingsCubit(
    prefs: getIt(),
    content: getIt(),
    debug: getIt(),
    analytics: getIt(),
  )..load();
  late final GoRouter _router = createRouter(_prefs, initialLocation: widget.initialLocation);

  @override
  void dispose() {
    _router.dispose();
    _prefs.close();
    _settings.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: _prefs),
          BlocProvider.value(value: _settings),
        ],
        child: MaterialApp.router(
          title: 'Ooru',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          routerConfig: _router,
        ),
      );
}
