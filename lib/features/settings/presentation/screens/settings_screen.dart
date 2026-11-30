import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/config/env.dart';
import '../../../../app/router.dart';
import '../../data/debug_repository.dart';
import '../bloc/settings_cubit.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, this.showDebug = Env.debugTools});
  final bool showDebug;

  @override
  Widget build(BuildContext context) => BlocConsumer<SettingsCubit, SettingsState>(
        listenWhen: (a, b) => b.message != null && a.message != b.message,
        listener: (context, s) =>
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.message!))),
        builder: (context, s) {
          final cubit = context.read<SettingsCubit>();
          final t = Theme.of(context);
          return Scaffold(
            appBar: AppBar(title: const Text('Settings')),
            body: ListView(
              padding: const EdgeInsets.only(bottom: 32),
              children: [
                _Header('Explain things in'),
                RadioGroup<String>(
                  groupValue: s.explanationLanguage,
                  onChanged: (v) => v == null ? null : cubit.setExplanationLanguage(v),
                  child: Column(
                    children: [
                      for (final l in s.explanationLanguages)
                        RadioListTile<String>(
                          value: l.code,
                          title: Text(l.name),
                          subtitle: Text(l.nativeName),
                        ),
                    ],
                  ),
                ),
                if (showDebug) ...[
                  const Divider(height: 32),
                  _Header('Debug · backend: ${Env.backend.name}'),
                  if (s.simulatorMode != null)
                    ListTile(
                      leading: const Icon(Icons.record_voice_over_outlined),
                      title: const Text('Answer simulator'),
                      subtitle: Text('${s.simulatorMode!.label} — ${s.simulatorMode!.description}'),
                      trailing: DropdownButton<SimulatorMode>(
                        value: s.simulatorMode,
                        underline: const SizedBox.shrink(),
                        onChanged: (m) => m == null ? null : cubit.setSimulatorMode(m),
                        items: [
                          for (final m in SimulatorMode.values) DropdownMenuItem(value: m, child: Text(m.label)),
                        ],
                      ),
                    ),
                  ListTile(
                    leading: const Icon(Icons.history_toggle_off),
                    title: const Text('Simulate days passed'),
                    subtitle: const Text('Ages your words to demo comprehension decay'),
                    trailing: Wrap(
                      spacing: 4,
                      children: [
                        for (final d in const [1, 3, 7])
                          ActionChip(label: Text('+${d}d'), onPressed: s.busy ? null : () => cubit.simulateDaysPassed(d)),
                      ],
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.lock_open),
                    title: const Text('Unlock all levels'),
                    onTap: s.busy ? null : cubit.unlockAllLevels,
                  ),
                  ListTile(
                    leading: const Icon(Icons.terminal),
                    title: const Text('Logs (Talker)'),
                    onTap: () => context.go(Routes.logs),
                  ),
                  ListTile(
                    leading: Icon(Icons.restart_alt, color: t.colorScheme.error),
                    title: Text('Reset app', style: TextStyle(color: t.colorScheme.error)),
                    subtitle: const Text('Clears identity, languages and all progress'),
                    onTap: () async {
                      final ok = await showDialog<bool>(
                        context: context,
                        builder: (c) => AlertDialog(
                          title: const Text('Reset Ooru?'),
                          content: const Text('This wipes everything on this device.'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
                            FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Reset')),
                          ],
                        ),
                      );
                      if (ok ?? false) await cubit.resetApp();
                    },
                  ),
                ],
              ],
            ),
          );
        },
      );
}

class _Header extends StatelessWidget {
  const _Header(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Text(text, style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w700,
            )),
      );
}
