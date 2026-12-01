/// Cuts [s] down to at most [max] code points, appending `…` (U+2026) when a
/// cut is needed.
///
/// Length is measured in code points (runes), not UTF-16 code units, so the
/// cut always lands on a rune boundary and surrogate pairs stay intact.
///
/// Returns [s] unchanged when its length is at most [max]. Otherwise returns
/// the first `max - 1` code points of [s] followed by a single `…`, so the
/// result is exactly [max] code points long. Truncating a non-empty string to
/// `max == 0` yields an empty string.
///
/// Throws [ArgumentError] if [max] is negative.
String truncate(String s, int max) {
  if (max < 0) throw ArgumentError.value(max, 'max', 'must be non-negative');
  final runes = s.runes.toList();
  if (runes.length <= max) return s;
  if (max == 0) return '';
  return String.fromCharCodes(runes.take(max - 1)) + '…';
}
