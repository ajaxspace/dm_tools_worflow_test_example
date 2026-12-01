/// Returns the arithmetic mean of [xs] as a double (true division, no
/// integer rounding).
///
/// Throws [ArgumentError] if [xs] is empty.
double averageOf(List<int> xs) {
  if (xs.isEmpty) throw ArgumentError.value(xs, 'xs', 'must not be empty');
  return xs.fold<int>(0, (a, b) => a + b) / xs.length;
}
