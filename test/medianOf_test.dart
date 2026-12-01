import 'package:dm_tools_worflow_test_example/medianOf.dart';
import 'package:test/test.dart';

void main() {
  group('medianOf', () {
    test('returns the middle element for an odd count', () {
      expect(medianOf([3, 1, 2]), 2.0);
    });

    test('returns the mean of the two middle elements for an even count', () {
      expect(medianOf([3, 1, 2, 4]), 2.5);
    });

    test('handles unsorted input', () {
      expect(medianOf([9, 1, 5]), 5.0);
    });

    test('handles a single-element list', () {
      expect(medianOf([7]), 7.0);
    });

    test('handles negative numbers', () {
      expect(medianOf([-5, -1, -3]), -3.0);
    });

    test('returns a double even for whole-number medians', () {
      expect(medianOf([1, 2, 3]), isA<double>());
      expect(medianOf([1, 2, 3]), 2.0);
    });

    test('does not mutate the input list', () {
      final xs = [3, 1, 2];
      medianOf(xs);
      expect(xs, [3, 1, 2]);
    });

    test('throws ArgumentError for an empty list', () {
      expect(() => medianOf([]), throwsArgumentError);
    });
  });
}
