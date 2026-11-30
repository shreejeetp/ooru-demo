import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/di.dart';
import '../../../../app/router.dart';
import '../../../../app/widgets/common.dart';
import '../bloc/reports_bloc.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => ReportsBloc(reports: getIt(), content: getIt(), prefs: getIt(), analytics: getIt())
          ..add(const ReportsHistoryRequested()),
        child: Scaffold(
          appBar: AppBar(title: const Text('Session reports')),
          body: BlocBuilder<ReportsBloc, ReportsState>(
            builder: (context, s) => switch (s.status) {
              ReportsStatus.loading => const LoadingView(),
              ReportsStatus.failure => ErrorView(
                  failure: s.failure,
                  onRetry: () => context.read<ReportsBloc>().add(const ReportsHistoryRequested()),
                ),
              ReportsStatus.ready when s.history.isEmpty => const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: Text('Reports appear here after each call.', textAlign: TextAlign.center),
                  ),
                ),
              ReportsStatus.ready => RefreshIndicator(
                  onRefresh: () async => context.read<ReportsBloc>().add(const ReportsHistoryRequested()),
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: s.history.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, i) {
                      final r = s.history[i];
                      final t = Theme.of(context);
                      return Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          leading: Icon(r.seen ? Icons.insights_outlined : Icons.fiber_new, color: t.colorScheme.primary),
                          title: Text(r.title),
                          subtitle: Text(
                            '${_date(r.endedAt)} · ${(r.accuracy * 100).round()}% · ${formatDuration(r.duration)}'
                            '${r.endedEarly ? ' · ended early' : ''}',
                          ),
                          trailing: r.stars == null ? null : StarsRow(stars: r.stars!, size: 16),
                          onTap: () => context.go(Routes.report(r.id)),
                        ),
                      );
                    },
                  ),
                ),
            },
          ),
        ),
      );

  static String _date(DateTime d) =>
      '${d.day}/${d.month} ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
}
