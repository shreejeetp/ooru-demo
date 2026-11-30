import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../../../app/config/env.dart';
import '../../../../app/di.dart';
import '../../../../app/router.dart';
import '../../../../app/widgets/common.dart';
import '../../domain/session_protocol.dart';
import '../bloc/session_bloc.dart';
import '../widgets/call_widgets.dart';
import '../widgets/debug_overlay.dart';

/// Full-screen "phone call" with the tutor or a character.
class SessionScreen extends StatefulWidget {
  const SessionScreen({super.key, required this.target});
  final SessionTarget target;

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> {
  @override
  void initState() {
    super.initState();
    _wakelock(true);
  }

  @override
  void dispose() {
    _wakelock(false);
    super.dispose();
  }

  Future<void> _wakelock(bool on) async {
    try {
      on ? await WakelockPlus.enable() : await WakelockPlus.disable();
    } catch (_) {
      // Not available on every platform/test; keeping awake is best effort.
    }
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => createSessionBloc()..add(SessionStarted(widget.target)),
        child: const SessionView(showDebugOverlay: Env.debugTools),
      );
}

class SessionView extends StatelessWidget {
  const SessionView({super.key, this.showDebugOverlay = false});
  final bool showDebugOverlay;

  Future<bool> _confirmEnd(BuildContext context) async =>
      await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('End the call?'),
          content: const Text('Your progress so far is saved.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Keep talking')),
            FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('End call')),
          ],
        ),
      ) ??
      false;

  void _leave(BuildContext context) => context.canPop() ? context.pop() : context.go(Routes.home);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SessionBloc, SessionState>(
      builder: (context, s) {
        final roleplay = s.mode == SessionMode.roleplay;
        final scheme = Theme.of(context).colorScheme;
        final bg = roleplay
            ? const [Color(0xFF3B1F2B), Color(0xFF8C4A2F)]
            : const [Color(0xFF0E3B36), Color(0xFF16796F)];
        return PopScope(
          canPop: !s.isLive,
          onPopInvokedWithResult: (didPop, _) async {
            if (didPop) return;
            if (await _confirmEnd(context) && context.mounted) {
              context.read<SessionBloc>().add(const SessionEndRequested());
            }
          },
          child: Theme(
            data: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: scheme.primary, brightness: Brightness.dark),
              textTheme: Theme.of(context).textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
            ),
            child: Scaffold(
              backgroundColor: bg.first,
              floatingActionButtonLocation: FloatingActionButtonLocation.miniStartTop,
              floatingActionButton: showDebugOverlay && s.isLive ? const DebugOverlayButton() : null,
              body: AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                decoration: BoxDecoration(
                  gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: bg),
                ),
                child: SafeArea(
                  child: switch (s.status) {
                    SessionStatus.initial || SessionStatus.connecting => const ConnectingView(),
                    SessionStatus.failed => SessionFailedView(
                        message: s.failure,
                        micDenied: s.failure == 'mic_permission',
                        onRetryMic: () => context.read<SessionBloc>().add(const SessionMicPermissionRetried()),
                        onLeave: () => _leave(context),
                      ),
                    SessionStatus.ended => SessionEndedView(
                        state: s,
                        onHome: () => context.go(Routes.home),
                        onReport: s.reportId == null ? null : () => context.go(Routes.report(s.reportId!)),
                      ),
                    _ => _LiveCall(state: s, onEnd: () async {
                        if (await _confirmEnd(context) && context.mounted) {
                          context.read<SessionBloc>().add(const SessionEndRequested());
                        }
                      }),
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _LiveCall extends StatelessWidget {
  const _LiveCall({required this.state, required this.onEnd});
  final SessionState state;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final bloc = context.read<SessionBloc>();
    return LayoutBuilder(
      builder: (context, box) {
        final compact = box.maxHeight < 700;
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(56, 8, 16, 0),
              child: StepProgressHeader(state: s),
            ),
            if (s.micPermissionDenied)
              MicDeniedBanner(onRetry: () => bloc.add(const SessionMicPermissionRetried())),
            SizedBox(height: compact ? 6 : 12),
            CallerHeader(state: s, compact: compact),
            SizedBox(height: compact ? 4 : 12),
            MicOrb(
              state: s.mic,
              level: s.micLevel,
              paused: s.status == SessionStatus.paused,
              compact: compact,
              onTap: () => bloc.add(const SessionMicTapped()),
            ),
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(child: CaptionsList(captions: s.captions)),
                  Positioned(top: 4, left: 0, right: 0, child: PromptChips(state: s)),
                ],
              ),
            ),
            CallControls(
              paused: s.status == SessionStatus.paused,
              ending: s.status == SessionStatus.ending,
              onPause: () => bloc.add(const SessionPauseRequested()),
              onResume: () => bloc.add(const SessionResumeRequested()),
              onEnd: onEnd,
            ),
            SizedBox(height: compact ? 6 : 12),
          ],
        );
      },
    );
  }
}

class ConnectingView extends StatelessWidget {
  const ConnectingView({super.key});
  @override
  Widget build(BuildContext context) => const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(height: 16),
            Text('Calling your tutor…', style: TextStyle(color: Colors.white, fontSize: 18)),
          ],
        ),
      );
}

class SessionFailedView extends StatelessWidget {
  const SessionFailedView({
    super.key,
    required this.message,
    required this.micDenied,
    required this.onRetryMic,
    required this.onLeave,
  });

  final String? message;
  final bool micDenied;
  final VoidCallback onRetryMic;
  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(micDenied ? Icons.mic_off : Icons.call_end, size: 56, color: Colors.white),
              const SizedBox(height: 16),
              Text(
                micDenied ? 'Ooru needs your microphone' : 'The call couldn’t connect',
                style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              SelectableText(
                micDenied
                    ? 'Learning happens by speaking. Allow microphone access in your device settings, then try again.'
                    : message ?? 'Unknown error',
                style: const TextStyle(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              if (micDenied)
                FilledButton.icon(onPressed: onRetryMic, icon: const Icon(Icons.mic), label: const Text('Try again')),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: onLeave,
                style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
                child: const Text('Go back'),
              ),
            ],
          ),
        ),
      );
}

class SessionEndedView extends StatelessWidget {
  const SessionEndedView({super.key, required this.state, required this.onHome, this.onReport});
  final SessionState state;
  final VoidCallback onHome;
  final VoidCallback? onReport;

  @override
  Widget build(BuildContext context) {
    final r = state.result;
    final title = r == null
        ? (state.target?.isReplay ?? false) ? 'Nice practice!' : 'Call ended'
        : r.forcedPass
            ? 'Level complete — let’s revisit this one'
            : 'Level complete!';
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(r != null ? Icons.celebration : Icons.call_end, size: 56, color: Colors.white),
            const SizedBox(height: 16),
            Text(title,
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700),
                textAlign: TextAlign.center),
            if (r != null) ...[
              const SizedBox(height: 12),
              StarsRow(stars: r.stars, size: 40),
            ],
            const SizedBox(height: 8),
            Text(
              '${state.completedSteps}/${state.totalSteps} steps completed',
              style: const TextStyle(color: Colors.white70),
            ),
            if (state.failure != null) ...[
              const SizedBox(height: 8),
              Text(state.failure!, style: const TextStyle(color: Colors.white70), textAlign: TextAlign.center),
            ],
            const SizedBox(height: 28),
            if (onReport != null) ...[
              FilledButton.icon(onPressed: onReport, icon: const Icon(Icons.insights), label: const Text('See report')),
              const SizedBox(height: 10),
            ],
            OutlinedButton(
              onPressed: onHome,
              style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
              child: const Text('Back home'),
            ),
          ],
        ),
      ),
    );
  }
}
