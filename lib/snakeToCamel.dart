/// Converts [s] from `snake_case` to `camelCase`: every underscore that is not
/// the first character is removed and the character following it is uppercased;
/// all other characters are unchanged.
///
/// A leading underscore is kept as-is (and still uppercases the character
/// after it); a trailing underscore is removed and uppercases the preceding
/// character instead.
String snakeToCamel(String s) {
  final out = StringBuffer();
  var upperNext = false;
  for (var i = 0; i < s.length; i++) {
    final c = s[i];
    if (c == '_') {
      if (out.isEmpty) out.write(c); // a leading underscore is kept as-is
      upperNext = true;
    } else {
      out.write(upperNext ? c.toUpperCase() : c);
      upperNext = false;
    }
  }
  if (upperNext) {
    // Trailing underscore: nothing follows it, so uppercase the last
    // character kept instead.
    final kept = out.toString();
    return kept.substring(0, kept.length - 1) +
        kept[kept.length - 1].toUpperCase();
  }
  return out.toString();
}
