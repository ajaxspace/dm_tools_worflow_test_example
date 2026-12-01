import 'package:dm_tools_worflow_test_example/swapCase.dart';
import 'package:test/test.dart';

void main() {
  group('swapCase', () {
    test('flips mixed case: upper becomes lower and lower becomes upper', () {
      expect(swapCase('Hello World'), 'hELLO wORLD');
    });

    test('handles an empty string', () {
      expect(swapCase(''), '');
    });

    test('leaves digits and punctuation unchanged', () {
      expect(swapCase('a1!'), 'A1!');
    });

    test('round-trips: applying twice returns the original', () {
      const original = 'Hello World 42! åÖé';
      expect(swapCase(swapCase(original)), original);
    });
  });
}
