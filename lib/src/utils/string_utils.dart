import 'dart:math';

/// String manipulation helpers.
class StringUtils {
  StringUtils._();

  static final _random = Random.secure();

  /// camelCase → UPPER_SNAKE_CASE.
  static String camelToUpperSnake(String s) =>
      s.replaceAllMapped(RegExp('([a-z0-9])([A-Z])'), (m) => '${m[1]}_${m[2]}')
          .toUpperCase();

  /// camelCase → lower_snake_case.
  static String camelToSnake(String s) =>
      s.replaceAllMapped(RegExp('([a-z0-9])([A-Z])'), (m) => '${m[1]}_${m[2]}')
          .toLowerCase();

  /// any-separator → PascalCase.
  static String toPascalCase(String s) {
    final parts = s.split(RegExp(r'[\s_\-.]+')).where((w) => w.isNotEmpty);
    return parts
        .map((w) => w[0].toUpperCase() + w.substring(1).toLowerCase())
        .join();
  }

  /// any-separator → camelCase.
  static String toCamelCase(String s) {
    final pascal = toPascalCase(s);
    if (pascal.isEmpty) return pascal;
    return pascal[0].toLowerCase() + pascal.substring(1);
  }

  /// Case-insensitive equality.
  static bool equalsIgnoreCase(String a, String b) =>
      a.toLowerCase() == b.toLowerCase();

  /// Reverses a string (`hello` → `olleh`).
  static String reverse(String s) => String.fromCharCodes(s.runes.toList().reversed);

  /// Counts how often [char] appears in [s].
  static int countChars(String s, String char, {bool caseSensitive = true}) {
    if (char.isEmpty) return 0;
    final target = caseSensitive ? char : char.toLowerCase();
    final source = caseSensitive ? s : s.toLowerCase();
    return target.allMatches(source).length;
  }

  /// Checks whether all chars in [s] are decimal digits.
  static bool isDigit(String s) =>
      s.isNotEmpty && RegExp(r'^\d+$').hasMatch(s);

  /// Truncates [s] to [length] characters, appending [ellipsis] if cut.
  static String truncate(String s, int length, {String ellipsis = '...'}) =>
      s.length <= length ? s : s.substring(0, length) + ellipsis;

  /// Generates a random alphanumeric string.
  static String randomAlphanumeric(int length) {
    const chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    return List.generate(length, (_) => chars[_random.nextInt(chars.length)])
        .join();
  }

  /// Generates a random string from a custom [charset].
  static String randomFrom(int length, String charset) {
    if (charset.isEmpty) throw ArgumentError('charset must not be empty');
    return List.generate(
      length,
      (_) => charset[_random.nextInt(charset.length)],
    ).join();
  }
}
