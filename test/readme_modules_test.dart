import 'dart:io';

import 'package:test/test.dart';

void main() {
  group('readme_modules', () {
    test('## Modules lists every lib/ module once, in alphabetical order', () {
      final readme = File('README.md').readAsStringSync();
      final section =
          readme.split('## Modules').last.split('## ').first;
      final bullets = RegExp(r'^- `lib/([^`]+\.dart)`', multiLine: true)
          .allMatches(section)
          .map((m) => m.group(1)!)
          .toList();

      final modules = Directory('lib')
          .listSync()
          .whereType<File>()
          .map((f) => f.uri.pathSegments.last)
          .where((name) => name.endsWith('.dart'))
          .toList()
        ..sort();

      expect(
        bullets,
        modules,
        reason:
            'README "## Modules" must have exactly one bullet per lib/ module '
            '(alphabetical), otherwise the list is stale relative to the code.',
      );
    });
  });
}
