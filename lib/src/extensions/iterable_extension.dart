extension IterableExtension<E> on Iterable<E> {
  /// Iterates with index. Example:
  /// ```dart
  /// list.mapIndexed((i, e) => '$i: $e');
  /// ```
  Iterable<T> mapIndexed<T>(T Function(int index, E element) f) {
    var i = 0;
    return map((e) => f(i++, e));
  }

  E? get firstOrNull => isEmpty ? null : first;

  E? get lastOrNull => isEmpty ? null : last;

  E? firstWhereOrNull(bool Function(E) test) {
    for (final element in this) {
      if (test(element)) return element;
    }
    return null;
  }

  /// Groups the elements by the value returned by [keyOf].
  Map<K, List<E>> groupBy<K>(K Function(E) keyOf) {
    final result = <K, List<E>>{};
    for (final element in this) {
      result.putIfAbsent(keyOf(element), () => <E>[]).add(element);
    }
    return result;
  }

  /// Returns a new list with duplicates removed based on the [keyOf] selector.
  List<E> distinctBy<K>(K Function(E) keyOf) {
    final seen = <K>{};
    return where((e) => seen.add(keyOf(e))).toList();
  }
}

extension NullableIterableExtension<E> on Iterable<E>? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  bool get isNotNullOrEmpty => !isNullOrEmpty;
}

extension ListExtension<E> on List<E> {
  /// Splits the list into chunks of size [size].
  List<List<E>> chunked(int size) {
    if (size <= 0) throw ArgumentError('size must be > 0');
    final result = <List<E>>[];
    for (var i = 0; i < length; i += size) {
      result.add(sublist(i, i + size > length ? length : i + size));
    }
    return result;
  }

  /// Toggle an element: remove if exists (by [equals]), otherwise add.
  void toggle(E element, {bool Function(E a, E b)? equals}) {
    final eq = equals ?? (a, b) => a == b;
    final idx = indexWhere((e) => eq(e, element));
    if (idx == -1) {
      add(element);
    } else {
      removeAt(idx);
    }
  }
}

extension SetExtension<E> on Set<E> {
  /// Toggle an element: remove if exists, otherwise add.
  void toggle(E element) {
    if (!add(element)) remove(element);
  }
}
