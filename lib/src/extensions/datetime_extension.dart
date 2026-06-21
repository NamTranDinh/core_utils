import 'package:intl/intl.dart';

import '../constants/date_formats.dart';

/// Convenient date/time checks and operations on [DateTime].
extension DateTimeExtension on DateTime {
  /// Whether this date is today (checks calendar date only, not time).
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Whether this date is yesterday (checks calendar date only).
  bool get isYesterday {
    final y = DateTime.now().subtract(const Duration(days: 1));
    return year == y.year && month == y.month && day == y.day;
  }

  /// Whether this date is tomorrow (checks calendar date only).
  bool get isTomorrow {
    final t = DateTime.now().add(const Duration(days: 1));
    return year == t.year && month == t.month && day == t.day;
  }

  /// Whether this date falls on a weekend (Saturday or Sunday).
  bool get isWeekend =>
      weekday == DateTime.saturday || weekday == DateTime.sunday;

  /// Returns a [DateTime] at the start of this day (00:00:00).
  DateTime get startOfDay => DateTime(year, month, day);

  /// Returns a [DateTime] at the end of this day (23:59:59.999).
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);

  /// Returns a [DateTime] at the start of this month.
  DateTime get startOfMonth => DateTime(year, month);

  /// Returns a [DateTime] at the end of this month (23:59:59.999).
  DateTime get endOfMonth => DateTime(year, month + 1, 0, 23, 59, 59, 999);

  /// Calculates the number of calendar days between this and [other].
  /// 
  /// The result ignores time-of-day; only dates are compared.
  /// Positive result means [other] is after this date.
  /// 
  /// Example: `DateTime(2025, 1, 10).daysBetween(DateTime(2025, 1, 15))` returns 5.
  int daysBetween(DateTime other) {
    final a = startOfDay;
    final b = other.startOfDay;
    return b.difference(a).inDays;
  }

  /// Formats this datetime with [pattern] (defaults to [DateFormats.ddMMyyyy]).
  /// 
  /// Optionally specify a [locale] for locale-specific formatting.
  /// 
  /// Example: `DateTime.now().format(DateFormats.yyyyMMdd)` returns `'2025-01-15'`.
  String format([String pattern = DateFormats.ddMMyyyy, String? locale]) =>
      DateFormat(pattern, locale).format(this);
}
