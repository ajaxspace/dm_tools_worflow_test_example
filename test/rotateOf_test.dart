import 'package:dm_tools_worflow_test_example/rotateOf.dart';
import 'package:test/test.dart';

void main() {
  group('rotateOf', () {
    test('rotates a list left by k positions', () {
      expect(rotateOf([1, 2, 3, 4, 5], 2), [3, 4, 5, 1, 2]);
    });

    test('rotates by one position', () {
      expect(rotateOf([1, 2, 3], 1), [2, 3, 1]);
    });

    test('wraps via modulo when k is larger than the length', () {
      expect(rotateOf([1, 2, 3, 4, 5], 7), [3, 4, 5, 1, 2]);
    });

    test('returns the original order when k equals the length', () {
      expect(rotateOf([1, 2, 3, 4, 5], 5), [1, 2, 3, 4, 5]);
    });

    test('returns an equal copy for k zero', () {
      final xs = [1, 2, 3];
      final result = rotateOf(xs, 0);
      expect(result, xs);
      expect(identical(result, xs), isFalse, reason: 'must be a new list');
    });

    test('returns an empty list for an empty input', () {
      expect(rotateOf(<int>[], 3), <int>[]);
    });

    test('treats a negative k as a right rotation of the same magnitude', () {
      expect(rotateOf([1, 2, 3, 4, 5], -2), [4, 5, 1, 2, 3]);
    });

    test('wraps a negative k larger than the length via modulo', () {
      expect(rotateOf([1, 2, 3, 4, 5], -7), [4, 5, 1, 2, 3]);
    });

    test('returns the original order for a negative k of -length', () {
      expect(rotateOf([1, 2, 3, 4, 5], -5), [1, 2, 3, 4, 5]);
    });

    test('does not modify the input list', () {
      final xs = [1, 2, 3, 4, 5];
      rotateOf(xs, 2);
      expect(xs, [1, 2, 3, 4, 5]);
    });

    test('rotates a two-element list', () {
      expect(rotateOf([1, 2], 1), [2, 1]);
    });

    test('leaves a single-element list unchanged for any k', () {
      expect(rotateOf([7], 4), [7]);
    });
  });
}
