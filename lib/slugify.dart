/// Turns [s] into a URL slug: lowercases it, replaces every run of
/// characters that are not ASCII letters or digits with a single `-`, and
/// trims leading/trailing dashes. An input with no alphanumeric characters
/// becomes an empty string.
String slugify(String s) {
  final buffer = StringBuffer();
  var pendingDash = false;
  for (final rune in s.runes) {
    if ((rune >= 0x30 && rune <= 0x39) ||
        (rune >= 0x41 && rune <= 0x5A) ||
        (rune >= 0x61 && rune <= 0x7A)) {
      if (pendingDash && buffer.isNotEmpty) buffer.write('-');
      pendingDash = false;
      buffer.writeCharCode(rune >= 0x41 && rune <= 0x5A ? rune + 0x20 : rune);
    } else {
      pendingDash = true;
    }
  }
  return buffer.toString();
}
