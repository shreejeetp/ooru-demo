import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../domain/session_protocol.dart';
import '../bloc/session_bloc.dart';

class StepProgressHeader extends StatelessWidget {
  const StepProgressHeader({super.key, required this.state});
  final SessionState state;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final label = switch (s.stepType) {
      StepType.learning => 'Learning',
      StepType.revision => 'Revision',
      StepType.roleplay => 'Role-play',
      null => 'Getting ready',
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            ModeBadge(mode: s.mode),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                s.totalSteps == 0 ? label : 'Step ${s.stepIndex + 1} of ${s.totalSteps} · $label',
                textAlign: TextAlign.end,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < math.max(s.totalSteps, 1); i++)
              Expanded(
                child: Container(
                  key: ValueKey('step-seg-$i'),
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    color: i < s.completedSteps
                        ? AppTheme.accent
                        : i == s.stepIndex
                            ? Colors.white70
                            : Colors.white24,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class ModeBadge extends StatelessWidget {
  const ModeBadge({super.key, required this.mode});
  final SessionMode mode;

  @override
  Widget build(BuildContext context) {
    final rp = mode == SessionMode.roleplay;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: rp ? AppTheme.accent : Colors.white24,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(rp ? Icons.theater_comedy : Icons.school, size: 16, color: rp ? Colors.black87 : Colors.white),
          const SizedBox(width: 4),
          Text(
            rp ? 'Role-play' : 'Tutor',
            style: TextStyle(fontWeight: FontWeight.w700, color: rp ? Colors.black87 : Colors.white),
          ),
        ],
      ),
    );
  }
}

class CallerHeader extends StatelessWidget {
  const CallerHeader({super.key, required this.state, this.compact = false});
  final SessionState state;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final rp = state.mode == SessionMode.roleplay;
    final name = rp ? state.characterName ?? 'Local' : 'Your tutor';
    final initial = rp ? name.characters.first : 'ಅ';
    final speaking = state.mic == MicState.speaking;
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: EdgeInsets.all(speaking ? 6 : 2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: speaking ? AppTheme.accent : Colors.white24, width: speaking ? 4 : 2),
          ),
          child: CircleAvatar(
            radius: compact ? 28 : 44,
            backgroundColor: rp ? const Color(0xFFF2A541) : Colors.white,
            child: Text(
              initial,
              style: AppTheme.script(context, size: compact ? 24 : 38, color: rp ? Colors.black87 : AppTheme.seed),
            ),
          ),
        ),
        SizedBox(height: compact ? 2 : 8),
        Text(name, style: TextStyle(color: Colors.white, fontSize: compact ? 18 : 22, fontWeight: FontWeight.w700)),
        if (rp && state.characterRole != null)
          Text(state.characterRole!, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}

/// Large animated mic: pulses with the voice when listening, breathes while
/// thinking, ripples while speaking. Tap = "I'm done speaking".
class MicOrb extends StatefulWidget {
  const MicOrb({
    super.key,
    required this.state,
    required this.level,
    required this.paused,
    required this.onTap,
    this.compact = false,
  });
  final MicState state;
  final bool compact;
  final double level;
  final bool paused;
  final VoidCallback onTap;

  @override
  State<MicOrb> createState() => _MicOrbState();
}

class _MicOrbState extends State<MicOrb> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (label, icon, color) = widget.paused
        ? ('Paused', Icons.pause, Colors.white38)
        : switch (widget.state) {
            MicState.listening => ('Listening… tap when you’re done', Icons.mic, const Color(0xFFE76F51)),
            MicState.thinking => ('Thinking…', Icons.more_horiz, Colors.white70),
            MicState.speaking => ('Speaking…', Icons.graphic_eq, AppTheme.accent),
            MicState.idle => ('', Icons.mic_none, Colors.white38),
          };
    final listening = widget.state == MicState.listening && !widget.paused;
    return Column(
      children: [
        Semantics(
          button: listening,
          label: listening ? 'Finish speaking' : label,
          child: GestureDetector(
            key: const ValueKey('mic-orb'),
            onTap: listening ? widget.onTap : null,
            child: SizedBox(
              width: widget.compact ? 112 : 150,
              height: widget.compact ? 112 : 150,
              child: AnimatedBuilder(
                animation: _c,
                builder: (context, _) {
                  final t = _c.value;
                  final d = widget.compact ? 68.0 : 96.0;
                  final pulse = switch (widget.state) {
                    _ when widget.paused => 0.0,
                    MicState.listening => 0.15 + widget.level * 0.35,
                    MicState.thinking => 0.06 * math.sin(t * 2 * math.pi).abs(),
                    MicState.speaking => 0.1 + 0.1 * math.sin(t * 2 * math.pi).abs(),
                    MicState.idle => 0.0,
                  };
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: d * (1 + pulse * 1.6),
                        height: d * (1 + pulse * 1.6),
                        decoration: BoxDecoration(shape: BoxShape.circle, color: color.withValues(alpha: 0.18)),
                      ),
                      Container(
                        width: d * (1 + pulse * 0.7),
                        height: d * (1 + pulse * 0.7),
                        decoration: BoxDecoration(shape: BoxShape.circle, color: color.withValues(alpha: 0.35)),
                      ),
                      Container(
                        width: d,
                        height: d,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
                        child: Icon(icon, size: d * 0.46, color: Colors.white),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
        SizedBox(
          height: 22,
          child: Text(label, key: const ValueKey('mic-label'), style: const TextStyle(color: Colors.white, fontSize: 16)),
        ),
      ],
    );
  }
}

class PromptChips extends StatelessWidget {
  const PromptChips({super.key, required this.state});
  final SessionState state;

  @override
  Widget build(BuildContext context) {
    Widget chip(IconData icon, String text, Color c, Key key) => Container(
          key: key,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(14)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: Colors.black87),
              const SizedBox(width: 8),
              Flexible(child: Text(text, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w600))),
            ],
          ),
        );
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      child: Column(
        children: [
          if (state.readbackText != null)
            chip(Icons.hearing, 'Did you say “${state.readbackText}”?', const Color(0xFFBDE0FE),
                const ValueKey('readback-chip')),
          if (state.hint != null)
            chip(Icons.lightbulb_outline, state.hint!, const Color(0xFFFFE8A3), const ValueKey('hint-chip')),
          if (state.modelAnswer != null)
            chip(Icons.record_voice_over, 'Answer: ${state.modelAnswer}', const Color(0xFFCDEAC0),
                const ValueKey('answer-chip')),
        ],
      ),
    );
  }
}

/// Live captions: script, transliteration, translation.
class CaptionsList extends StatelessWidget {
  const CaptionsList({super.key, required this.captions});
  final List<CaptionEntry> captions;

  @override
  Widget build(BuildContext context) {
    final items = captions.reversed.toList();
    return ShaderMask(
      shaderCallback: (r) => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.transparent, Colors.white, Colors.white],
        stops: [0, 0.18, 1],
      ).createShader(r),
      blendMode: BlendMode.dstIn,
      child: ListView.builder(
        reverse: true,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: items.length,
        itemBuilder: (context, i) => _CaptionBubble(entry: items[i], latest: i == 0),
      ),
    );
  }
}

class _CaptionBubble extends StatelessWidget {
  const _CaptionBubble({required this.entry, required this.latest});
  final CaptionEntry entry;
  final bool latest;

  @override
  Widget build(BuildContext context) {
    final user = entry.speaker == Speaker.user;
    final who = switch (entry.speaker) {
      Speaker.user => 'You',
      Speaker.tutor => 'Tutor',
      Speaker.character => 'Them',
    };
    final hasTarget = entry.transliteration != null;
    return Align(
      alignment: user ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 340),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: user
              ? Colors.white.withValues(alpha: 0.9)
              : entry.speaker == Speaker.character
                  ? AppTheme.accent.withValues(alpha: latest ? 0.95 : 0.7)
                  : Colors.black.withValues(alpha: latest ? 0.35 : 0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(who,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: user || entry.speaker == Speaker.character ? Colors.black54 : Colors.white60,
                )),
            Text(
              entry.script,
              style: hasTarget
                  ? AppTheme.script(context,
                      size: 22, color: entry.speaker == Speaker.character ? Colors.black87 : Colors.white)
                  : TextStyle(fontSize: 16, color: user || entry.speaker == Speaker.character ? Colors.black87 : Colors.white),
            ),
            if (entry.transliteration != null)
              Text(entry.transliteration!,
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    fontSize: 15,
                    color: entry.speaker == Speaker.character ? Colors.black87 : Colors.white,
                  )),
            if (entry.translation != null)
              Text(entry.translation!,
                  style: TextStyle(
                    fontSize: 13,
                    color: entry.speaker == Speaker.character ? Colors.black54 : Colors.white70,
                  )),
          ],
        ),
      ),
    );
  }
}

class MicDeniedBanner extends StatelessWidget {
  const MicDeniedBanner({super.key, required this.onRetry});
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Container(
        key: const ValueKey('mic-denied-banner'),
        margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
        padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
        decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            const Icon(Icons.mic_off, color: Colors.white),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'Mic is blocked. The simulator will answer for you.',
                style: TextStyle(color: Colors.white),
              ),
            ),
            TextButton(onPressed: onRetry, child: const Text('Allow')),
          ],
        ),
      );
}

class CallControls extends StatelessWidget {
  const CallControls({
    super.key,
    required this.paused,
    required this.ending,
    required this.onPause,
    required this.onResume,
    required this.onEnd,
  });

  final bool paused;
  final bool ending;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _RoundButton(
            key: const ValueKey('pause-button'),
            icon: paused ? Icons.play_arrow_rounded : Icons.pause_rounded,
            label: paused ? 'Resume' : 'Pause',
            color: Colors.white24,
            onTap: ending ? null : (paused ? onResume : onPause),
          ),
          _RoundButton(
            key: const ValueKey('end-button'),
            icon: Icons.call_end_rounded,
            label: ending ? 'Ending…' : 'End call',
            color: const Color(0xFFD1495B),
            onTap: ending ? null : onEnd,
          ),
        ],
      );
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({super.key, required this.icon, required this.label, required this.color, this.onTap});
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: color,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onTap,
              child: SizedBox(width: 72, height: 72, child: Icon(icon, color: Colors.white, size: 34)),
            ),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: Colors.white)),
        ],
      );
}
