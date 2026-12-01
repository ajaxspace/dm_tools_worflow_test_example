/// Counts the runs of non-whitespace characters in [s] (words).
///
/// Words are separated by one or more whitespace characters (spaces, tabs or
/// newlines); consecutive separators count as a single one. Punctuation is
/// never a separator, so `don't` is one word. Returns 0 for an empty or
/// whitespace-only string.
int countWords(String s) {
  final trimmed = s.trim();
  if (trimmed.isEmpty) return 0;
  return trimmed.split(RegExp(r'\s+')).length;
}
