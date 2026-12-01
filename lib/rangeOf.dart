/// Returns the integers from [start] up to [end] exclusive, in ascending order.
///
/// Returns an empty list when [start] >= [end].
///
/// The returned list is always growable, whether the range is empty or not.
List<int> rangeOf(int start, int end) {
  if (start >= end) return <int>[];
  return List<int>.generate(end - start, (i) => start + i);
}
