/// Returns [s] with every letter's case flipped: uppercase letters become
/// lowercase and lowercase letters become uppercase. Non-letters (digits,
/// punctuation, whitespace) are unchanged.
///
/// Iterates code points (runes) rather than UTF-16 code units, so characters
/// without case — including anything outside the basic multilingual plane —
/// pass through untouched.
String swapCase(String s) {
  final out = StringBuffer();
  for (final rune in s.runes) {
    final ch = String.fromCharCode(rune);
    final lower = ch.toLowerCase();
    final upper = ch.toUpperCase();
    out.write(lower == upper ? ch : (ch == lower ? upper : lower));
  }
  return out.toString();
}
