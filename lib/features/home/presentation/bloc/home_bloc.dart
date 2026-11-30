import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/analytics/analytics_service.dart';
import '../../../../core/errors/failure.dart';
import '../../../onboarding/data/preferences_repository.dart';
import '../../../reports/data/reports_repository.dart';
import '../../../reports/domain/report_models.dart';
import '../../data/content_repository.dart';
import '../../data/progress_repository.dart';
import '../../domain/content_models.dart';
import '../../domain/course_map.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();
  @override
  List<Object?> get props => [];
}

class HomeStarted extends HomeEvent {
  const HomeStarted();
}

class HomeRefreshed extends HomeEvent {
  const HomeRefreshed();
}

class HomeLanguageChanged extends HomeEvent {
  const HomeLanguageChanged(this.code);
  final String code;
  @override
  List<Object?> get props => [code];
}

class HomeReportBannerDismissed extends HomeEvent {
  const HomeReportBannerDismissed();
}

enum HomeStatus { loading, ready, failure }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.loading,
    this.units = const [],
    this.languages = const [],
    this.learningLanguage,
    this.streakDays = 0,
    this.totalStars = 0,
    this.unseenReport,
    this.failure,
    this.demoMode = false,
  });

  final HomeStatus status;

  /// True when running against the mocked backend; the home page then
  /// explains what is simulated.
  final bool demoMode;
  final List<UnitNode> units;
  final List<Language> languages;
  final String? learningLanguage;
  final int streakDays;
  final int totalStars;
  final SessionReport? unseenReport;
  final Failure? failure;

  Language? get currentLanguage =>
      languages.where((l) => l.code == learningLanguage).firstOrNull;

  HomeState copyWith({
    HomeStatus? status,
    List<UnitNode>? units,
    List<Language>? languages,
    String? learningLanguage,
    int? streakDays,
    int? totalStars,
    SessionReport? Function()? unseenReport,
    Failure? failure,
  }) =>
      HomeState(
        status: status ?? this.status,
        units: units ?? this.units,
        languages: languages ?? this.languages,
        learningLanguage: learningLanguage ?? this.learningLanguage,
        streakDays: streakDays ?? this.streakDays,
        totalStars: totalStars ?? this.totalStars,
        unseenReport: unseenReport != null ? unseenReport() : this.unseenReport,
        failure: failure,
        demoMode: demoMode,
      );

  @override
  List<Object?> get props =>
      [status, units, languages, learningLanguage, streakDays, totalStars, unseenReport, failure, demoMode];
}

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({
    required ContentRepository content,
    required ProgressRepository progress,
    required ReportsRepository reports,
    required PreferencesRepository prefs,
    required AnalyticsService analytics,
    bool demoMode = false,
  })  : _content = content,
        _progress = progress,
        _reports = reports,
        _prefs = prefs,
        _analytics = analytics,
        super(HomeState(demoMode: demoMode)) {
    on<HomeStarted>(_onStarted);
    on<HomeRefreshed>(_load, transformer: sequential());
    on<HomeLanguageChanged>(_onLanguageChanged);
    on<HomeReportBannerDismissed>(_onBannerDismissed);
  }

  final ContentRepository _content;
  final ProgressRepository _progress;
  final ReportsRepository _reports;
  final PreferencesRepository _prefs;
  final AnalyticsService _analytics;
  final _subs = <StreamSubscription<void>>[];

  Future<void> _onStarted(HomeStarted e, Emitter<HomeState> emit) async {
    if (_subs.isEmpty) {
      _subs
        ..add(_progress.changes.listen((_) => add(const HomeRefreshed())))
        ..add(_reports.changes.listen((_) => add(const HomeRefreshed())))
        ..add(_prefs.changes.listen((_) => add(const HomeRefreshed())));
    }
    await _load(const HomeRefreshed(), emit);
  }

  Future<void> _load(HomeRefreshed e, Emitter<HomeState> emit) async {
    try {
      final lang = _prefs.current.learningLanguage ?? 'kn';
      final catalog = await _content.getLanguages();
      final pack = await _content.getPack(lang);
      final progress = await _progress.getProgress(lang);
      final latest = await _reports.latestReport();
      emit(state.copyWith(
        status: HomeStatus.ready,
        languages: catalog.learningLanguages,
        learningLanguage: lang,
        units: buildCourseMap(pack, progress),
        streakDays: progress.streakDays,
        totalStars: progress.totalStars,
        unseenReport: () => (latest != null && !latest.seen) ? latest : null,
      ));
    } catch (err) {
      emit(state.copyWith(status: HomeStatus.failure, failure: Failure.from(err)));
    }
  }

  Future<void> _onLanguageChanged(HomeLanguageChanged e, Emitter<HomeState> emit) async {
    final lang = state.languages.where((l) => l.code == e.code).firstOrNull;
    if (lang == null || !lang.available || e.code == state.learningLanguage) return;
    await _prefs.setLearningLanguage(e.code);
    await _analytics.track(AnalyticsEvent.languageSelected, {
      'learning_language': e.code,
      'source': 'home_switcher',
    });
  }

  Future<void> _onBannerDismissed(HomeReportBannerDismissed e, Emitter<HomeState> emit) async {
    final r = state.unseenReport;
    emit(state.copyWith(unseenReport: () => null));
    if (r != null) await _reports.markSeen(r.id);
  }

  @override
  Future<void> close() async {
    for (final s in _subs) {
      await s.cancel();
    }
    return super.close();
  }
}
