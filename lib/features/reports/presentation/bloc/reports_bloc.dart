import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/analytics/analytics_service.dart';
import '../../../../core/errors/failure.dart';
import '../../../home/data/content_repository.dart';
import '../../../home/domain/content_models.dart';
import '../../../onboarding/data/preferences_repository.dart';
import '../../data/reports_repository.dart';
import '../../domain/report_models.dart';

sealed class ReportsEvent extends Equatable {
  const ReportsEvent();
  @override
  List<Object?> get props => [];
}

class ReportsHistoryRequested extends ReportsEvent {
  const ReportsHistoryRequested();
}

class ReportOpened extends ReportsEvent {
  const ReportOpened(this.id);
  final String id;
  @override
  List<Object?> get props => [id];
}

class ReportFeedbackSubmitted extends ReportsEvent {
  const ReportFeedbackSubmitted({required this.rating, this.comment});
  final int rating;
  final String? comment;
  @override
  List<Object?> get props => [rating, comment];
}

enum ReportsStatus { loading, ready, failure }

enum FeedbackStatus { idle, sending, sent, failure }

class ReportsState extends Equatable {
  const ReportsState({
    this.status = ReportsStatus.loading,
    this.history = const [],
    this.selected,
    this.words = const {},
    this.feedbackStatus = FeedbackStatus.idle,
    this.failure,
  });

  final ReportsStatus status;
  final List<SessionReport> history;
  final SessionReport? selected;

  /// Items referenced by [selected], for display.
  final Map<String, Item> words;
  final FeedbackStatus feedbackStatus;
  final Failure? failure;

  ReportsState copyWith({
    ReportsStatus? status,
    List<SessionReport>? history,
    SessionReport? selected,
    Map<String, Item>? words,
    FeedbackStatus? feedbackStatus,
    Failure? failure,
  }) =>
      ReportsState(
        status: status ?? this.status,
        history: history ?? this.history,
        selected: selected ?? this.selected,
        words: words ?? this.words,
        feedbackStatus: feedbackStatus ?? this.feedbackStatus,
        failure: failure,
      );

  @override
  List<Object?> get props => [status, history, selected, words, feedbackStatus, failure];
}

class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  ReportsBloc({
    required ReportsRepository reports,
    required ContentRepository content,
    required PreferencesRepository prefs,
    required AnalyticsService analytics,
  })  : _reports = reports,
        _content = content,
        _prefs = prefs,
        _analytics = analytics,
        super(const ReportsState()) {
    on<ReportsHistoryRequested>(_onHistory);
    on<ReportOpened>(_onOpened);
    on<ReportFeedbackSubmitted>(_onFeedback);
  }

  final ReportsRepository _reports;
  final ContentRepository _content;
  final PreferencesRepository _prefs;
  final AnalyticsService _analytics;

  Future<void> _onHistory(ReportsHistoryRequested e, Emitter<ReportsState> emit) async {
    try {
      emit(state.copyWith(status: ReportsStatus.ready, history: await _reports.history()));
    } catch (err) {
      emit(state.copyWith(status: ReportsStatus.failure, failure: Failure.from(err)));
    }
  }

  Future<void> _onOpened(ReportOpened e, Emitter<ReportsState> emit) async {
    emit(state.copyWith(status: ReportsStatus.loading));
    try {
      final r = await _reports.getReport(e.id);
      final pack = await _content.getPack(_prefs.current.learningLanguage ?? 'kn');
      final words = {
        for (final id in {...r.wordsPractised, ...r.weakItemIds}) id: ?pack.item(id),
      };
      emit(state.copyWith(status: ReportsStatus.ready, selected: r, words: words));
      await _reports.markSeen(r.id);
      await _analytics.track(AnalyticsEvent.reportViewed, {'report_id': r.id});
    } catch (err) {
      emit(state.copyWith(status: ReportsStatus.failure, failure: Failure.from(err)));
    }
  }

  Future<void> _onFeedback(ReportFeedbackSubmitted e, Emitter<ReportsState> emit) async {
    final r = state.selected;
    if (r == null) return;
    emit(state.copyWith(feedbackStatus: FeedbackStatus.sending));
    try {
      final comment = e.comment?.trim();
      await _reports.submitFeedback(r.id, rating: e.rating, comment: comment?.isEmpty ?? true ? null : comment);
      emit(state.copyWith(
        feedbackStatus: FeedbackStatus.sent,
        selected: await _reports.getReport(r.id),
      ));
      // Rating only; the free-text comment never goes to analytics.
      await _analytics.track(AnalyticsEvent.feedbackSubmitted, {
        'report_id': r.id,
        'rating': e.rating,
        'has_comment': comment?.isNotEmpty ?? false,
      });
    } catch (err) {
      emit(state.copyWith(feedbackStatus: FeedbackStatus.failure, failure: Failure.from(err)));
    }
  }
}
