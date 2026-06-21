/// Represents network connection speed categories.
///
/// Used to categorize or respond to different network conditions, typically
/// determined by actual download/upload speeds or signal strength.
enum NetworkSpeedType {
  /// Very fast connection (typically >= 10 Mbps).
  veryFast,
  /// Fast connection (typically 1-10 Mbps).
  fast,
  /// Slow connection (typically < 1 Mbps).
  slow,
  /// No network connection available.
  offline,
}
