import 'package:dm_tools_worflow_test_example/slugify.dart';
import 'package:test/test.dart';

void main() {
  group('slugify', () {
    test('returns an empty string for an empty input', () {
      expect(slugify(''), '');
    });

    test('lowercases letters', () {
      expect(slugify('Hello World'), 'hello-world');
    });

    test('returns an empty string for input with no alphanumeric characters', () {
      expect(slugify('!!!'), '');
    });

    test('collapses consecutive separators into a single dash', () {
      expect(slugify('a--b'), 'a-b');
    });

    test('trims leading and trailing separators', () {
      expect(slugify('  Hi!  '), 'hi');
    });

    test('collapses a run of mixed non-alphanumeric characters into one dash', () {
      expect(slugify('a @# b'), 'a-b');
    });

    test('keeps digits', () {
      expect(slugify('Version 2.0'), 'version-2-0');
    });

    test('treats non-ASCII letters as separators', () {
      expect(slugify('café Ünï'), 'caf-n');
    });

    test('handles a multi-word input with mixed separators', () {
      expect(slugify('  Hello, dark_wolf & friends!!  '), 'hello-dark-wolf-friends');
    });
  });
}
