/// Centers [s] in a field of [width] code points by padding both sides with
/// the first character of [fill].
///
/// Length is measured in code points (runes), not UTF-16 code units, so the
/// padding always lands on rune boundaries and surrogate pairs stay intact —
/// the same convention as [truncate].
///
/// When the padding total is odd, the extra character goes on the RIGHT, so
/// the result is always exactly [width] code points long. Returns [s]
/// unchanged when its length is at least [width].
///
/// Throws [ArgumentError] if [fill] is empty.
String padCenter(String s, int width, String fill) {
  if (fill.isEmpty) {
    throw ArgumentError.value(fill, 'fill', 'must not be empty');
  }
  final runes = s.runes.toList();
  if (width <= runes.length) return s;
  final c = fill.runes.first;
  final padding = width - runes.length;
  final left = padding ~/ 2;
  final right = padding - left;
  return String.fromCharCodes(List.filled(left, c)) +
      s +
      String.fromCharCodes(List.filled(right, c));
}
