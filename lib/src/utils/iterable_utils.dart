import 'dart:math';

/// Helper class for collection operations.
class IterableUtils {
  IterableUtils._();

  static final _random = Random.secure();

  /// Returns a random element from [iterable]. Throws if empty.
  static T randomItem<T>(Iterable<T> iterable) {
    if (iterable.isEmpty) throw RangeError('iterable must not be empty');
    return iterable.elementAt(_random.nextInt(iterable.length));
  }

  /// Splits [list] into sublists of [size] elements.
  static List<List<T>> chunk<T>(List<T> list, int size) {
    if (size <= 0) throw ArgumentError('size must be > 0');
    final result = <List<T>>[];
    for (var i = 0; i < list.length; i += size) {
      result.add(list.sublist(i, min(list.length, i + size)));
    }
    return result;
  }

  /// Zips two iterables together pairwise.
  /// `zip([1,2,3], ['a','b','c'])` yields `[(1,'a'), (2,'b'), (3,'c')]`.
  static Iterable<(A, B)> zip<A, B>(Iterable<A> a, Iterable<B> b) sync* {
    final ia = a.iterator;
    final ib = b.iterator;
    while (ia.moveNext() && ib.moveNext()) {
      yield (ia.current, ib.current);
    }
  }
}
