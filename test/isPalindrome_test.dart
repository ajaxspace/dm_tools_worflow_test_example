import 'package:dm_tools_worflow_test_example/isPalindrome.dart';
import 'package:test/test.dart';

void main() {
  group('isPalindrome', () {
    test('returns true for an empty string', () {
      expect(isPalindrome(''), isTrue);
    });

    test('returns true for a single character', () {
      expect(isPalindrome('x'), isTrue);
    });

    test('ignores spaces', () {
      expect(isPalindrome('never odd or even'), isTrue);
    });

    test('is case-insensitive', () {
      expect(isPalindrome('Anna'), isTrue);
      expect(isPalindrome('ANNA'), isTrue);
      expect(isPalindrome('Anna'), isTrue);
    });

    test('ignores case and spaces together', () {
      expect(isPalindrome('A man a plan a canal Panama'), isTrue);
    });

    test('ignores every whitespace character, not only spaces', () {
      expect(isPalindrome('\t n \n o \r o \n n'), isTrue);
    });

    test('returns false for a plain non-palindrome without whitespace', () {
      expect(isPalindrome('ab'), isFalse);
    });

    test('returns false for a multi-character non-palindrome', () {
      expect(isPalindrome('racecars'), isFalse);
    });

    test('returns false for a case-insensitive near-palindrome', () {
      expect(isPalindrome('Hello'), isFalse);
    });

    test('handles even-length palindromes with mixed case', () {
      expect(isPalindrome('Noon'), isTrue);
    });
  });
}
