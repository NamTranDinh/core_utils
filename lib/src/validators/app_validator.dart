import 'package:intl/intl.dart';

import '../constants/date_formats.dart';

/// Common input validators.
class AppValidator {
  AppValidator._();

  static final _email =
      RegExp(r'^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');
  static final _url = RegExp(
    r'^(https?:\/\/)([\w-]+(\.[\w-]+)+)([\w.,@?^=%&:/~+#-]*[\w@?^=%&/~+#-])?$',
  );
  static final _phoneE164 = RegExp(r'^\+?[1-9]\d{1,14}$');
  static final _strongPassword = RegExp(
    r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>])[A-Za-z\d!@#$%^&*(),.?":{}|<>]{8,}$',
  );

  /// Validates that [value] is a real calendar date in the given [format]
  /// (defaults to `dd/MM/yyyy`).
  ///
  /// If [format] is `null`, [value] is tried against
  /// [DateFormats.commonDateOnly] — useful when the input source uses several
  /// formats (e.g. user input or mixed APIs).
  ///
  /// Unlike a pure regex check, this rejects impossible dates such as
  /// `31/02/2025` because it actually parses the value.
  ///
  /// ```dart
  /// AppValidator.isValidDate('12/01/2025');                // true
  /// AppValidator.isValidDate('31-02-2025');                // false (Feb 31)
  /// AppValidator.isValidDate('2025-01-12', format: DateFormats.yyyyMMdd); // true
  /// AppValidator.isValidDate('2025-01-12');                // true (matches yyyy-MM-dd)
  /// ```
  static bool isValidDate(
    String value, {
    String? format,
    String? locale,
  }) {
    final formats = format != null ? [format] : DateFormats.commonDateOnly;
    for (final pattern in formats) {
      if (_tryParseStrict(value, pattern, locale)) return true;
    }
    return false;
  }

  /// Validates that [value] is a date-time string in [format]
  /// (defaults to ISO 8601 family from [DateFormats.commonDateTime]).
  static bool isValidDateTime(
    String value, {
    String? format,
    String? locale,
  }) {
    final formats = format != null ? [format] : DateFormats.commonDateTime;
    for (final pattern in formats) {
      if (_tryParseStrict(value, pattern, locale)) return true;
    }
    // ISO 8601 fallback
    return DateTime.tryParse(value) != null;
  }

  static bool _tryParseStrict(String value, String pattern, String? locale) {
    try {
      final parsed = DateFormat(pattern, locale).parseStrict(value);
      // Round-trip ensures month/day overflow gets caught.
      final formatted = DateFormat(pattern, locale).format(parsed);
      return formatted == value;
    } catch (_) {
      return false;
    }
  }

  /// Validates whether [value] is a valid email address.
  static bool isValidEmail(String value) => _email.hasMatch(value);

  /// Validates whether [value] is a valid URL.
  static bool isValidUrl(String value) => _url.hasMatch(value);

  /// Validates phone numbers in E.164 format (`+xxxxxxxxxx`).
  static bool isValidPhoneNumber(String value) => _phoneE164.hasMatch(value);

  /// At least 8 chars, with upper, lower, digit and special character.
  static bool isStrongPassword(String value) => _strongPassword.hasMatch(value);
}
