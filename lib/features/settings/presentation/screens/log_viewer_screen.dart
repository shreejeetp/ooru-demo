// talker_flutter is still built on the legacy `flutter/material` library,
// which is a separate copy from `material_ui` since Flutter 3.47. It needs
// its own Material ancestors (theme, localizations), so it runs inside a
// small legacy MaterialApp island.
// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:talker_flutter/talker_flutter.dart';

import '../../../../app/di.dart';
import '../../../../app/router.dart';

class LogViewerScreen extends StatelessWidget {
  const LogViewerScreen({super.key});

  @override
  Widget build(BuildContext context) => legacy.MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: legacy.ThemeData.dark(useMaterial3: true),
        home: TalkerScreen(
          talker: getIt<Talker>(),
          appBarTitle: 'Ooru logs',
          appBarLeading: legacy.IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.canPop() ? context.pop() : context.go(Routes.settings),
          ),
        ),
      );
}
