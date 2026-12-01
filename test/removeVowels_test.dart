import 'package:dm_tools_worflow_test_example/removeVowels.dart';
import 'package:test/test.dart';

void main() {
  group('removeVowels', () {
    test('removes lowercase vowels from a word', () {
      expect(removeVowels('hello'), 'hll');
    });

    test('removes uppercase vowels too', () {
      expect(removeVowels('CAT'), 'CT');
    });

    test('handles an empty string', () {
      expect(removeVowels(''), '');
    });

    test('leaves a vowel-free string unchanged', () {
      expect(removeVowels('rhythm'), 'rhythm');
    });

    test('keeps digits and punctuation untouched', () {
      expect(removeVowels('a1b!c2d'), '1b!c2d');
    });

    test('keeps whitespace between words', () {
      expect(removeVowels('a b c'), ' b c');
    });

    test('keeps the letter y', () {
      expect(removeVowels('yay'), 'yy');
    });

    test('keeps consonants in order across mixed case', () {
      expect(removeVowels('AbEcEdYf'), 'bcdYf');
    });

    test('removes every vowel from an all-vowel string', () {
      expect(removeVowels('AEIOUaeiou'), '');
    });

    test('keeps accented vowels that are not ASCII vowels', () {
      // 'é' (U+00E9) is not an ASCII vowel and stays; the ASCII 'a' goes.
      expect(removeVowels('café'), 'cf\u00e9');
    });
  });
}
