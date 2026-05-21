/// Common `intl` [DateFormat] patterns, grouped by category.
///
/// Use these constants instead of magic strings to keep formats consistent
/// across your app and to avoid typos:
///
/// ```dart
/// DateFormat(DateFormats.ddMMyyyy).format(DateTime.now());
/// AppValidator.isValidDate(value, format: DateFormats.yyyyMMdd);
/// ```
class DateFormats {
  DateFormats._();

  // ── Date only ──────────────────────────────────────────────────────────────
  static const String ddMMyyyySlash = 'dd/MM/yyyy';
  static const String ddMMyyyyDash = 'dd-MM-yyyy';
  static const String ddMMyyyyDot = 'dd.MM.yyyy';
  static const String yyyyMMddSlash = 'yyyy/MM/dd';
  static const String yyyyMMddDash = 'yyyy-MM-dd';
  static const String MMddyyyySlash = 'MM/dd/yyyy';
  static const String MMddyyyyDash = 'MM-dd-yyyy';
  static const String ddMMMyyyy = 'dd MMM yyyy';
  static const String MMMddyyyy = 'MMM dd, yyyy';
  static const String ddMMMMyyyy = 'dd MMMM yyyy';
  static const String EEEddMMMyyyy = 'EEE, dd MMM yyyy';

  // Aliases (most common defaults).
  static const String ddMMyyyy = ddMMyyyySlash;
  static const String yyyyMMdd = yyyyMMddDash;

  // ── Time only ──────────────────────────────────────────────────────────────
  static const String HHmm = 'HH:mm';
  static const String HHmmss = 'HH:mm:ss';
  static const String hhmmA = 'hh:mm a';
  static const String hhmmssA = 'hh:mm:ss a';

  // ── Date + time ────────────────────────────────────────────────────────────
  static const String ddMMyyyyHHmm = 'dd/MM/yyyy HH:mm';
  static const String ddMMyyyyHHmmss = 'dd/MM/yyyy HH:mm:ss';
  static const String yyyyMMddHHmm = 'yyyy-MM-dd HH:mm';
  static const String yyyyMMddHHmmss = 'yyyy-MM-dd HH:mm:ss';
  static const String HHmmDdMMyyyy = 'HH:mm dd/MM/yyyy';

  // ── ISO 8601 ───────────────────────────────────────────────────────────────
  static const String iso8601 = "yyyy-MM-dd'T'HH:mm:ss";
  static const String iso8601Millis = "yyyy-MM-dd'T'HH:mm:ss.SSS";
  static const String iso8601WithTz = "yyyy-MM-dd'T'HH:mm:ss.SSSZ";

  /// All date-only patterns supported by [AppValidator.isValidDate] when no
  /// explicit format is provided.
  static const List<String> commonDateOnly = [
    ddMMyyyySlash,
    ddMMyyyyDash,
    ddMMyyyyDot,
    yyyyMMddSlash,
    yyyyMMddDash,
    MMddyyyySlash,
    MMddyyyyDash,
  ];

  /// All date-time patterns supported by [AppValidator.isValidDateTime] when no
  /// explicit format is provided.
  static const List<String> commonDateTime = [
    iso8601WithTz,
    iso8601Millis,
    iso8601,
    yyyyMMddHHmmss,
    yyyyMMddHHmm,
    ddMMyyyyHHmmss,
    ddMMyyyyHHmm,
  ];
}
