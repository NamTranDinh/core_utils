/// Map iteration and conversion helpers on [Map].
extension MapExtension<K, V> on Map<K, V> {
  /// Maps map entries with their index.
  /// 
  /// Example:
  /// ```dart
  /// {'a': 1, 'b': 2}.mapIndexed((i, k, v) => '$i: $k=$v');
  /// ```
  Iterable<T> mapIndexed<T>(T Function(int index, K key, V value) f) {
    var i = 0;
    return entries.map((e) => f(i++, e.key, e.value));
  }

  /// Builds a query string from this map (format: `?key=value&key2=value2`).
  /// 
  /// Returns an empty string if the map is empty.
  /// Set [encode] to `false` to skip URL encoding of keys and values.
  /// 
  /// Example:
  /// ```dart
  /// {'name': 'John', 'age': '30'}.toQueryString()
  /// // Returns: '?name=John&age=30'
  /// ```
  String toQueryString({bool encode = true}) {
    if (isEmpty) return '';
    final pairs = entries.map((e) {
      final key = encode ? Uri.encodeQueryComponent(e.key.toString()) : e.key;
      final val =
          encode ? Uri.encodeQueryComponent(e.value.toString()) : e.value;
      return '$key=$val';
    });
    return '?${pairs.join('&')}';
  }
}

/// Null-safe helper properties for [Map].
extension NullableMapExtension<K, V> on Map<K, V>? {
  /// Whether this map is `null` or empty.
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// Whether this map is not `null` and not empty.
  bool get isNotNullOrEmpty => !isNullOrEmpty;
}
