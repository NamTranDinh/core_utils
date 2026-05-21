/// Helpers for working with [Duration] formatting.
class DurationUtils {
  DurationUtils._();

  /// Formats [milliseconds] as `HH:MM:SS` (or `MM:SS` when under an hour).
  ///
  /// Example: `formatMs(11596473)` → `"03:13:16"`.
  static String formatMs(int milliseconds) =>
      format(Duration(milliseconds: milliseconds));

  /// Formats a [Duration] as `HH:MM:SS` (or `MM:SS` when under an hour).
  static String format(Duration duration) {
    String two(int n) => n.toString().padLeft(2, '0');
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    if (hours > 0) {
      return '${two(hours)}:${two(minutes)}:${two(seconds)}';
    }
    return '${two(minutes)}:${two(seconds)}';
  }
}
