import 'dart:convert';

import 'package:flutter/services.dart';

import '../features/home/domain/content_models.dart';

/// Loads the content pack bundled under `assets/content/`.
///
/// Layout (mirrors the content spec):
///   assets/content/languages.json
///   `assets/content/{lang}/units.json`
///   `assets/content/{lang}/levels.json`
///   `assets/content/{lang}/items.json`
class BundledContentSource {
  BundledContentSource({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  LanguageCatalog? _catalog;
  final _packs = <String, ContentPack>{};

  Future<Map<String, dynamic>> _json(String path) async =>
      jsonDecode(await _bundle.loadString('assets/content/$path')) as Map<String, dynamic>;

  Future<LanguageCatalog> languages() async =>
      _catalog ??= LanguageCatalog.fromJson(await _json('languages.json'));

  Future<ContentPack> pack(String language) async {
    final cached = _packs[language];
    if (cached != null) return cached;
    final catalog = await languages();
    final lang = catalog.learningLanguages.where((l) => l.code == language).firstOrNull;
    if (lang == null || !lang.available) {
      throw StateError('No content pack bundled for "$language".');
    }
    final units = (await _json('$language/units.json'))['units'] as List;
    final levels = (await _json('$language/levels.json'))['levels'] as List;
    final items = (await _json('$language/items.json'))['items'] as List;
    final pack = ContentPack(
      language: language,
      units: [for (final u in units) Unit.fromJson(u as Map<String, dynamic>)]
        ..sort((a, b) => a.order.compareTo(b.order)),
      levels: [for (final l in levels) Level.fromJson(l as Map<String, dynamic>)],
      items: [for (final i in items) Item.fromJson(i as Map<String, dynamic>)],
    );
    return _packs[language] = pack;
  }
}
