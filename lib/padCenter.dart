/// Centers [s] in a field of [width] characters by padding both sides with
/// the first character of [fill].
///
/// When the padding total is odd, the extra character goes on the RIGHT, so
/// the result is always exactly [width] characters long. Returns [s]
/// unchanged when its length is at least [width].
///
/// Throws [ArgumentError] if [fill] is empty.
String padCenter(String s, int width, String fill) {
  if (width <= s.length) return s;
  if (fill.isEmpty) {
    throw ArgumentError.value(fill, 'fill', 'must not be empty');
  }
  final c = fill[0];
  final padding = width - s.length;
  final left = padding ~/ 2;
  final right = padding - left;
  return c * left + s + c * right;
}
