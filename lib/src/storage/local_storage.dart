import 'package:shared_preferences/shared_preferences.dart';

/// Thin typed wrapper around [SharedPreferences] for local data persistence.
/// 
/// Stores values with type safety, supporting `String`, `bool`, `int`, `double`, and `List<String>`.
/// 
/// Example:
/// ```dart
/// await LocalStorage.init();
/// LocalStorage.instance.setValue('user_id', '12345');
/// String? userId = LocalStorage.instance.getValue<String>('user_id');
/// ```
class LocalStorage {
  LocalStorage._(this._prefs);

  final SharedPreferences _prefs;

  static LocalStorage? _instance;

  /// Initializes the singleton instance.
  /// 
  /// Must be called at least once before accessing [instance].
  static Future<LocalStorage> init() async {
    _instance ??= LocalStorage._(await SharedPreferences.getInstance());
    return _instance!;
  }

  /// Returns the singleton instance.
  /// 
  /// Asserts that [init] has been called first.
  static LocalStorage get instance {
    assert(_instance != null, 'Call LocalStorage.init() first.');
    return _instance!;
  }

  /// Stores a typed [value] under [key].
  /// 
  /// Supports: `String`, `bool`, `int`, `double`, and `List<String>`.
  /// Throws [ArgumentError] for unsupported types.
  Future<bool> setValue<T>(String key, T value) {
    if (value is String) return _prefs.setString(key, value);
    if (value is bool) return _prefs.setBool(key, value);
    if (value is int) return _prefs.setInt(key, value);
    if (value is double) return _prefs.setDouble(key, value);
    if (value is List<String>) return _prefs.setStringList(key, value);
    throw ArgumentError('Unsupported type: ${value.runtimeType}');
  }

  /// Retrieves a typed value under [key], or `null` if not found.
  T? getValue<T>(String key) {
    final value = _prefs.get(key);
    if (value is T) return value;
    return null;
  }

  /// Checks whether a [key] exists in storage.
  bool containsKey(String key) => _prefs.containsKey(key);

  /// Removes a value under [key].
  Future<bool> remove(String key) => _prefs.remove(key);

  /// Clears all stored values.
  Future<bool> clear() => _prefs.clear();

  /// Gets all stored keys.
  Set<String> get keys => _prefs.getKeys();
}
