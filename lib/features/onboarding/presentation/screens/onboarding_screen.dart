import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/di.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../app/widgets/common.dart';
import '../../../home/domain/content_models.dart';
import '../bloc/onboarding_cubit.dart';

/// First-launch flow. The router redirects here until it's completed and
/// navigates away automatically once preferences are saved.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => OnboardingCubit(content: getIt(), prefs: getIt(), analytics: getIt())..load(),
        child: const _OnboardingView(),
      );
}

class _OnboardingView extends StatelessWidget {
  const _OnboardingView();

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<OnboardingCubit, OnboardingState>(
          builder: (context, s) {
            if (s.status == OnboardingStatus.loading) return const LoadingView();
            if (s.status == OnboardingStatus.failure) {
              return ErrorView(failure: s.failure, onRetry: context.read<OnboardingCubit>().load);
            }
            final cubit = context.read<OnboardingCubit>();
            final catalog = s.catalog!;
            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      if (s.page == 1)
                        IconButton(onPressed: cubit.back, icon: const Icon(Icons.arrow_back), tooltip: 'Back'),
                      const Spacer(),
                      Text('${s.page + 1} / 2', style: t.textTheme.labelLarge),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('ಊರು · Ooru', style: AppTheme.script(context, size: 22, color: t.colorScheme.primary)),
                  const SizedBox(height: 8),
                  Text(
                    s.page == 0 ? 'Which city do you want to talk like?' : 'Which language should I explain things in?',
                    style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    s.page == 0
                        ? 'You’ll learn by speaking only — like a phone call with a friendly local tutor.'
                        : 'Your tutor will use this language for explanations and translations.',
                    style: t.textTheme.bodyLarge?.copyWith(color: t.colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: ListView(
                      children: [
                        for (final l in s.page == 0 ? catalog.learningLanguages : catalog.explanationLanguages)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _LanguageCard(
                              language: l,
                              selected: (s.page == 0 ? s.learning : s.explanation) == l.code,
                              onTap: () => s.page == 0 ? cubit.selectLearning(l) : cubit.selectExplanation(l),
                            ),
                          ),
                      ],
                    ),
                  ),
                  FilledButton(
                    onPressed: s.canContinue && s.status != OnboardingStatus.submitting ? cubit.next : null,
                    child: Text(s.page == 0 ? 'Continue' : 'Start talking'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({required this.language, required this.selected, required this.onTap});

  final Language language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final enabled = language.available;
    return Semantics(
      selected: selected,
      enabled: enabled,
      button: true,
      child: Opacity(
        opacity: enabled ? 1 : 0.5,
        child: Card(
          color: selected ? t.colorScheme.primaryContainer : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: selected ? t.colorScheme.primary : Colors.transparent, width: 2),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: enabled ? onTap : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(language.name, style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
                        if (language.city != null)
                          Text(language.city!, style: t.textTheme.bodyMedium),
                      ],
                    ),
                  ),
                  if (!enabled)
                    Chip(label: const Text('Coming soon'), visualDensity: VisualDensity.compact)
                  else
                    Text(language.nativeName, style: AppTheme.script(context, size: 22)),
                  if (selected) ...[
                    const SizedBox(width: 12),
                    Icon(Icons.check_circle, color: t.colorScheme.primary),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
