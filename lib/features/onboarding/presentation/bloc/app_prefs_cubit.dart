import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/preferences_repository.dart';
import '../../domain/app_preferences.dart';

/// App-wide language prefs. Drives the router's onboarding redirect.
class AppPrefsCubit extends Cubit<AppPreferences> {
  AppPrefsCubit(this._repo) : super(_repo.current) {
    _sub = _repo.changes.listen(emit);
  }

  final PreferencesRepository _repo;
  late final StreamSubscription<AppPreferences> _sub;

  Future<void> setLearningLanguage(String code) => _repo.setLearningLanguage(code);
  Future<void> setExplanationLanguage(String code) => _repo.setExplanationLanguage(code);

  @override
  Future<void> close() async {
    await _sub.cancel();
    return super.close();
  }
}
