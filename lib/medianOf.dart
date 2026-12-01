/// Returns the median of [xs] as a [double].
///
/// Sorts a copy of [xs], so the input list is never mutated: an odd count
/// returns the middle element; an even count returns the mean of the two
/// middle elements.
///
/// Throws [ArgumentError] if [xs] is empty.
double medianOf(List<int> xs) {
  if (xs.isEmpty) {
    throw ArgumentError.value(xs, 'xs', 'must not be empty');
  }
  final sorted = [...xs]..sort();
  final mid = sorted.length ~/ 2;
  if (sorted.length.isOdd) return sorted[mid].toDouble();
  return (sorted[mid - 1] + sorted[mid]) / 2;
}
