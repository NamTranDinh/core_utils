/// Iterable manipulation and iteration helpers on [Iterable].
extension IterableExtension<E> on Iterable<E> {
  /// Maps elements with their index.
  /// 
  /// Example:
  /// ```dart
  /// ['a', 'b', 'c'].mapIndexed((i, e) => '$i: $e'); // ['0: a', '1: b', '2: c']
  /// ```
  Iterable<T> mapIndexed<T>(T Function(int index, E element) f) {
    var i = 0;
    return map((e) => f(i++, e));
  }

  /// Returns the first element or `null` if the iterable is empty.
  E? get firstOrNull => isEmpty ? null : first;

  /// Returns the last element or `null` if the iterable is empty.
  E? get lastOrNull => isEmpty ? null : last;

  /// Returns the first element matching [test], or `null` if none found.
  E? firstWhereOrNull(bool Function(E) test) {
    for (final element in this) {
      if (test(element)) return element;
    }
    return null;
  }

  /// Groups elements by the key returned by [keyOf].
  /// 
  /// Example:
  /// ```dart
  /// users.groupBy((u) => u.role);
  /// ```
  Map<K, List<E>> groupBy<K>(K Function(E) keyOf) {
    final result = <K, List<E>>{};
    for (final element in this) {
      result.putIfAbsent(keyOf(element), () => <E>[]).add(element);
    }
    return result;
  }

  /// Returns a list with duplicates removed based on the [keyOf] selector.
  /// 
  /// Example:
  /// ```dart
  /// users.distinctBy((u) => u.email);
  /// ```
  List<E> distinctBy<K>(K Function(E) keyOf) {
    final seen = <K>{};
    return where((e) => seen.add(keyOf(e))).toList();
  }
}

/// Null-safe helper properties for [Iterable].
extension NullableIterableExtension<E> on Iterable<E>? {
  /// Whether this iterable is `null` or empty.
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// Whether this iterable is not `null` and not empty.
  bool get isNotNullOrEmpty => !isNullOrEmpty;
}

/// List manipulation helpers on [List].
extension ListExtension<E> on List<E> {
  /// Splits the list into chunks of size [size].
  /// 
  /// Throws [ArgumentError] if [size] is <= 0.
  /// 
  /// Example: `[1, 2, 3, 4, 5].chunked(2)` returns `[[1, 2], [3, 4], [5]]`.
  List<List<E>> chunked(int size) {
    if (size <= 0) throw ArgumentError('size must be > 0');
    final result = <List<E>>[];
    for (var i = 0; i < length; i += size) {
      result.add(sublist(i, i + size > length ? length : i + size));
    }
    return result;
  }

  /// Toggles an element in the list.
  /// 
  /// If the element exists (by [equals]), removes it; otherwise adds it.
  /// [equals] defaults to standard equality comparison.
  /// 
  /// Example: `list.toggle(5)` adds 5 if absent or removes it if present.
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

/// Set manipulation helpers on [Set].
extension SetExtension<E> on Set<E> {
  /// Toggles an element in the set.
  /// 
  /// If the element exists, removes it; otherwise adds it.
  /// 
  /// Example: `set.toggle(5)` adds 5 if absent or removes it if present.
  void toggle(E element) {
    if (!add(element)) remove(element);
  }
}
