import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/analytics/analytics_service.dart';
import '../../../../core/errors/failure.dart';
import '../../../home/data/content_repository.dart';
import '../../../home/domain/content_models.dart';
import '../../../onboarding/data/preferences_repository.dart';
import '../../data/debug_repository.dart';

class SettingsState extends Equatable {
  const SettingsState({
    this.explanationLanguage = 'en',
    this.explanationLanguages = const [],
    this.simulatorMode,
    this.message,
    this.busy = false,
  });

  final String explanationLanguage;
  final List<Language> explanationLanguages;
  final SimulatorMode? simulatorMode;

  /// One-off feedback for a snackbar.
  final String? message;
  final bool busy;

  SettingsState copyWith({
    String? explanationLanguage,
    List<Language>? explanationLanguages,
    SimulatorMode? simulatorMode,
    String? message,
    bool? busy,
  }) =>
      SettingsState(
        explanationLanguage: explanationLanguage ?? this.explanationLanguage,
        explanationLanguages: explanationLanguages ?? this.explanationLanguages,
        simulatorMode: simulatorMode ?? this.simulatorMode,
        message: message,
        busy: busy ?? this.busy,
      );

  @override
  List<Object?> get props => [explanationLanguage, explanationLanguages, simulatorMode, message, busy];
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit({
    required PreferencesRepository prefs,
    required ContentRepository content,
    required DebugRepository debug,
    required AnalyticsService analytics,
  })  : _prefs = prefs,
        _content = content,
        _debug = debug,
        _analytics = analytics,
        super(SettingsState(
          explanationLanguage: prefs.current.explanationLanguage,
          simulatorMode: debug.simulatorMode,
        )) {
    _subs
      ..add(_debug.simulatorModes.listen((m) => emit(state.copyWith(simulatorMode: m))))
      ..add(_prefs.changes.listen((p) => emit(state.copyWith(explanationLanguage: p.explanationLanguage))));
  }

  final PreferencesRepository _prefs;
  final ContentRepository _content;
  final DebugRepository _debug;
  final AnalyticsService _analytics;
  final _subs = <StreamSubscription<Object?>>[];

  Future<void> load() async {
    try {
      final catalog = await _content.getLanguages();
      emit(state.copyWith(explanationLanguages: catalog.explanationLanguages));
    } catch (e) {
      emit(state.copyWith(message: Failure.from(e).message));
    }
  }

  Future<void> setExplanationLanguage(String code) async {
    await _prefs.setExplanationLanguage(code);
    await _analytics.track(AnalyticsEvent.languageSelected, {
      'explanation_language': code,
      'source': 'settings',
    });
  }

  void setSimulatorMode(SimulatorMode mode) => _debug.setSimulatorMode(mode);

  Future<void> simulateDaysPassed(int days) => _run(
        () => _debug.simulateDaysPassed(days),
        '$days days have passed. Check your vocabulary!',
      );

  Future<void> unlockAllLevels() => _run(_debug.unlockAllLevels, 'All levels unlocked.');

  Future<void> resetApp() => _run(_debug.resetApp, 'App reset.');

  Future<void> _run(Future<void> Function() op, String ok) async {
    emit(state.copyWith(busy: true));
    try {
      await op();
      emit(state.copyWith(busy: false, message: ok));
    } catch (e) {
      emit(state.copyWith(busy: false, message: Failure.from(e).message));
    }
  }

  @override
  Future<void> close() async {
    for (final s in _subs) {
      await s.cancel();
    }
    return super.close();
  }
}
