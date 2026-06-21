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
  /// Date format: dd/MM/yyyy (e.g., 15/01/2025).
  static const String ddMMyyyySlash = 'dd/MM/yyyy';
  /// Date format: dd-MM-yyyy (e.g., 15-01-2025).
  static const String ddMMyyyyDash = 'dd-MM-yyyy';
  /// Date format: dd.MM.yyyy (e.g., 15.01.2025).
  static const String ddMMyyyyDot = 'dd.MM.yyyy';
  /// Date format: yyyy/MM/dd (e.g., 2025/01/15).
  static const String yyyyMMddSlash = 'yyyy/MM/dd';
  /// Date format: yyyy-MM-dd (e.g., 2025-01-15).
  static const String yyyyMMddDash = 'yyyy-MM-dd';
  /// Date format: MM/dd/yyyy (e.g., 01/15/2025).
  // ignore: constant_identifier_names
  static const String MMddyyyySlash = 'MM/dd/yyyy';
  /// Date format: MM-dd-yyyy (e.g., 01-15-2025).
  // ignore: constant_identifier_names
  static const String MMddyyyyDash = 'MM-dd-yyyy';
  /// Date format: dd MMM yyyy (e.g., 15 Jan 2025).
  // ignore: constant_identifier_names
  static const String ddMMMyyyy = 'dd MMM yyyy';
  /// Date format: MMM dd, yyyy (e.g., Jan 15, 2025).
  // ignore: constant_identifier_names
  static const String MMMddyyyy = 'MMM dd, yyyy';
  /// Date format: dd MMMM yyyy (e.g., 15 January 2025).
  static const String ddMMMMyyyy = 'dd MMMM yyyy';
  /// Date format: EEE, dd MMM yyyy (e.g., Wed, 15 Jan 2025).
  // ignore: constant_identifier_names
  static const String EEEddMMMyyyy = 'EEE, dd MMM yyyy';

  // Aliases (most common defaults).
  /// Alias for [ddMMyyyySlash]. Default date format.
  static const String ddMMyyyy = ddMMyyyySlash;
  /// Alias for [yyyyMMddDash]. Default ISO date format.
  static const String yyyyMMdd = yyyyMMddDash;

  // ── Time only ──────────────────────────────────────────────────────────────
  /// Time format: HH:mm (e.g., 14:30).
  // ignore: constant_identifier_names
  static const String HHmm = 'HH:mm';
  /// Time format: HH:mm:ss (e.g., 14:30:45).
  // ignore: constant_identifier_names
  static const String HHmmss = 'HH:mm:ss';
  /// Time format: hh:mm a (12-hour, e.g., 02:30 PM).
  static const String hhmmA = 'hh:mm a';
  /// Time format: hh:mm:ss a (12-hour with seconds, e.g., 02:30:45 PM).
  static const String hhmmssA = 'hh:mm:ss a';

  // ── Date + time ────────────────────────────────────────────────────────────
  /// Date-time format: dd/MM/yyyy HH:mm (e.g., 15/01/2025 14:30).
  static const String ddMMyyyyHHmm = 'dd/MM/yyyy HH:mm';
  /// Date-time format: dd/MM/yyyy HH:mm:ss (e.g., 15/01/2025 14:30:45).
  static const String ddMMyyyyHHmmss = 'dd/MM/yyyy HH:mm:ss';
  /// Date-time format: yyyy-MM-dd HH:mm (e.g., 2025-01-15 14:30).
  static const String yyyyMMddHHmm = 'yyyy-MM-dd HH:mm';
  /// Date-time format: yyyy-MM-dd HH:mm:ss (e.g., 2025-01-15 14:30:45).
  static const String yyyyMMddHHmmss = 'yyyy-MM-dd HH:mm:ss';
  /// Date-time format: HH:mm dd/MM/yyyy (e.g., 14:30 15/01/2025).
  // ignore: constant_identifier_names
  static const String HHmmDdMMyyyy = 'HH:mm dd/MM/yyyy';

  // ── ISO 8601 ───────────────────────────────────────────────────────────────
  /// ISO 8601 format without timezone (e.g., 2025-01-15T14:30:45).
  static const String iso8601 = "yyyy-MM-dd'T'HH:mm:ss";
  /// ISO 8601 format with milliseconds (e.g., 2025-01-15T14:30:45.123).
  static const String iso8601Millis = "yyyy-MM-dd'T'HH:mm:ss.SSS";
  /// ISO 8601 format with timezone (e.g., 2025-01-15T14:30:45.123Z).
  static const String iso8601WithTz = "yyyy-MM-dd'T'HH:mm:ss.SSSZ";

  /// All date-only patterns supported by [AppValidator.isValidDate] when no
  /// explicit format is provided. Used for flexible date validation.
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
  /// explicit format is provided. Used for flexible date-time validation.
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
