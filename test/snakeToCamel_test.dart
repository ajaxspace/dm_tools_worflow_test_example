import 'package:dm_tools_worflow_test_example/snakeToCamel.dart';
import 'package:test/test.dart';

void main() {
  group('snakeToCamel', () {
    test('converts a simple snake_case identifier', () {
      expect(snakeToCamel('foo_bar'), 'fooBar');
    });

    test('converts a multi-part snake_case identifier', () {
      expect(snakeToCamel('foo_bar_baz'), 'fooBarBaz');
    });

    test('leaves a lowercase word without underscores unchanged', () {
      expect(snakeToCamel('word'), 'word');
    });

    test('handles an empty string', () {
      expect(snakeToCamel(''), '');
    });

    test('keeps a leading underscore and uppercases the following character', () {
      expect(snakeToCamel('_x'), '_X');
    });

    test('drops a trailing underscore and uppercases the preceding character', () {
      expect(snakeToCamel('x_'), 'X');
    });

    test('leaves already-camel input unchanged', () {
      expect(snakeToCamel('myVar'), 'myVar');
    });
  });
}
