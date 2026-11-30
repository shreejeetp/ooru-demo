import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/di.dart';
import '../../../../app/router.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../app/widgets/common.dart';
import '../bloc/word_detail_cubit.dart';

class WordDetailScreen extends StatelessWidget {
  const WordDetailScreen({super.key, required this.itemId});
  final String itemId;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => WordDetailCubit(vocabulary: getIt(), prefs: getIt())..load(itemId),
        child: Scaffold(
          appBar: AppBar(),
          body: BlocBuilder<WordDetailCubit, WordDetailState>(
            builder: (context, s) => switch (s.status) {
              WordDetailStatus.loading => const LoadingView(),
              WordDetailStatus.failure => ErrorView(
                  failure: s.failure,
                  onRetry: () => context.read<WordDetailCubit>().load(itemId),
                ),
              WordDetailStatus.notFound => const Center(child: Text('You haven’t practised this word yet.')),
              WordDetailStatus.ready => _Detail(state: s),
            },
          ),
        ),
      );
}

class _Detail extends StatelessWidget {
  const _Detail({required this.state});
  final WordDetailState state;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final w = state.word!;
    final st = w.stats;
    Widget stat(String label, String value) => Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
              child: Column(
                children: [
                  Text(value, style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                  Text(label, style: t.textTheme.labelMedium, textAlign: TextAlign.center),
                ],
              ),
            ),
          ),
        );
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
      children: [
        Text(w.item.script, style: AppTheme.script(context, size: 44)),
        Text(w.item.transliteration, style: t.textTheme.headlineSmall?.copyWith(fontStyle: FontStyle.italic)),
        const SizedBox(height: 4),
        Text(w.item.meaning, style: t.textTheme.titleLarge),
        if (w.item.glossary.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(w.item.glossary, style: t.textTheme.bodyLarge?.copyWith(color: t.colorScheme.onSurfaceVariant)),
        ],
        const SizedBox(height: 24),
        Row(
          children: [
            Text('Comprehension', style: t.textTheme.titleMedium),
            const Spacer(),
            if (w.expired)
              Chip(
                label: const Text('Expired — needs revision'),
                backgroundColor: t.colorScheme.errorContainer,
                visualDensity: VisualDensity.compact,
              ),
            const SizedBox(width: 8),
            Text('${(w.comprehension * 100).round()}%', style: t.textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: 8),
        ComprehensionBar(value: w.comprehension, expired: w.expired, height: 12),
        const SizedBox(height: 20),
        Row(children: [
          stat('Times practised', '${st.timesPractised}'),
          const SizedBox(width: 8),
          stat('Correct first try', '${st.timesCorrect}'),
          const SizedBox(width: 8),
          stat('Used in your own sentences', '${st.timesUsedInOwnSentences}'),
        ]),
        const SizedBox(height: 8),
        Text(
          'Last practised ${_ago(DateTime.now().difference(st.lastPractisedAt))}',
          style: t.textTheme.bodySmall,
        ),
        const SizedBox(height: 28),
        FilledButton.icon(
          key: const ValueKey('replay-button'),
          onPressed: () => context.push(Routes.replay(w.id)),
          icon: const Icon(Icons.replay),
          label: const Text('Replay lesson'),
        ),
      ],
    );
  }

  static String _ago(Duration d) => d.inDays > 0
      ? '${d.inDays} day${d.inDays == 1 ? '' : 's'} ago'
      : d.inHours > 0
          ? '${d.inHours} h ago'
          : 'just now';
}
