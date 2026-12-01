import 'package:dm_tools_worflow_test_example/chunkOf.dart';
import 'package:test/test.dart';

void main() {
  group('chunkOf', () {
    test('throws ArgumentError when size is zero', () {
      expect(() => chunkOf([1, 2, 3], 0), throwsArgumentError);
    });

    test('throws ArgumentError when size is negative', () {
      expect(() => chunkOf([1, 2, 3], -1), throwsArgumentError);
    });

    test('splits into equal chunks when length is an exact multiple of size',
        () {
      expect(chunkOf([1, 2, 3, 4], 2), [
        [1, 2],
        [3, 4],
      ]);
    });

    test('ends with a smaller remainder chunk when length is not a multiple',
        () {
      expect(chunkOf([1, 2, 3, 4, 5], 2), [
        [1, 2],
        [3, 4],
        [5],
      ]);
    });

    test('returns an empty list for an empty list', () {
      expect(chunkOf(<int>[], 3), isEmpty);
    });

    test('returns a single chunk when size exceeds the length', () {
      expect(chunkOf([1, 2], 5), [
        [1, 2],
      ]);
    });

    test('splits several elements into chunks of one', () {
      expect(chunkOf([7, 8, 9], 1), [
        [7],
        [8],
        [9],
      ]);
    });

    test('preserves element order across chunks', () {
      expect(
        chunkOf([1, 2, 3, 4, 5, 6, 7], 3).expand((c) => c).toList(),
        [1, 2, 3, 4, 5, 6, 7],
      );
    });
  });
}
