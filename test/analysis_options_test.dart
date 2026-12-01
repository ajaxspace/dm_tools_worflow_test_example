import 'dart:io';

import 'package:test/test.dart';

/// Contract for the repo-root `analysis_options.yaml` (gh-139): the file
/// exists and the analyzer's `exclude` section lists `tool/`, so the
/// scripts under `tool/` are not analyzed as package code.
void main() {
  final file = File('analysis_options.yaml');

  test('analysis_options.yaml exists at the repo root', () {
    expect(file.existsSync(), isTrue, reason: 'gh-139: file must be added');
  });

  test('declares an analyzer exclude section', () {
    expect(_excludeSection(_lines(file)), isNotNull,
        reason: 'an `analyzer:` block with an `exclude:` list must exist');
  });

  test('exclude section lists tool/', () {
    final section = _excludeSection(_lines(file));
    expect(section, isNotNull);
    expect(section!, contains('tool/'),
        reason: 'tool/ scripts must be excluded from analysis');
  });

  test('file itself is clean YAML text (no trailing spaces, final \n)', () {
    final bytes = file.readAsBytesSync();
    expect(bytes.last, 0x0A, reason: 'file ends with a newline');
    for (final line in _lines(file)) {
      expect(line.endsWith(' ') || line.endsWith('\t'), isFalse,
          reason: 'line "$line" has trailing whitespace');
    }
  });
}

List<String> _lines(File file) => file.readAsStringSync().split('\n');

/// Returns the entries of the `exclude:` list under `analyzer:`, or null
/// when either is absent.
List<String>? _excludeSection(List<String> lines) {
  final analyzer = lines.indexWhere((l) => l.trim() == 'analyzer:');
  if (analyzer == -1) return null;
  final exclude = lines.indexWhere((l) => l.trim() == 'exclude:', analyzer + 1);
  if (exclude == -1) return null;
  final entries = <String>[];
  for (final line in lines.skip(exclude + 1)) {
    final trimmed = line.trim();
    if (trimmed.isEmpty || !trimmed.startsWith('- ')) break;
    entries.add(trimmed.substring(2).trim());
  }
  return entries;
}
