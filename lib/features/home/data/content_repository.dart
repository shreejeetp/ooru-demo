import '../../../core/errors/failure.dart';
import '../../../mocks/bundled_content_source.dart';
import '../domain/content_models.dart';

/// Languages, units, levels, steps and items.
abstract interface class ContentRepository {
  Future<LanguageCatalog> getLanguages();
  Future<ContentPack> getPack(String language);
  Future<Level> getLevel(String language, String levelId);
  Future<Item> getItem(String language, String itemId);
}

class MockContentRepository implements ContentRepository {
  MockContentRepository(this._source);
  final BundledContentSource _source;

  @override
  Future<LanguageCatalog> getLanguages() => _source.languages();

  @override
  Future<ContentPack> getPack(String language) => _source.pack(language);

  @override
  Future<Level> getLevel(String language, String levelId) async {
    final level = (await getPack(language)).level(levelId);
    if (level == null) throw StateError('Level $levelId not found');
    return level;
  }

  @override
  Future<Item> getItem(String language, String itemId) async {
    final item = (await getPack(language)).item(itemId);
    if (item == null) throw StateError('Item $itemId not found');
    return item;
  }
}

/// TODO(backend): GET /v1/content/languages, /v1/content/{lang}/pack.
class RealContentRepository implements ContentRepository {
  static const _file = 'lib/features/home/data/content_repository.dart (RealContentRepository)';

  @override
  Future<LanguageCatalog> getLanguages() =>
      throw UnimplementedError(notImplemented('ContentRepository.getLanguages', _file));

  @override
  Future<ContentPack> getPack(String language) =>
      throw UnimplementedError(notImplemented('ContentRepository.getPack', _file));

  @override
  Future<Level> getLevel(String language, String levelId) =>
      throw UnimplementedError(notImplemented('ContentRepository.getLevel', _file));

  @override
  Future<Item> getItem(String language, String itemId) =>
      throw UnimplementedError(notImplemented('ContentRepository.getItem', _file));
}
