import 'package:shared_preferences/shared_preferences.dart';

import '../../../mocks/answer_simulator.dart';
import '../../../mocks/mock_backend_store.dart';
import '../../home/data/progress_repository.dart';
import '../../onboarding/data/preferences_repository.dart';
import '../../vocabulary/data/vocabulary_repository.dart';

export '../../../mocks/answer_simulator.dart' show SimulatorMode;

/// Debug-build tools surfaced in Settings and the session overlay.
abstract interface class DebugRepository {
  /// Null when there is no answer simulator (BACKEND=real).
  SimulatorMode? get simulatorMode;
  Stream<SimulatorMode> get simulatorModes;
  void setSimulatorMode(SimulatorMode mode);
  Future<void> simulateDaysPassed(int days);
  Future<void> unlockAllLevels();

  /// Wipes identity, preferences and (in mock mode) all progress.
  Future<void> resetApp();
}

class MockDebugRepository implements DebugRepository {
  MockDebugRepository({
    required AnswerSimulator simulator,
    required MockBackendStore store,
    required VocabularyRepository vocabulary,
    required ProgressRepository progress,
    required PreferencesRepository prefs,
    required SharedPreferences sharedPreferences,
  })  : _sim = simulator,
        _store = store,
        _vocab = vocabulary,
        _progress = progress,
        _prefs = prefs,
        _shared = sharedPreferences;

  final AnswerSimulator _sim;
  final MockBackendStore _store;
  final VocabularyRepository _vocab;
  final ProgressRepository _progress;
  final PreferencesRepository _prefs;
  final SharedPreferences _shared;

  @override
  SimulatorMode? get simulatorMode => _sim.mode;

  @override
  Stream<SimulatorMode> get simulatorModes => _sim.modes;

  @override
  void setSimulatorMode(SimulatorMode mode) => _sim.mode = mode;

  @override
  Future<void> simulateDaysPassed(int days) => _vocab.simulateDaysPassed(days);

  @override
  Future<void> unlockAllLevels() => _progress.debugUnlockAll();

  @override
  Future<void> resetApp() async {
    await _store.reset();
    await _shared.clear();
    await _prefs.reset();
  }
}

class RealDebugRepository implements DebugRepository {
  RealDebugRepository({
    required PreferencesRepository prefs,
    required SharedPreferences sharedPreferences,
  })  : _prefs = prefs,
        _shared = sharedPreferences;

  final PreferencesRepository _prefs;
  final SharedPreferences _shared;

  @override
  SimulatorMode? get simulatorMode => null;

  @override
  Stream<SimulatorMode> get simulatorModes => const Stream.empty();

  @override
  void setSimulatorMode(SimulatorMode mode) {}

  @override
  Future<void> simulateDaysPassed(int days) =>
      throw UnimplementedError('simulateDaysPassed is only available with BACKEND=mock.');

  @override
  Future<void> unlockAllLevels() =>
      throw UnimplementedError('unlockAllLevels is only available with BACKEND=mock.');

  @override
  Future<void> resetApp() async {
    await _shared.clear();
    await _prefs.reset();
  }
}
