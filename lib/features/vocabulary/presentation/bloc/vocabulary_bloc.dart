import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/analytics/analytics_service.dart';
import '../../../../core/errors/failure.dart';
import '../../../onboarding/data/preferences_repository.dart';
import '../../data/vocabulary_repository.dart';
import '../../domain/vocabulary_models.dart';

enum VocabSort { weakest, strongest, recent, alphabetical }

enum VocabFilter { all, weak, expired }

sealed class VocabularyEvent extends Equatable {
  const VocabularyEvent();
  @override
  List<Object?> get props => [];
}

class VocabularyStarted extends VocabularyEvent {
  const VocabularyStarted();
}

class VocabularyRefreshed extends VocabularyEvent {
  const VocabularyRefreshed();
}

class VocabularySortChanged extends VocabularyEvent {
  const VocabularySortChanged(this.sort);
  final VocabSort sort;
  @override
  List<Object?> get props => [sort];
}

class VocabularyFilterChanged extends VocabularyEvent {
  const VocabularyFilterChanged(this.filter);
  final VocabFilter filter;
  @override
  List<Object?> get props => [filter];
}

enum VocabularyStatus { loading, ready, failure }

class VocabularyState extends Equatable {
  const VocabularyState({
    this.status = VocabularyStatus.loading,
    this.all = const [],
    this.sort = VocabSort.weakest,
    this.filter = VocabFilter.all,
    this.failure,
  });

  final VocabularyStatus status;
  final List<VocabularyWord> all;
  final VocabSort sort;
  final VocabFilter filter;
  final Failure? failure;

  int get weakCount => all.where((w) => w.weak).length;
  int get expiredCount => all.where((w) => w.expired).length;

  /// The filtered, sorted list shown on screen.
  List<VocabularyWord> get visible {
    final list = all.where((w) => switch (filter) {
          VocabFilter.all => true,
          VocabFilter.weak => w.weak,
          VocabFilter.expired => w.expired,
        }).toList();
    int byName(VocabularyWord a, VocabularyWord b) =>
        a.item.transliteration.compareTo(b.item.transliteration);
    list.sort(switch (sort) {
      VocabSort.weakest => (a, b) {
          final c = a.comprehension.compareTo(b.comprehension);
          return c != 0 ? c : byName(a, b);
        },
      VocabSort.strongest => (a, b) {
          final c = b.comprehension.compareTo(a.comprehension);
          return c != 0 ? c : byName(a, b);
        },
      VocabSort.recent => (a, b) => b.stats.lastPractisedAt.compareTo(a.stats.lastPractisedAt),
      VocabSort.alphabetical => byName,
    });
    return list;
  }

  VocabularyState copyWith({
    VocabularyStatus? status,
    List<VocabularyWord>? all,
    VocabSort? sort,
    VocabFilter? filter,
    Failure? failure,
  }) =>
      VocabularyState(
        status: status ?? this.status,
        all: all ?? this.all,
        sort: sort ?? this.sort,
        filter: filter ?? this.filter,
        failure: failure,
      );

  @override
  List<Object?> get props => [status, all, sort, filter, failure];
}

class VocabularyBloc extends Bloc<VocabularyEvent, VocabularyState> {
  VocabularyBloc({
    required VocabularyRepository vocabulary,
    required PreferencesRepository prefs,
    required AnalyticsService analytics,
  })  : _repo = vocabulary,
        _prefs = prefs,
        _analytics = analytics,
        super(const VocabularyState()) {
    on<VocabularyStarted>(_onStarted);
    on<VocabularyRefreshed>(_load, transformer: sequential());
    on<VocabularySortChanged>((e, emit) => emit(state.copyWith(sort: e.sort)));
    on<VocabularyFilterChanged>((e, emit) => emit(state.copyWith(filter: e.filter)));
  }

  final VocabularyRepository _repo;
  final PreferencesRepository _prefs;
  final AnalyticsService _analytics;
  StreamSubscription<void>? _sub;

  Future<void> _onStarted(VocabularyStarted e, Emitter<VocabularyState> emit) async {
    _sub ??= _repo.changes.listen((_) => add(const VocabularyRefreshed()));
    await _load(const VocabularyRefreshed(), emit);
    await _analytics.track(AnalyticsEvent.vocabularyOpened, {
      'word_count': state.all.length,
      'expired_count': state.expiredCount,
    });
  }

  Future<void> _load(VocabularyRefreshed e, Emitter<VocabularyState> emit) async {
    try {
      final words = await _repo.getWords(_prefs.current.learningLanguage ?? 'kn');
      emit(state.copyWith(status: VocabularyStatus.ready, all: words));
    } catch (err) {
      emit(state.copyWith(status: VocabularyStatus.failure, failure: Failure.from(err)));
    }
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}
