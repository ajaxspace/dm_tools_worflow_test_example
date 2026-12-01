import 'package:dm_tools_worflow_test_example/padCenter.dart';
import 'package:test/test.dart';

void main() {
  group('padCenter', () {
    test('centers a string with even padding', () {
      expect(padCenter('ab', 6, '_'), '__ab__');
    });

    test('puts the extra character on the right when padding is odd', () {
      expect(padCenter('ab', 5, '_'), '_ab__');
    });

    test('leaves a string exactly width long unchanged', () {
      expect(padCenter('abc', 3, '_'), 'abc');
    });

    test('leaves a string wider than width unchanged', () {
      expect(padCenter('abcd', 2, '_'), 'abcd');
    });

    test('fills entirely when the string is empty', () {
      expect(padCenter('', 4, '_'), '____');
    });

    test('fills entirely with the extra character on the right for odd width',
        () {
      expect(padCenter('', 3, '_'), '___');
    });

    test('uses only the first character of a multi-character fill', () {
      expect(padCenter('ab', 6, '-~'), '--ab--');
    });

    test('centers a single-character string', () {
      expect(padCenter('x', 3, ' '), ' x ');
    });

    test('leaves the string unchanged for a negative width', () {
      expect(padCenter('ab', -1, '_'), 'ab');
    });

    test('throws ArgumentError for an empty fill', () {
      expect(() => padCenter('ab', 5, ''), throwsArgumentError);
    });
  });
}
