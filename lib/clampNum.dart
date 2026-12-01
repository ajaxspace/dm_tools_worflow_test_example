/// Clamps [n] to the inclusive range [`min`, `max`].
///
/// Returns [min] when [n] is below it, [max] when [n] is above it, and [n]
/// itself otherwise.
num clampNum(num n, num min, num max) {
  if (n < min) return min;
  if (n > max) return max;
  return n;
}
