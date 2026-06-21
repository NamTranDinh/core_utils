/// Integer HTTP status and duration helpers on [int].
extension IntExtension on int {
  /// Returns `true` for HTTP success status codes (200-299).
  bool get isHttpSuccess => this >= 200 && this < 300;

  /// Creates a [Duration] from this value interpreted as milliseconds.
  Duration get milliseconds => Duration(milliseconds: this);

  /// Creates a [Duration] from this value interpreted as seconds.
  Duration get seconds => Duration(seconds: this);

  /// Creates a [Duration] from this value interpreted as minutes.
  Duration get minutes => Duration(minutes: this);

  /// Creates a [Duration] from this value interpreted as hours.
  Duration get hours => Duration(hours: this);

  /// Creates a [Duration] from this value interpreted as days.
  Duration get days => Duration(days: this);
}

/// Null-safe HTTP status checker on nullable [int].
extension NullableIntExtension on int? {
  /// Returns `true` if this is an HTTP success code (200-299), `false` otherwise.
  bool get isHttpSuccess => this != null && this! >= 200 && this! < 300;
}

/// Numeric range checking on [num].
extension NumExtension on num {
  /// Checks whether this value is between [min] and [max].
  /// 
  /// By default, the range is inclusive. Set [inclusive] to `false` for exclusive bounds.
  /// 
  /// Example: `5.isBetween(0, 10)` returns `true`.
  bool isBetween(num min, num max, {bool inclusive = true}) =>
      inclusive ? this >= min && this <= max : this > min && this < max;
}
