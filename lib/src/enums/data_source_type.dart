enum DataSourceType {
  asset,
  network,
  file,
  contentUri,
  base64,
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
