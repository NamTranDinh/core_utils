/// String manipulation and validation helpers on [String].
extension StringExtension on String {
  /// Capitalize the first letter of each word.
  /// Example: `"hello world"` → `"Hello World"`.
  String get toTitleCase {
    if (isEmpty) return this;
    return split(' ').map((word) {
      if (word.isEmpty) return word;
      return '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}';
    }).join(' ');
  }

  /// Capitalize only the first letter of the string.
  String get capitalizeFirst {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Removes Vietnamese (and other Latin) diacritics.
  /// Example: `"Tiếng Việt"` → `"Tieng Viet"`.
  String get removeDiacritics {
    const withDia =
        'àáảãạăằắẳẵặâầấẩẫậèéẻẽẹêềếểễệìíỉĩịòóỏõọôồốổỗộơờớởỡợùúủũụưừứửữựỳýỷỹỵđ'
        'ÀÁẢÃẠĂẰẮẲẴẶÂẦẤẨẪẬÈÉẺẼẸÊỀẾỂỄỆÌÍỈĨỊÒÓỎÕỌÔỒỐỔỖỘƠỜỚỞỠỢÙÚỦŨỤƯỪỨỬỮỰỲÝỶỸỴĐ';
    const withoutDia =
        'aaaaaaaaaaaaaaaaaeeeeeeeeeeeiiiiiooooooooooooooooouuuuuuuuuuuyyyyyd'
        'AAAAAAAAAAAAAAAAAEEEEEEEEEEEIIIIIOOOOOOOOOOOOOOOOOUUUUUUUUUUUYYYYYD';
    var result = this;
    for (var i = 0; i < withDia.length; i++) {
      result = result.replaceAll(withDia[i], withoutDia[i]);
    }
    return result;
  }

  /// Returns `null` if empty, otherwise the string itself.
  String? get nullIfEmpty => isEmpty ? null : this;

  /// Whether this string represents a numeric value.
  bool get isNumeric => double.tryParse(this) != null;

  /// Whether this string is a valid email address.
  bool get isValidEmail =>
      RegExp(r'^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$').hasMatch(this);

  /// Whether this string is a valid URL.
  bool get isValidUrl => Uri.tryParse(this)?.hasAbsolutePath == true;

  /// Masks a portion of the string (e.g. credit cards, emails).
  /// Example: `"1234567890".mask(start: 2, end: 6)` → `"12****7890"`.
  String mask({int start = 0, int? end, String character = '*'}) {
    if (isEmpty) return this;
    final to = (end ?? (length / 2).round()).clamp(start, length);
    return substring(0, start) +
        character * (to - start) +
        substring(to, length);
  }

  /// Splits the string into chunks of [size].
  /// 
  /// Throws [ArgumentError] if [size] is <= 0.
  /// 
  /// Example: `"hello".chunk(2)` returns `['he', 'll', 'o']`.
  List<String> chunk(int size) {
    if (size <= 0) throw ArgumentError('size must be > 0');
    final result = <String>[];
    for (var i = 0; i < length; i += size) {
      result.add(substring(i, i + size > length ? length : i + size));
    }
    return result;
  }
}

/// Null-safe string helpers on nullable [String].
extension NullableStringExtension on String? {
  /// Whether this string is `null` or empty.
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// Whether this string is not `null` and not empty.
  bool get isNotNullOrEmpty => !isNullOrEmpty;

  /// Returns this string or [fallback] if `null` or empty.
  String orDefault([String fallback = '']) => this ?? fallback;
}
