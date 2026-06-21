/// Helper class for hex color manipulation (string-based).
class ColorUtils {
  ColorUtils._();

  /// Hex color constant for black: `#000000`.
  static const String hexBlack = '#000000';
  /// Hex color constant for white: `#FFFFFF`.
  static const String hexWhite = '#FFFFFF';

  /// Converts a `#RGB`, `#RRGGBB` or `#AARRGGBB` hex string to int.
  /// If alpha is omitted, `0xFF` is assumed.
  static int hexToInt(String hex) {
    var digits = hex.startsWith('#') ? hex.substring(1) : hex;
    if (digits.length == 3) {
      digits = digits.split('').map((c) => '$c$c').join();
    }
    final mask = digits.length <= 6 ? 0xFF000000 : 0;
    final value = int.parse(digits, radix: 16);
    return value | mask;
  }

  /// Converts an integer color value to `#RRGGBB` (alpha stripped).
  static String intToHex(int value) {
    final clamped = value & 0xFFFFFF;
    return '#${clamped.toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }

  /// Lightens (positive) or darkens (negative) a hex color by [percent].
  static String shade(String hex, double percent) {
    final rgb = _toRgb(hex);
    int adjust(int c) =>
        ((c * (100 + percent) / 100).round()).clamp(0, 255).toInt();
    return _fromRgb(adjust(rgb[0]), adjust(rgb[1]), adjust(rgb[2]));
  }

  /// Expands `#RGB` shorthand to `#RRGGBB`. Adds leading `#` if missing.
  static String fillUp(String hex) {
    var s = hex.startsWith('#') ? hex : '#$hex';
    if (s.length == 7) return s.toUpperCase();
    if (s.length == 4) {
      s = '#${s[1]}${s[1]}${s[2]}${s[2]}${s[3]}${s[3]}';
    }
    return s.toUpperCase();
  }

  /// Inverts a hex color (e.g. `#FFFFFF` → `#000000`).
  static String invert(String hex) {
    final filled = fillUp(hex).substring(1);
    final inverted = (0xFFFFFF ^ int.parse(filled, radix: 16))
        .toRadixString(16)
        .padLeft(6, '0')
        .toUpperCase();
    return '#$inverted';
  }

  /// Generates [amount] lighter and [amount] darker shades of [hex].
  static List<String> swatch(
    String hex, {
    double percentage = 15,
    int amount = 5,
  }) {
    final base = fillUp(hex);
    final colors = <String>[];
    for (var i = amount; i >= 1; i--) {
      colors.add(shade(base, i * percentage));
    }
    colors.add(base);
    for (var i = 1; i <= amount; i++) {
      colors.add(shade(base, -i * percentage));
    }
    return colors;
  }

  static List<int> _toRgb(String hex) {
    final filled = fillUp(hex).substring(1);
    return [
      int.parse(filled.substring(0, 2), radix: 16),
      int.parse(filled.substring(2, 4), radix: 16),
      int.parse(filled.substring(4, 6), radix: 16),
    ];
  }

  static String _fromRgb(int r, int g, int b) {
    String two(int n) => n.toRadixString(16).padLeft(2, '0').toUpperCase();
    return '#${two(r)}${two(g)}${two(b)}';
  }
}
