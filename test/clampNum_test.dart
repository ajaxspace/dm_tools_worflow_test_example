import 'package:dm_tools_worflow_test_example/clampNum.dart';
import 'package:test/test.dart';

void main() {
  group('clampNum', () {
    test('returns min when the value is below min', () {
      expect(clampNum(3, 5, 10), 5);
    });

    test('returns max when the value is above max', () {
      expect(clampNum(42, 5, 10), 10);
    });

    test('leaves a value inside the range unchanged', () {
      expect(clampNum(7, 5, 10), 7);
    });

    test('returns min when min equals max', () {
      expect(clampNum(7, 4, 4), 4);
    });

    test('leaves boundary values unchanged', () {
      expect(clampNum(5, 5, 10), 5);
      expect(clampNum(10, 5, 10), 10);
    });

    test('works with doubles', () {
      expect(clampNum(1.5, 0.0, 1.0), 1.0);
      expect(clampNum(-2.5, -2.0, 2.0), -2.0);
      expect(clampNum(0.25, 0.0, 1.0), 0.25);
    });

    test('works with negative ranges', () {
      expect(clampNum(-10, -5, -1), -5);
      expect(clampNum(0, -5, -1), -1);
    });
  });
}
