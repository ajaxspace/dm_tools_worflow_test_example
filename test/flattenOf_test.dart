import 'package:dm_tools_worflow_test_example/flattenOf.dart';
import 'package:test/test.dart';

void main() {
  group('flattenOf', () {
    test('flattens inner lists one level deep in order', () {
      expect(flattenOf([
        [1, 2],
        [3, 4],
      ]), [1, 2, 3, 4]);
    });

    test('returns an empty list for an empty outer list', () {
      expect(flattenOf([]), isEmpty);
    });

    test('skips empty inner lists while preserving the order of the others', () {
      expect(flattenOf([
        [1],
        [],
        [2, 3],
        [],
        [4],
      ]), [1, 2, 3, 4]);
    });

    test('preserves element order overall', () {
      expect(flattenOf([
        [5, 1],
        [4],
        [3, 2],
      ]), [5, 1, 4, 3, 2]);
    });
  });
}
