import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/app_preferences.dart';

/// Learning language, explanation language and onboarding state. Stored on
/// device in both mock and real modes.
abstract interface class PreferencesRepository {
  AppPreferences get current;
  Stream<AppPreferences> get changes;
  Future<void> setLearningLanguage(String code);
  Future<void> setExplanationLanguage(String code);
  Future<void> completeOnboarding({required String learning, required String explanation});
  Future<void> reset();
}

class LocalPreferencesRepository implements PreferencesRepository {
  LocalPreferencesRepository(this._prefs) : _current = _read(_prefs);

  static const _kLearning = 'ooru.learning_language';
  static const _kExplanation = 'ooru.explanation_language';
  static const _kOnboarded = 'ooru.onboarding_done';

  final SharedPreferences _prefs;
  final _controller = StreamController<AppPreferences>.broadcast();
  AppPreferences _current;

  static AppPreferences _read(SharedPreferences p) => AppPreferences(
        learningLanguage: p.getString(_kLearning),
        explanationLanguage: p.getString(_kExplanation) ?? 'en',
        onboardingDone: p.getBool(_kOnboarded) ?? false,
      );

  @override
  AppPreferences get current => _current;

  @override
  Stream<AppPreferences> get changes => _controller.stream;

  void _emit() {
    _current = _read(_prefs);
    _controller.add(_current);
  }

  @override
  Future<void> setLearningLanguage(String code) async {
    await _prefs.setString(_kLearning, code);
    _emit();
  }

  @override
  Future<void> setExplanationLanguage(String code) async {
    await _prefs.setString(_kExplanation, code);
    _emit();
  }

  @override
  Future<void> completeOnboarding({required String learning, required String explanation}) async {
    await _prefs.setString(_kLearning, learning);
    await _prefs.setString(_kExplanation, explanation);
    await _prefs.setBool(_kOnboarded, true);
    _emit();
  }

  @override
  Future<void> reset() async {
    await _prefs.remove(_kLearning);
    await _prefs.remove(_kExplanation);
    await _prefs.remove(_kOnboarded);
    _emit();
  }
}
