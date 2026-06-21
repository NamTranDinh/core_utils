import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Thin wrapper around [FlutterSecureStorage] for encrypted data persistence.
/// 
/// Encrypts values before storing on the device. Works across iOS and Android.
/// 
/// Example:
/// ```dart
/// final storage = SecureStorage();
/// await storage.setValue('token', 'secret123');
/// String? token = await storage.getValue('token');
/// ```
class SecureStorage {
  /// Creates a new instance, optionally with a custom [FlutterSecureStorage].
  SecureStorage({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  /// Checks whether a [key] exists in encrypted storage.
  Future<bool> containsKey(String key) => _storage.containsKey(key: key);

  /// Stores an encrypted [value] under [key].
  Future<void> setValue(String key, String value) =>
      _storage.write(key: key, value: value);

  /// Retrieves an encrypted value under [key], or `null` if not found.
  Future<String?> getValue(String key) => _storage.read(key: key);

  /// Removes a value under [key].
  Future<void> remove(String key) => _storage.delete(key: key);

  /// Clears all encrypted values.
  Future<void> clear() => _storage.deleteAll();

  /// Reads all encrypted key-value pairs.
  Future<Map<String, String>> readAll() => _storage.readAll();
}
