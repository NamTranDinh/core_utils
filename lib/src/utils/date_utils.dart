import 'package:intl/intl.dart';
import 'package:timezone/timezone.dart' as tz;

import '../constants/date_formats.dart';

/// Date/time helper functions.
class DateTimeUtils {
  DateTimeUtils._();

  /// Converts a timestamp (seconds or milliseconds) to a [DateTime] (UTC).
  /// Auto-detects unit by the number of digits.
  static DateTime fromTimestamp(int timestamp, {bool isUtc = true}) {
    final ms = timestamp.toString().length >= 13 ? timestamp : timestamp * 1000;
    return DateTime.fromMillisecondsSinceEpoch(ms, isUtc: isUtc);
  }

  /// Converts a [DateTime] to seconds-since-epoch.
  static int toTimestampSeconds(DateTime dateTime) =>
      dateTime.millisecondsSinceEpoch ~/ 1000;

  /// Converts a UTC ISO string to local time using a fixed [offsetHours].
  static DateTime utcToLocal(String utcIso, int offsetHours) {
    final utc = DateTime.parse(utcIso);
    return utc.add(Duration(hours: offsetHours));
  }

  /// ISO 8601 calendar week.
  static int calendarWeek(DateTime date) {
    final diff = date.difference(DateTime(date.year));
    return ((diff.inDays - date.weekday + 10) / 7).floor();
  }

  /// Formats [dateTime] with [pattern]. Defaults to current time and
  /// [DateFormats.ddMMyyyy].
  static String format({
    DateTime? dateTime,
    String pattern = DateFormats.ddMMyyyy,
    String? locale,
  }) =>
      DateFormat(pattern, locale).format(dateTime ?? DateTime.now());

  /// Parses [input] using [pattern]. Returns `null` on failure.
  static DateTime? tryParse(String input, {String? pattern, String? locale}) {
    try {
      if (pattern == null) return DateTime.parse(input);
      return DateFormat(pattern, locale).parse(input);
    } catch (_) {
      return null;
    }
  }

  /// Generates time slot strings between [start] and [end] every [stepMinutes].
  ///
  /// Example:
  /// ```dart
  /// generateTimeSlots(
  ///   start: DateTime(2024,1,1,10),
  ///   end: DateTime(2024,1,1,12),
  ///   stepMinutes: 30,
  /// );
  /// // → [10:00 AM, 10:30 AM, 11:00 AM, 11:30 AM, 12:00 PM]
  /// ```
  static List<String> generateTimeSlots({
    required DateTime start,
    required DateTime end,
    required int stepMinutes,
    String pattern = 'hh:mm a',
    String locale = 'en_US',
  }) {
    if (stepMinutes <= 0) {
      throw ArgumentError('stepMinutes must be > 0');
    }
    final formatter = DateFormat(pattern, locale);
    final result = <String>[];
    var current = start;
    while (!current.isAfter(end)) {
      result.add(formatter.format(current));
      current = current.add(Duration(minutes: stepMinutes));
    }
    return result;
  }

  /// First day of the week containing [date] (Monday-based).
  static DateTime startOfWeek(DateTime date) {
    final d = date.subtract(Duration(days: date.weekday - 1));
    return DateTime(d.year, d.month, d.day);
  }

  /// Last day of the week containing [date] (Sunday-based).
  static DateTime endOfWeek(DateTime date) {
    final d = date.add(Duration(days: DateTime.daysPerWeek - date.weekday));
    return DateTime(d.year, d.month, d.day, 23, 59, 59);
  }

  /// Human-readable "time ago" string (`Just now`, `5 minutes ago`, ...).
  /// Falls back to formatted date for older values.
  static String timeAgo(
    DateTime dateTime, {
    String fallbackPattern = DateFormats.yyyyMMddHHmm,
  }) {
    final diff = DateTime.now().difference(dateTime);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inHours < 1) {
      return '${diff.inMinutes} minute${diff.inMinutes > 1 ? 's' : ''} ago';
    }
    if (diff.inDays < 1) {
      return '${diff.inHours} hour${diff.inHours > 1 ? 's' : ''} ago';
    }
    if (diff.inDays < 7) {
      return '${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago';
    }
    return DateFormat(fallbackPattern).format(dateTime);
  }

  /// Converts [date] to a specific IANA timezone (e.g. `Asia/Singapore`).
  /// Requires `timezone` database initialization via `tz_data.initializeTimeZones()`.
  static tz.TZDateTime toTimeZone(DateTime date, String timeZoneName) {
    final location = tz.getLocation(timeZoneName);
    return tz.TZDateTime.from(date, location);
  }
}
