extension MapExtension<K, V> on Map<K, V> {
  Iterable<T> mapIndexed<T>(T Function(int index, K key, V value) f) {
    var i = 0;
    return entries.map((e) => f(i++, e.key, e.value));
  }

  /// Builds a `?key=value&key2=value2` query string from this map.
  /// Returns empty string if the map is empty.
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

extension NullableMapExtension<K, V> on Map<K, V>? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  bool get isNotNullOrEmpty => !isNullOrEmpty;
}
