/// Returns whether [s] reads the same forwards and backwards, ignoring letter
/// case and all whitespace characters.
///
/// An empty string is a palindrome. The comparison runs on code points
/// (runes), so surrogate pairs stay intact.
bool isPalindrome(String s) {
  final compact = s.replaceAll(RegExp(r'\s'), '').toLowerCase();
  final reversed = String.fromCharCodes(compact.runes.toList().reversed);
  return compact == reversed;
}
