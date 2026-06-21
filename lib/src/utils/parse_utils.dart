/// Safe parsing helpers for dynamic values (e.g., JSON payloads).
/// 
/// Safely converts values to the desired type with optional fallback values.
class ParseUtils {
  ParseUtils._();

  /// Converts [value] to [double], returning [fallback] if conversion fails.
  /// 
  /// Handles null, num, and String types. Defaults to 0.0.
  static double toDouble(Object? value, {double fallback = 0}) {
    if (value == null) return fallback;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? fallback;
    return fallback;
  }

  /// Converts [value] to [int], returning [fallback] if conversion fails.
  /// 
  /// Handles null, int, num, and String types. Defaults to 0.
  static int toInt(Object? value, {int fallback = 0}) {
    if (value == null) return fallback;
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? fallback;
    return fallback;
  }

  /// Converts [value] to [bool], returning [fallback] if conversion fails.
  /// 
  /// Recognizes: `true`, `'1'`, `'yes'` as true; `false`, `'0'`, `'no'` as false.
  /// Numeric 0 is false, non-zero is true. Defaults to false.
  static bool toBool(Object? value, {bool fallback = false}) {
    if (value == null) return fallback;
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      final v = value.toLowerCase().trim();
      if (v == 'true' || v == '1' || v == 'yes') return true;
      if (v == 'false' || v == '0' || v == 'no') return false;
    }
    return fallback;
  }

  /// Converts [value] to string, or returns empty string if null.
  static String toStringOrEmpty(Object? value) => value?.toString() ?? '';
}
