import 'package:dm_tools_worflow_test_example/repeat.dart';
import 'package:test/test.dart';

void main() {
  group('repeat', () {
    test('repeats a string three times', () {
      expect(repeat('ab', 3), 'ababab');
    });

    test('returns the string once for times one', () {
      expect(repeat('abc', 1), 'abc');
    });

    test('returns an empty string for times zero', () {
      expect(repeat('abc', 0), '');
    });

    test('returns an empty string when repeating an empty string', () {
      expect(repeat('', 5), '');
    });

    test('throws ArgumentError for a negative times', () {
      expect(() => repeat('ab', -1), throwsArgumentError);
    });
  });
}
