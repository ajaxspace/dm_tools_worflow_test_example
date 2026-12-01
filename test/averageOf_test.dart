import 'package:dm_tools_worflow_test_example/averageOf.dart';
import 'package:test/test.dart';

void main() {
  group('averageOf', () {
    test('throws ArgumentError for an empty list', () {
      expect(() => averageOf([]), throwsArgumentError);
    });

    test('empty-list error reports the offending argument name and value', () {
      try {
        averageOf([]);
        fail('expected ArgumentError');
      } on ArgumentError catch (e) {
        expect(e.name, 'xs');
        expect(e.invalidValue, isEmpty);
      }
    });

    test('returns the element itself for a single-element list', () {
      expect(averageOf([7]), 7.0);
    });

    test('returns a fractional mean for [1, 2]', () {
      expect(averageOf([1, 2]), 1.5);
    });

    test('returns an exact mean for a multi-element list', () {
      expect(averageOf([2, 4, 6]), 4.0);
    });

    test('returns a fractional mean for negative values', () {
      expect(averageOf([-1, -2]), -1.5);
    });

    test('does not round toward zero for results under 1', () {
      expect(averageOf([1, 2]), isNot(1));
      expect(averageOf([1, 2, 2]), isA<double>());
    });
  });
}
