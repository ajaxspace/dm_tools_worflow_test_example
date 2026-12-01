/// Returns the first even element of [xs], or null when there is none
/// (or the list is empty).
int? firstEven(List<int> xs) {
  for (final x in xs) {
    if (x.isEven) return x;
  }
  return null;
}
