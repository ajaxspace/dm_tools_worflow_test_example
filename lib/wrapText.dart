/// Greedily wraps [s] into lines of at most [width] characters.
///
/// Splits [s] on whitespace and packs the words into lines, joined by
/// single spaces, filling each line as far as [width] allows before
/// starting the next one. A word longer than [width] occupies its own
/// line, uncut.
///
/// Returns the lines in order; empty input yields an empty list. Runs of
/// whitespace (including tabs and newlines) collapse into the single
/// spaces that join the words.
///
/// Throws [ArgumentError] if [width] is not positive.
List<String> wrapText(String s, int width) {
  if (width <= 0) throw ArgumentError.value(width, 'width', 'must be positive');
  final lines = <String>[];
  var line = '';
  for (final word in s.split(RegExp(r'\s+'))) {
    if (word.isEmpty) continue;
    if (line.isEmpty) {
      line = word;
    } else if (line.length + 1 + word.length <= width) {
      line = '$line $word';
    } else {
      lines.add(line);
      line = word;
    }
  }
  if (line.isNotEmpty) lines.add(line);
  return lines;
}
