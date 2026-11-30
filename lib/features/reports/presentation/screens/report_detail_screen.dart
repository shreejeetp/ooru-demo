import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/di.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../app/widgets/common.dart';
import '../../domain/report_models.dart';
import '../bloc/reports_bloc.dart';

class ReportDetailScreen extends StatelessWidget {
  const ReportDetailScreen({super.key, required this.reportId});
  final String reportId;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => ReportsBloc(reports: getIt(), content: getIt(), prefs: getIt(), analytics: getIt())
          ..add(ReportOpened(reportId)),
        child: Scaffold(
          appBar: AppBar(title: const Text('Session report')),
          body: BlocBuilder<ReportsBloc, ReportsState>(
            builder: (context, s) {
              if (s.selected == null && s.status == ReportsStatus.failure) {
                return ErrorView(
                  failure: s.failure,
                  onRetry: () => context.read<ReportsBloc>().add(ReportOpened(reportId)),
                );
              }
              if (s.selected == null) return const LoadingView();
              return _ReportBody(state: s);
            },
          ),
        ),
      );
}

class _ReportBody extends StatelessWidget {
  const _ReportBody({required this.state});
  final ReportsState state;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final r = state.selected!;
    Widget metric(String label, String value, IconData icon) => Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, color: t.colorScheme.primary),
                  const SizedBox(height: 6),
                  Text(value, style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                  Text(label, style: t.textTheme.labelMedium),
                ],
              ),
            ),
          ),
        );
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
      children: [
        Text(r.title, style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Row(children: [
          if (r.stars != null) ...[StarsRow(stars: r.stars!, size: 28), const SizedBox(width: 10)],
          Expanded(
            child: Text(
              r.passed == true
                  ? (r.forcedPass ? 'Passed — we’ll revisit the tricky bits' : 'Level passed')
                  : r.endedEarly
                      ? 'Ended early — progress saved'
                      : r.kind == ReportKind.wordReplay
                          ? 'Word practice'
                          : '',
              style: t.textTheme.bodyLarge,
            ),
          ),
        ]),
        const SizedBox(height: 16),
        Row(children: [
          metric('Accuracy', '${(r.accuracy * 100).round()}%', Icons.track_changes),
          const SizedBox(width: 8),
          metric('Duration', formatDuration(r.duration), Icons.timer_outlined),
        ]),
        const SizedBox(height: 8),
        Row(children: [
          metric('Steps', '${r.stepsCompleted}/${r.totalSteps}', Icons.stairs_outlined),
          const SizedBox(width: 8),
          metric('Levels done', '${r.levelsCompleted.length}', Icons.flag_outlined),
        ]),
        const SizedBox(height: 8),
        Text(
          '${r.correctFirstTry} of ${r.turns} answers right first time, ${r.correctTotal} right in the end.',
          style: t.textTheme.bodyMedium,
        ),
        const SizedBox(height: 20),
        Text('Words practised', style: t.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final id in r.wordsPractised)
              if (state.words[id] case final item?)
                Chip(
                  avatar: r.weakItemIds.contains(id) ? const Icon(Icons.priority_high, size: 16) : null,
                  label: Text.rich(TextSpan(children: [
                    TextSpan(text: '${item.script}  ', style: AppTheme.script(context, size: 15)),
                    TextSpan(text: item.transliteration),
                  ])),
                ),
          ],
        ),
        if (r.weakItemIds.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text('! = needs more practice', style: t.textTheme.bodySmall),
        ],
        const SizedBox(height: 28),
        _FeedbackCard(report: r, status: state.feedbackStatus),
      ],
    );
  }
}

class _FeedbackCard extends StatefulWidget {
  const _FeedbackCard({required this.report, required this.status});
  final SessionReport report;
  final FeedbackStatus status;

  @override
  State<_FeedbackCard> createState() => _FeedbackCardState();
}

class _FeedbackCardState extends State<_FeedbackCard> {
  int _rating = 0;
  final _comment = TextEditingController();

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final existing = widget.report.feedback;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: existing != null
            ? Row(children: [
                const Icon(Icons.favorite, color: Color(0xFFD1495B)),
                const SizedBox(width: 12),
                Expanded(child: Text('Thanks for the feedback! You rated this ${existing.rating}/5.')),
              ])
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('How was this session?', style: t.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      for (var i = 1; i <= 5; i++)
                        IconButton(
                          key: ValueKey('rate-$i'),
                          iconSize: 36,
                          tooltip: '$i of 5',
                          onPressed: () => setState(() => _rating = i),
                          icon: Icon(
                            i <= _rating ? Icons.star_rounded : Icons.star_outline_rounded,
                            color: i <= _rating ? AppTheme.accent : t.colorScheme.outline,
                          ),
                        ),
                    ],
                  ),
                  TextField(
                    controller: _comment,
                    minLines: 1,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Anything to add? (optional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: _rating == 0 || widget.status == FeedbackStatus.sending
                        ? null
                        : () => context
                            .read<ReportsBloc>()
                            .add(ReportFeedbackSubmitted(rating: _rating, comment: _comment.text)),
                    child: const Text('Send feedback'),
                  ),
                  if (widget.status == FeedbackStatus.failure)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text('Couldn’t send feedback. Try again.', style: TextStyle(color: t.colorScheme.error)),
                    ),
                ],
              ),
      ),
    );
  }
}
