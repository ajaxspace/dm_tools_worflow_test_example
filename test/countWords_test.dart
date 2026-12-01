import 'package:dm_tools_worflow_test_example/countWords.dart';
import 'package:test/test.dart';

void main() {
  group('countWords', () {
    test('returns zero for an empty string', () {
      expect(countWords(''), 0);
    });

    test('returns zero for a string of only spaces', () {
      expect(countWords('     '), 0);
    });

    test('returns zero for a string of only tabs and newlines', () {
      expect(countWords(' \t\n\r '), 0);
    });

    test('counts two space-separated words', () {
      expect(countWords('hello world'), 2);
    });

    test('counts three words', () {
      expect(countWords('one two three'), 3);
    });

    test('counts consecutive spaces as a single separator', () {
      expect(countWords('hello    world'), 2);
    });

    test('counts mixed tabs, newlines and spaces as single separators', () {
      expect(countWords('one\ttwo\nthree  four'), 4);
    });

    test('ignores leading and trailing whitespace', () {
      expect(countWords('  hello world  '), 2);
    });

    test('counts a single word as one', () {
      expect(countWords('hello'), 1);
    });

    test('keeps punctuation attached so a contraction is one word', () {
      expect(countWords("don't stop"), 2);
    });

    test('keeps punctuation attached so hyphenated words count as one', () {
      expect(countWords('well-known fact'), 2);
    });
  });
}
