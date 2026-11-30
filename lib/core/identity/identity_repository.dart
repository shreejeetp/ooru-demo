import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

/// Anonymous identity. The id is generated once and stored on device.
abstract interface class IdentityRepository {
  Future<String> getOrCreateUserId();
}

class LocalIdentityRepository implements IdentityRepository {
  LocalIdentityRepository(this._prefs);

  static const _key = 'ooru.user_id';
  final SharedPreferences _prefs;

  @override
  Future<String> getOrCreateUserId() async {
    final existing = _prefs.getString(_key);
    if (existing != null && existing.isNotEmpty) return existing;
    final id = const Uuid().v4();
    await _prefs.setString(_key, id);
    return id;
  }
}
