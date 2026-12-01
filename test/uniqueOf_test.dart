import 'package:dm_tools_worflow_test_example/uniqueOf.dart';
import 'package:test/test.dart';

void main() {
  group('uniqueOf', () {
    test('keeps the first occurrence and preserves order', () {
      expect(uniqueOf([3, 1, 3, 2, 1]), [3, 1, 2]);
    });

    test('returns an empty list for an empty input', () {
      expect(uniqueOf([]), []);
    });

    test('collapses an all-duplicate list to a single element', () {
      expect(uniqueOf([7, 7, 7]), [7]);
    });

    test('keeps an all-unique list unchanged', () {
      expect(uniqueOf([1, 2, 3]), [1, 2, 3]);
    });

    test('deduplicates across multiple duplicate groups', () {
      expect(uniqueOf([4, 4, 5, 4, 5, 6, 6, 6, 7]), [4, 5, 6, 7]);
    });

    test('does not modify the input list', () {
      final xs = [1, 2, 1];
      final result = uniqueOf(xs);
      expect(xs, [1, 2, 1]);
      expect(identical(xs, result), isFalse);
    });

    test('handles negative numbers', () {
      expect(uniqueOf([-1, -1, 2, -1, 2]), [-1, 2]);
    });
  });
}
