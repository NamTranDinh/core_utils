extension IntExtension on int {
  /// Returns `true` for HTTP success status codes (200, 201, 202, 204).
  bool get isHttpSuccess => this >= 200 && this < 300;

  Duration get milliseconds => Duration(milliseconds: this);

  Duration get seconds => Duration(seconds: this);

  Duration get minutes => Duration(minutes: this);

  Duration get hours => Duration(hours: this);

  Duration get days => Duration(days: this);
}

extension NullableIntExtension on int? {
  bool get isHttpSuccess => this != null && this! >= 200 && this! < 300;
}

extension NumExtension on num {
  bool isBetween(num min, num max, {bool inclusive = true}) =>
      inclusive ? this >= min && this <= max : this > min && this < max;
}
