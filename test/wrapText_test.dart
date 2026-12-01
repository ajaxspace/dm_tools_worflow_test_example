import 'package:dm_tools_worflow_test_example/wrapText.dart';
import 'package:test/test.dart';

void main() {
  group('wrapText', () {
    test('packs words greedily into lines no longer than width', () {
      expect(wrapText('the quick brown fox', 10), ['the quick', 'brown fox']);
    });

    test('returns an empty list for an empty string', () {
      expect(wrapText('', 5), isEmpty);
    });

    test('returns a single line for one short word', () {
      expect(wrapText('hello', 10), ['hello']);
    });

    test('puts a word longer than width on its own line uncut', () {
      expect(wrapText('extraordinary hi', 5), ['extraordinary', 'hi']);
    });

    test('keeps a joined line that exactly fills the width on one line', () {
      expect(wrapText('ab cd', 5), ['ab cd']);
    });

    test('starts a new line when the next word would overflow the width', () {
      expect(wrapText('ab cd ef', 5), ['ab cd', 'ef']);
    });

    test('splits on any whitespace and joins words with single spaces', () {
      expect(wrapText('  a   b\tc\n ', 2), ['a', 'b', 'c']);
    });

    test('throws ArgumentError for zero width', () {
      expect(() => wrapText('hello', 0), throwsArgumentError);
    });

    test('throws ArgumentError for negative width', () {
      expect(() => wrapText('hello', -1), throwsArgumentError);
    });
  });
}
