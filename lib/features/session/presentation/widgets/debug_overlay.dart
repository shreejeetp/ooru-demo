import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../settings/data/debug_repository.dart';
import '../../../settings/presentation/bloc/settings_cubit.dart';

/// Debug builds only: switch the answer simulator mid-call.
class DebugOverlayButton extends StatelessWidget {
  const DebugOverlayButton({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = context.select<SettingsCubit, SimulatorMode?>((c) => c.state.simulatorMode);
    if (mode == null) return const SizedBox.shrink();
    return FloatingActionButton.small(
      heroTag: 'debug-sim',
      tooltip: 'Answer simulator: ${mode.label}',
      backgroundColor: Colors.black45,
      foregroundColor: Colors.white,
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (_) => BlocProvider.value(
          value: context.read<SettingsCubit>(),
          child: const SimulatorModeSheet(),
        ),
      ),
      child: const Icon(Icons.bug_report),
    );
  }
}

class SimulatorModeSheet extends StatelessWidget {
  const SimulatorModeSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final current = context.select<SettingsCubit, SimulatorMode?>((c) => c.state.simulatorMode);
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text('Answer simulator', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          ),
          for (final m in SimulatorMode.values)
            ListTile(
              leading: Icon(m == current ? Icons.radio_button_checked : Icons.radio_button_unchecked),
              title: Text(m.label),
              subtitle: Text(m.description),
              onTap: () {
                context.read<SettingsCubit>().setSimulatorMode(m);
                Navigator.pop(context);
              },
            ),
        ],
      ),
    );
  }
}
