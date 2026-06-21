/// Categorizes data sources by their origin or access method.
/// 
/// Used to determine how to load or access data (from assets, network, files, etc.).
enum DataSourceType {
  /// Data is loaded from an app asset (bundled with the app).
  asset,
  /// Data is fetched from a network URL (http or https).
  network,
  /// Data is loaded from a local file.
  file,
  /// Data is accessed via a content:// URI (typically on Android).
  contentUri,
  /// Data is a base64-encoded string.
  base64,
  /// The data source type could not be determined.
  unknown;

  /// Detects the source type from a [path] string.
  static DataSourceType fromPath(String path) {
    final uri = Uri.tryParse(path);
    if (uri == null) return DataSourceType.unknown;
    return switch (uri.scheme) {
      'http' || 'https' => DataSourceType.network,
      'file' || '' => DataSourceType.file,
      'content' => DataSourceType.contentUri,
      'data' => DataSourceType.base64,
      'asset' => DataSourceType.asset,
      _ => DataSourceType.unknown,
    };
  }
}
