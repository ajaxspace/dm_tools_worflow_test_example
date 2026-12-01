import 'package:dm_tools_worflow_test_example/firstEven.dart';
import 'package:test/test.dart';

void main() {
  group('firstEven', () {
    test('returns null for an empty list', () {
      expect(firstEven(<int>[]), isNull);
    });

    test('returns the first element when it is already even', () {
      expect(firstEven([3, 8, 10]), 8);
    });

    test('returns the first even element of a multi-element list', () {
      expect(firstEven([1, 3, 6, 4, 2]), 6);
    });

    test('counts negative even numbers', () {
      expect(firstEven([1, -4, 2]), -4);
    });

    test('returns null when no element is even', () {
      expect(firstEven([1, 3, 5, 7]), isNull);
    });

    test('leaves a single-element odd list with null', () {
      expect(firstEven([9]), isNull);
    });
  });
}
