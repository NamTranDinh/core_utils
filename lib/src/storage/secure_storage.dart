import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Thin wrapper around [FlutterSecureStorage].
class SecureStorage {
  SecureStorage({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  Future<bool> containsKey(String key) => _storage.containsKey(key: key);

  Future<void> setValue(String key, String value) =>
      _storage.write(key: key, value: value);

  Future<String?> getValue(String key) => _storage.read(key: key);

  Future<void> remove(String key) => _storage.delete(key: key);

  Future<void> clear() => _storage.deleteAll();

  Future<Map<String, String>> readAll() => _storage.readAll();
}
