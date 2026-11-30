import '../../../core/errors/failure.dart';
import '../../../mocks/mock_backend_store.dart';
import '../domain/progress_models.dart';

/// Unit/level/step completion, stars and streak.
abstract interface class ProgressRepository {
  Future<ProgressSnapshot> getProgress(String language);

  /// Fires whenever progress changes (e.g. after a session).
  Stream<void> get changes;

  /// Debug builds only: make every level playable.
  Future<void> debugUnlockAll();
}

class MockProgressRepository implements ProgressRepository {
  MockProgressRepository(this._store);
  final MockBackendStore _store;

  @override
  Future<ProgressSnapshot> getProgress(String language) async => _store.progress();

  @override
  Stream<void> get changes => _store.changes;

  @override
  Future<void> debugUnlockAll() => _store.unlockAll();
}

/// TODO(backend): GET /v1/progress?language=…
class RealProgressRepository implements ProgressRepository {
  static const _file = 'lib/features/home/data/progress_repository.dart (RealProgressRepository)';

  @override
  Future<ProgressSnapshot> getProgress(String language) =>
      throw UnimplementedError(notImplemented('ProgressRepository.getProgress', _file));

  @override
  Stream<void> get changes => const Stream.empty();

  @override
  Future<void> debugUnlockAll() =>
      throw UnimplementedError(notImplemented('ProgressRepository.debugUnlockAll', _file));
}
