import 'package:material_ui/material_ui.dart';

import '../../core/errors/failure.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: CircularProgressIndicator());
}

/// Shows a failure clearly, including Real* "not implemented" messages.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.failure, this.onRetry});

  final Failure? failure;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final notImpl = failure is NotImplementedFailure;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(notImpl ? Icons.construction : Icons.cloud_off, size: 48, color: t.colorScheme.error),
            const SizedBox(height: 16),
            Text(
              notImpl ? 'Backend not connected yet' : 'Something went wrong',
              style: t.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            SelectableText(
              failure?.message ?? 'Unknown error',
              style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 20),
              OutlinedButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh), label: const Text('Try again')),
            ],
          ],
        ),
      ),
    );
  }
}

class StarsRow extends StatelessWidget {
  const StarsRow({super.key, required this.stars, this.size = 18, this.max = 3});
  final int stars;
  final int max;
  final double size;

  @override
  Widget build(BuildContext context) => Semantics(
        label: '$stars of $max stars',
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < max; i++)
              Icon(
                i < stars ? Icons.star_rounded : Icons.star_outline_rounded,
                size: size,
                color: i < stars ? const Color(0xFFF2A541) : Theme.of(context).colorScheme.outline,
              ),
          ],
        ),
      );
}

/// Comprehension bar: red → amber → green.
class ComprehensionBar extends StatelessWidget {
  const ComprehensionBar({super.key, required this.value, this.expired = false, this.height = 8});
  final double value;
  final bool expired;
  final double height;

  static Color colorFor(double v) => v < 0.35
      ? const Color(0xFFD1495B)
      : v < 0.6
          ? const Color(0xFFF2A541)
          : const Color(0xFF2A9D6F);

  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Comprehension ${(value * 100).round()} percent${expired ? ', expired' : ''}',
        child: ClipRRect(
          borderRadius: BorderRadius.circular(height),
          child: LinearProgressIndicator(
            value: value.clamp(0.02, 1.0),
            minHeight: height,
            color: expired ? Theme.of(context).colorScheme.outline : colorFor(value),
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          ),
        ),
      );
}

String formatDuration(Duration d) {
  final m = d.inMinutes;
  final s = d.inSeconds % 60;
  return m > 0 ? '${m}m ${s}s' : '${s}s';
}
