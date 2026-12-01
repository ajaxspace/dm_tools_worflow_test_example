/// Returns the integers from [start] up to [end] exclusive, in ascending order.
///
/// Returns an empty list when [start] >= [end].
List<int> rangeOf(int start, int end) {
  if (start >= end) return const [];
  return List<int>.generate(end - start, (i) => start + i);
}
