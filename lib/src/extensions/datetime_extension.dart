import 'package:intl/intl.dart';

import '../constants/date_formats.dart';

extension DateTimeExtension on DateTime {
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isYesterday {
    final y = DateTime.now().subtract(const Duration(days: 1));
    return year == y.year && month == y.month && day == y.day;
  }

  bool get isTomorrow {
    final t = DateTime.now().add(const Duration(days: 1));
    return year == t.year && month == t.month && day == t.day;
  }

  bool get isWeekend =>
      weekday == DateTime.saturday || weekday == DateTime.sunday;

  DateTime get startOfDay => DateTime(year, month, day);

  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);

  DateTime get startOfMonth => DateTime(year, month);

  DateTime get endOfMonth => DateTime(year, month + 1, 0, 23, 59, 59, 999);

  /// Days difference (calendar days, ignoring time).
  int daysBetween(DateTime other) {
    final a = startOfDay;
    final b = other.startOfDay;
    return b.difference(a).inDays;
  }

  /// Formats with [pattern], defaults to [DateFormats.ddMMyyyy].
  String format([String pattern = DateFormats.ddMMyyyy, String? locale]) =>
      DateFormat(pattern, locale).format(this);
}
