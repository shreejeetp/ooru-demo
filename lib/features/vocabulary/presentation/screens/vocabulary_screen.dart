import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/di.dart';
import '../../../../app/router.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../app/widgets/common.dart';
import '../../domain/vocabulary_models.dart';
import '../bloc/vocabulary_bloc.dart';

class VocabularyScreen extends StatelessWidget {
  const VocabularyScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => VocabularyBloc(vocabulary: getIt(), prefs: getIt(), analytics: getIt())
          ..add(const VocabularyStarted()),
        child: const VocabularyView(),
      );
}

class VocabularyView extends StatelessWidget {
  const VocabularyView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Your words'),
          actions: [
            BlocBuilder<VocabularyBloc, VocabularyState>(
              buildWhen: (a, b) => a.sort != b.sort,
              builder: (context, s) => PopupMenuButton<VocabSort>(
                tooltip: 'Sort',
                icon: const Icon(Icons.sort),
                initialValue: s.sort,
                onSelected: (v) => context.read<VocabularyBloc>().add(VocabularySortChanged(v)),
                itemBuilder: (_) => const [
                  PopupMenuItem(value: VocabSort.weakest, child: Text('Weakest first')),
                  PopupMenuItem(value: VocabSort.strongest, child: Text('Strongest first')),
                  PopupMenuItem(value: VocabSort.recent, child: Text('Recently practised')),
                  PopupMenuItem(value: VocabSort.alphabetical, child: Text('A–Z')),
                ],
              ),
            ),
          ],
        ),
        body: BlocBuilder<VocabularyBloc, VocabularyState>(
          builder: (context, s) => switch (s.status) {
            VocabularyStatus.loading => const LoadingView(),
            VocabularyStatus.failure => ErrorView(
                failure: s.failure,
                onRetry: () => context.read<VocabularyBloc>().add(const VocabularyRefreshed()),
              ),
            VocabularyStatus.ready => Column(
                children: [
                  SizedBox(
                    height: 52,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      children: [
                        for (final f in VocabFilter.values) ...[
                          FilterChip(
                            key: ValueKey('filter-${f.name}'),
                            selected: s.filter == f,
                            label: Text(switch (f) {
                              VocabFilter.all => 'All ${s.all.length}',
                              VocabFilter.weak => 'Weak ${s.weakCount}',
                              VocabFilter.expired => 'Expired ${s.expiredCount}',
                            }),
                            onSelected: (_) => context.read<VocabularyBloc>().add(VocabularyFilterChanged(f)),
                          ),
                          const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ),
                  Expanded(
                    child: s.visible.isEmpty
                        ? _Empty(filter: s.filter, hasAny: s.all.isNotEmpty)
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                            itemCount: s.visible.length,
                            separatorBuilder: (_, _) => const SizedBox(height: 8),
                            itemBuilder: (context, i) => WordTile(word: s.visible[i]),
                          ),
                  ),
                ],
              ),
          },
        ),
      );
}

class _Empty extends StatelessWidget {
  const _Empty({required this.filter, required this.hasAny});
  final VocabFilter filter;
  final bool hasAny;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(
            !hasAny
                ? 'No words yet. Finish a lesson and the words you practised will show up here.'
                : filter == VocabFilter.expired
                    ? 'Nothing has expired. Nice!'
                    : 'No weak words right now.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      );
}

class WordTile extends StatelessWidget {
  const WordTile({super.key, required this.word});
  final VocabularyWord word;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Card(
      key: ValueKey('word-${word.id}'),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => context.go(Routes.word(word.id)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(child: Text(word.item.script, style: AppTheme.script(context, size: 22))),
                        if (word.expired) ...[
                          const SizedBox(width: 8),
                          Container(
                            key: ValueKey('expired-${word.id}'),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: t.colorScheme.errorContainer,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text('Expired',
                                style: t.textTheme.labelSmall?.copyWith(color: t.colorScheme.onErrorContainer)),
                          ),
                        ],
                      ],
                    ),
                    Text(word.item.transliteration,
                        style: t.textTheme.titleSmall?.copyWith(fontStyle: FontStyle.italic)),
                    Text(word.item.meaning, style: t.textTheme.bodyMedium),
                    const SizedBox(height: 8),
                    ComprehensionBar(value: word.comprehension, expired: word.expired),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text('${(word.comprehension * 100).round()}%',
                  style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}
