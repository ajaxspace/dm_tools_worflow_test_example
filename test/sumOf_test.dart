import 'package:dm_tools_worflow_test_example/sumOf.dart';
import 'package:test/test.dart';

void main() {
  group('sumOf', () {
    test('returns zero for an empty list', () {
      expect(sumOf([]), 0);
    });

    test('returns the element itself for a single-element list', () {
      expect(sumOf([7]), 7);
    });

    test('sums multiple elements', () {
      expect(sumOf([1, 2, 3, 4]), 10);
    });

    test('includes negative numbers correctly', () {
      expect(sumOf([-1, -2, -3]), -6);
    });

    test('sums a mix of negative and positive numbers', () {
      expect(sumOf([-5, 10, -3]), 2);
    });
  });
}
