import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/config/env.dart';
import '../../../../app/di.dart';
import '../../../../app/router.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../app/widgets/common.dart';
import '../../../reports/domain/report_models.dart';
import '../../domain/course_map.dart';
import '../bloc/home_bloc.dart';
import '../widgets/demo_notice.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => HomeBloc(
          content: getIt(),
          progress: getIt(),
          reports: getIt(),
          prefs: getIt(),
          analytics: getIt(),
          demoMode: Env.isMock,
        )..add(const HomeStarted()),
        child: const _HomeView(),
      );
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) => BlocBuilder<HomeBloc, HomeState>(
        builder: (context, s) => Scaffold(
          appBar: AppBar(
            leadingWidth: 160,
            leading: s.languages.isEmpty ? null : _LanguageSwitcher(state: s),
            actions: [
              _StatChip(icon: Icons.local_fire_department_rounded, value: s.streakDays, label: 'day streak',
                  color: const Color(0xFFE76F51)),
              const SizedBox(width: 8),
              _StatChip(icon: Icons.star_rounded, value: s.totalStars, label: 'stars', color: AppTheme.accent),
              const SizedBox(width: 16),
            ],
          ),
          body: switch (s.status) {
            HomeStatus.loading => const LoadingView(),
            HomeStatus.failure => ErrorView(
                failure: s.failure,
                onRetry: () => context.read<HomeBloc>().add(const HomeRefreshed()),
              ),
            HomeStatus.ready => RefreshIndicator(
                onRefresh: () async => context.read<HomeBloc>().add(const HomeRefreshed()),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                  children: [
                    if (s.demoMode) ...[
                      const DemoNotice(),
                      const SizedBox(height: 12),
                    ],
                    if (s.unseenReport != null) ...[
                      _ReportBanner(report: s.unseenReport!),
                      const SizedBox(height: 16),
                    ],
                    Text(
                      'Speak ${s.currentLanguage?.name ?? ''} like a ${s.currentLanguage?.city ?? 'local'} local',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 16),
                    for (final u in s.units) ...[
                      _UnitCard(node: u),
                      const SizedBox(height: 14),
                    ],
                  ],
                ),
              ),
          },
        ),
      );
}

class _LanguageSwitcher extends StatelessWidget {
  const _LanguageSwitcher({required this.state});
  final HomeState state;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(left: 12),
        child: PopupMenuButton<String>(
          tooltip: 'Learning language',
          onSelected: (c) => context.read<HomeBloc>().add(HomeLanguageChanged(c)),
          itemBuilder: (_) => [
            for (final l in state.languages)
              PopupMenuItem(
                value: l.code,
                enabled: l.available,
                child: Row(
                  children: [
                    Expanded(child: Text('${l.name}${l.available ? '' : ' · coming soon'}')),
                    if (l.code == state.learningLanguage) const Icon(Icons.check, size: 18),
                  ],
                ),
              ),
          ],
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(state.currentLanguage?.nativeName ?? '', style: AppTheme.script(context, size: 20)),
              const SizedBox(width: 4),
              const Icon(Icons.expand_more),
            ],
          ),
        ),
      );
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.icon, required this.value, required this.label, required this.color});
  final IconData icon;
  final int value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Semantics(
        label: '$value $label',
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 2),
            Text('$value', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          ],
        ),
      );
}

class _ReportBanner extends StatelessWidget {
  const _ReportBanner({required this.report});
  final SessionReport report;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Card(
      color: t.colorScheme.secondaryContainer,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => context.go(Routes.report(report.id)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 4, 12),
          child: Row(
            children: [
              const Icon(Icons.insights, size: 32),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Your last session', style: t.textTheme.labelLarge),
                    Text(report.title, style: t.textTheme.titleSmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        if (report.stars != null) ...[StarsRow(stars: report.stars!, size: 16), const SizedBox(width: 8)],
                        Flexible(
                          child: Text(
                            '${(report.accuracy * 100).round()}% · ${report.wordsPractised.length} words · '
                            '${formatDuration(report.duration)}',
                            style: t.textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Dismiss',
                icon: const Icon(Icons.close),
                onPressed: () => context.read<HomeBloc>().add(const HomeReportBannerDismissed()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UnitCard extends StatelessWidget {
  const _UnitCard({required this.node});
  final UnitNode node;

  static const _icons = {
    'directions': Icons.electric_rickshaw,
    'shopping': Icons.storefront,
    'merge': Icons.wb_sunny_outlined,
    'food': Icons.ramen_dining,
    'chat': Icons.forum_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final u = node.unit;
    final subtitle = node.comingSoon
        ? 'Coming soon'
        : !node.unlocked
            ? 'Finish ${u.requires.length == 2 ? 'both units' : 'earlier units'} to unlock'
            : '${node.completedLevels}/${node.levels.length} levels · ${u.description}';
    return Opacity(
      opacity: node.unlocked ? 1 : 0.55,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: t.colorScheme.primaryContainer,
                    child: Icon(_icons[u.icon] ?? Icons.school, color: t.colorScheme.onPrimaryContainer),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(u.title, style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                            ),
                            if (u.nativeTitle != null) ...[
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(u.nativeTitle!,
                                    style: AppTheme.script(context, size: 15, color: t.colorScheme.onSurfaceVariant),
                                    overflow: TextOverflow.ellipsis),
                              ),
                            ],
                          ],
                        ),
                        Text(subtitle, style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant)),
                      ],
                    ),
                  ),
                  if (!node.unlocked) const Icon(Icons.lock_outline),
                ],
              ),
              if (node.unlocked && node.levels.isNotEmpty) ...[
                const SizedBox(height: 12),
                for (final l in node.levels) _LevelTile(node: l),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelTile extends StatelessWidget {
  const _LevelTile({required this.node});
  final LevelNode node;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final l = node.level;
    final color = node.completed
        ? t.colorScheme.primary
        : node.unlocked
            ? t.colorScheme.secondary
            : t.colorScheme.outlineVariant;
    return InkWell(
      key: ValueKey('level-${l.id}'),
      borderRadius: BorderRadius.circular(14),
      onTap: node.unlocked ? () => context.push(Routes.session(l.id)) : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: color,
              child: node.unlocked
                  ? (node.completed
                      ? Icon(Icons.check, color: t.colorScheme.onPrimary)
                      : Text('${l.number}',
                          style: t.textTheme.titleMedium?.copyWith(color: t.colorScheme.onSecondary)))
                  : Icon(Icons.lock, size: 18, color: t.colorScheme.outline),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(l.title, style: t.textTheme.titleMedium)),
                      if (l.hasRoleplay)
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Tooltip(
                            message: 'Ends with a role-play',
                            child: Icon(Icons.theater_comedy_outlined, size: 18, color: t.colorScheme.tertiary),
                          ),
                        ),
                      if (node.completed) ...[const SizedBox(width: 6), StarsRow(stars: node.stars, size: 16)],
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: node.completed ? 1 : node.stepsCompleted / node.totalSteps,
                            minHeight: 6,
                            backgroundColor: t.colorScheme.surfaceContainerHighest,
                            color: color,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${node.completed ? node.totalSteps : node.stepsCompleted}/${node.totalSteps} steps',
                        style: t.textTheme.labelSmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(node.unlocked ? Icons.call : null, color: t.colorScheme.primary),
          ],
        ),
      ),
    );
  }
}
