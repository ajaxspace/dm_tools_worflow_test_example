/// Returns a new list with the elements of [xs] rotated left by [k] positions.
///
/// The element at index `i` moves to index `(i - k) mod length`, so rotating
/// `[1, 2, 3, 4, 5]` left by 2 yields `[3, 4, 5, 1, 2]`.
///
/// [k] larger than the length wraps around via modulo. A negative [k] is
/// treated as a left rotation by `k mod length` (Dart's `%` is non-negative
/// for a positive modulus), which is equivalent to rotating right by the
/// same magnitude: `rotateOf(xs, -2)` yields the same list as rotating
/// `[xs.last, ...]` two steps right.
///
/// The input list is never modified; a new list is always returned, even
/// when [k] is zero. An empty input yields an empty list.
List<int> rotateOf(List<int> xs, int k) {
  final n = xs.length;
  if (n == 0) return <int>[];
  final shift = k % n;
  if (shift == 0) return List<int>.of(xs);
  return [for (var i = 0; i < n; i++) xs[(i + shift) % n]];
}
