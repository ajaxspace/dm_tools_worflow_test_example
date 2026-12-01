import 'dart:io';

import 'package:test/test.dart';

/// Contract for the repo-root `.editorconfig` (gh-118): minimal Dart
/// defaults only — root marker, 2-space indent for `*.dart`, trailing
/// whitespace trimmed, final newline inserted.
void main() {
  final file = File('.editorconfig');

  test('.editorconfig exists at the repo root', () {
    expect(file.existsSync(), isTrue, reason: 'gh-118: file must be added');
  });

  test('declares itself the root editorconfig', () {
    expect(_lines(file).map((l) => l.trim()), contains('root = true'),
        reason: 'editors stop searching upward at root = true');
  });

  test('configures *.dart with 2-space indent', () {
    final section = _dartSection(_lines(file));
    expect(section, isNotNull, reason: 'a [*.dart] section must exist');
    expect(section!, contains('indent_style = space'));
    expect(section, contains('indent_size = 2'));
  });

  test('trims trailing whitespace and inserts a final newline for *.dart',
      () {
    final section = _dartSection(_lines(file))!;
    expect(section, contains('trim_trailing_whitespace = true'));
    expect(section, contains('insert_final_newline = true'));
  });

  test('file itself follows the rule it sets (no trailing spaces, final \n)',
      () {
    final bytes = file.readAsBytesSync();
    expect(bytes.last, 0x0A, reason: 'file ends with a newline');
    for (final line in _lines(file)) {
      expect(line.endsWith(' ') || line.endsWith('\t'), isFalse,
          reason: 'line "$line" has trailing whitespace');
    }
  });
}

List<String> _lines(File file) => file.readAsStringSync().split('\n');

/// Returns the body of the `[*.dart]` section, or null when absent.
List<String>? _dartSection(List<String> lines) {
  final start = lines.indexWhere((l) => l.trim() == '[*.dart]');
  if (start == -1) return null;
  final body = <String>[];
  for (final line in lines.skip(start + 1)) {
    if (line.startsWith('[')) break;
    body.add(line);
  }
  return body;
}
