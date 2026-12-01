import 'package:dm_tools_worflow_test_example/rangeOf.dart';
import 'package:test/test.dart';

void main() {
  group('rangeOf', () {
    test('returns start up to end exclusive', () {
      expect(rangeOf(0, 3), [0, 1, 2]);
    });

    test('supports a non-zero start', () {
      expect(rangeOf(5, 8), [5, 6, 7]);
    });

    test('returns an empty list when start equals end', () {
      expect(rangeOf(2, 2), isEmpty);
    });

    test('returns an empty list when start is greater than end', () {
      expect(rangeOf(4, 1), isEmpty);
    });

    test('returns a single-element range when start plus one equals end', () {
      expect(rangeOf(3, 4), [3]);
    });

    test('returns a growable list for the empty range (start >= end)', () {
      expect(rangeOf(2, 2)..add(9), [9]);
    });

    test('returns a growable list for a non-empty range', () {
      expect(rangeOf(0, 1)..add(9), [0, 9]);
    });

    test('supports negative starts', () {
      expect(rangeOf(-2, 2), [-2, -1, 0, 1]);
    });

    test('contains every integer of the range in order', () {
      final range = rangeOf(10, 15);
      expect(range.length, 5);
      for (var i = 0; i < range.length; i++) {
        expect(range[i], 10 + i);
      }
    });
  });
}
