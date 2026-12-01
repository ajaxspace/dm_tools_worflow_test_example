/// Returns a new list with duplicate elements of [xs] removed, keeping the
/// FIRST occurrence of every element and preserving its original order.
///
/// The input list is not modified.
List<int> uniqueOf(List<int> xs) {
  final seen = <int>{};
  final result = <int>[];
  for (final x in xs) {
    if (seen.add(x)) result.add(x);
  }
  return result;
}
