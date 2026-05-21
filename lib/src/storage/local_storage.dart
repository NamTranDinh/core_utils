import 'package:shared_preferences/shared_preferences.dart';

/// Thin typed wrapper around [SharedPreferences].
class LocalStorage {
  LocalStorage._(this._prefs);

  final SharedPreferences _prefs;

  static LocalStorage? _instance;

  /// Returns a singleton instance. Must be called at least once before
  /// using [LocalStorage.instance].
  static Future<LocalStorage> init() async {
    _instance ??= LocalStorage._(await SharedPreferences.getInstance());
    return _instance!;
  }

  static LocalStorage get instance {
    assert(_instance != null, 'Call LocalStorage.init() first.');
    return _instance!;
  }

  Future<bool> setValue<T>(String key, T value) {
    if (value is String) return _prefs.setString(key, value);
    if (value is bool) return _prefs.setBool(key, value);
    if (value is int) return _prefs.setInt(key, value);
    if (value is double) return _prefs.setDouble(key, value);
    if (value is List<String>) return _prefs.setStringList(key, value);
    throw ArgumentError('Unsupported type: ${value.runtimeType}');
  }

  T? getValue<T>(String key) {
    final value = _prefs.get(key);
    if (value is T) return value;
    return null;
  }

  bool containsKey(String key) => _prefs.containsKey(key);

  Future<bool> remove(String key) => _prefs.remove(key);

  Future<bool> clear() => _prefs.clear();

  Set<String> get keys => _prefs.getKeys();
}
