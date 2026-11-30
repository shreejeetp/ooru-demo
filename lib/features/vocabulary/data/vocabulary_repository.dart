import '../../../core/errors/failure.dart';
import '../../../mocks/bundled_content_source.dart';
import '../../../mocks/mock_backend_store.dart';
import '../domain/vocabulary_models.dart';

abstract interface class VocabularyRepository {
  Future<List<VocabularyWord>> getWords(String language);
  Future<VocabularyWord?> getWord(String language, String itemId);
  Stream<void> get changes;

  /// Mock only: ages all words to demo comprehension decay.
  Future<void> simulateDaysPassed(int days);
}

class MockVocabularyRepository implements VocabularyRepository {
  MockVocabularyRepository(this._store, this._content);

  final MockBackendStore _store;
  final BundledContentSource _content;
  final _model = const ComprehensionModel();

  @override
  Future<List<VocabularyWord>> getWords(String language) async {
    final pack = await _content.pack(language);
    final now = _store.now();
    return [
      for (final s in _store.wordStats().values)
        if (pack.item(s.itemId) case final item?)
          () {
            final e = _model.evaluate(s, now);
            return VocabularyWord(item: item, stats: s, comprehension: e.comprehension, expired: e.expired);
          }(),
    ];
  }

  @override
  Future<VocabularyWord?> getWord(String language, String itemId) async =>
      (await getWords(language)).where((w) => w.id == itemId).firstOrNull;

  @override
  Stream<void> get changes => _store.changes;

  @override
  Future<void> simulateDaysPassed(int days) => _store.simulateDaysPassed(days);
}

/// TODO(backend): GET /v1/vocabulary?language=…, GET /v1/vocabulary/{itemId}.
class RealVocabularyRepository implements VocabularyRepository {
  static const _file = 'lib/features/vocabulary/data/vocabulary_repository.dart (RealVocabularyRepository)';

  @override
  Future<List<VocabularyWord>> getWords(String language) =>
      throw UnimplementedError(notImplemented('VocabularyRepository.getWords', _file));

  @override
  Future<VocabularyWord?> getWord(String language, String itemId) =>
      throw UnimplementedError(notImplemented('VocabularyRepository.getWord', _file));

  @override
  Stream<void> get changes => const Stream.empty();

  @override
  Future<void> simulateDaysPassed(int days) => throw UnimplementedError(
        'simulateDaysPassed is a mock-only demo tool and has no real backend equivalent.',
      );
}
