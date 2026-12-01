import 'package:dm_tools_worflow_test_example/truncate.dart';
import 'package:test/test.dart';

void main() {
  group('truncate', () {
    test('leaves a short string unchanged', () {
      expect(truncate('hello', 10), 'hello');
    });

    test('leaves a string exactly max long unchanged, without an ellipsis', () {
      expect(truncate('hello', 5), 'hello');
    });

    test('handles an empty string with a positive max', () {
      expect(truncate('', 5), '');
    });

    test('handles an empty string with max zero', () {
      expect(truncate('', 0), '');
    });

    test('cuts a longer string to max characters ending with an ellipsis', () {
      expect(truncate('hello world', 5), 'hell…');
    });

    test('keeps exactly max - 1 characters before the ellipsis', () {
      expect(truncate('abcdef', 3), 'ab…');
    });

    test('returns just an ellipsis when max is one on a longer string', () {
      expect(truncate('abc', 1), '…');
    });

    test('collapses to an empty string when max is zero on a longer string',
        () {
      expect(truncate('abc', 0), '');
    });

    test('throws ArgumentError for a negative max', () {
      expect(() => truncate('abc', -1), throwsArgumentError);
      expect(() => truncate('', -7), throwsArgumentError);
    });

    test('measures length in code points, not UTF-16 code units', () {
      // '😀' is a single rune but two UTF-16 code units (s.length == 4).
      expect(truncate('😀', 2), '😀');
    });

    test('cuts on a rune boundary without splitting a surrogate pair', () {
      // 'a😀b' is 3 runes but 4 UTF-16 code units; cutting to 2 runes must
      // keep the emoji intact.
      expect(truncate('a😀b', 2), 'a…');
    });

    test('counts emoji-heavy strings by code point total', () {
      // '😀😀😀' is 3 runes but 6 UTF-16 code units.
      expect(truncate('😀😀😀', 2), '😀…');
    });
  });
}
