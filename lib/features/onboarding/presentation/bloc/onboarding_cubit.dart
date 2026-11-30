import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/analytics/analytics_service.dart';
import '../../../../core/errors/failure.dart';
import '../../../home/data/content_repository.dart';
import '../../../home/domain/content_models.dart';
import '../../data/preferences_repository.dart';

enum OnboardingStatus { loading, ready, submitting, done, failure }

class OnboardingState extends Equatable {
  const OnboardingState({
    this.status = OnboardingStatus.loading,
    this.catalog,
    this.learning,
    this.explanation = 'en',
    this.page = 0,
    this.failure,
  });

  final OnboardingStatus status;
  final LanguageCatalog? catalog;
  final String? learning;
  final String explanation;

  /// 0 = pick learning language, 1 = pick own language.
  final int page;
  final Failure? failure;

  bool get canContinue => page == 0 ? learning != null : explanation.isNotEmpty;

  OnboardingState copyWith({
    OnboardingStatus? status,
    LanguageCatalog? catalog,
    String? learning,
    String? explanation,
    int? page,
    Failure? failure,
  }) =>
      OnboardingState(
        status: status ?? this.status,
        catalog: catalog ?? this.catalog,
        learning: learning ?? this.learning,
        explanation: explanation ?? this.explanation,
        page: page ?? this.page,
        failure: failure,
      );

  @override
  List<Object?> get props => [status, catalog, learning, explanation, page, failure];
}

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit({
    required ContentRepository content,
    required PreferencesRepository prefs,
    required AnalyticsService analytics,
  })  : _content = content,
        _prefs = prefs,
        _analytics = analytics,
        super(const OnboardingState());

  final ContentRepository _content;
  final PreferencesRepository _prefs;
  final AnalyticsService _analytics;

  Future<void> load() async {
    emit(state.copyWith(status: OnboardingStatus.loading));
    try {
      final catalog = await _content.getLanguages();
      final firstAvailable = catalog.learningLanguages.where((l) => l.available).firstOrNull;
      emit(state.copyWith(
        status: OnboardingStatus.ready,
        catalog: catalog,
        learning: firstAvailable?.code,
      ));
    } catch (e) {
      emit(state.copyWith(status: OnboardingStatus.failure, failure: Failure.from(e)));
    }
  }

  void selectLearning(Language l) {
    if (!l.available) return;
    emit(state.copyWith(learning: l.code));
  }

  void selectExplanation(Language l) => emit(state.copyWith(explanation: l.code));

  void back() => emit(state.copyWith(page: 0));

  Future<void> next() async {
    if (!state.canContinue) return;
    if (state.page == 0) {
      emit(state.copyWith(page: 1));
      return;
    }
    emit(state.copyWith(status: OnboardingStatus.submitting));
    await _prefs.completeOnboarding(learning: state.learning!, explanation: state.explanation);
    await _analytics.track(AnalyticsEvent.languageSelected, {
      'learning_language': state.learning!,
      'explanation_language': state.explanation,
      'source': 'onboarding',
    });
    emit(state.copyWith(status: OnboardingStatus.done));
  }
}
