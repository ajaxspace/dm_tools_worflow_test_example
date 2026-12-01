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

    test(
        'throws ArgumentError for an empty fill even when no padding is needed',
        () {
      expect(() => padCenter('ab', 2, ''), throwsArgumentError);
      expect(() => padCenter('ab', 1, ''), throwsArgumentError);
    });

    test('measures width in code points, not UTF-16 code units', () {
      // '😀' is a single rune but two UTF-16 code units (s.length == 2),
      // so the result must be exactly 5 code points: '__😀__'.
      expect(padCenter('😀', 5, '_'), '__😀__');
    });

    test('takes the first code point of an astral fill without lone surrogates',
        () {
      // '😀' is one rune; a UTF-16 fill[0] would emit a lone surrogate.
      expect(padCenter('ab', 5, '😀'), '😀ab😀😀');
    });

    test('keeps surrogate pairs intact when centering an astral string', () {
      // 'a😀b' is 3 runes but 4 UTF-16 code units.
      expect(padCenter('a😀b', 7, '-'), '--a😀b--');
    });

    test('leaves an astral string wider than width unchanged', () {
      // '😀😀😀' is 3 runes but 6 UTF-16 code units; width 3 (code points)
      // must return it unchanged instead of re-padding to 3 code units.
      expect(padCenter('😀😀😀', 3, '_'), '😀😀😀');
    });
  });
}
