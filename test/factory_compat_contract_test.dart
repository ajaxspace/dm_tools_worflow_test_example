import 'dart:io';

import 'package:test/test.dart';

/// Factory-setup artifact contract (local mode, upstream #109).
///
/// The setup layer ships as a SEALED ARTIFACT — a committed zip + .sha256
/// sidecar — and is never edited in place. Consumers:
///
///  - ai-teammate legs: `factory_teammate.yml` fetch step unpacks the local
///    zip (input `factory_setup_zip`, upstream IstiN/dmtools-agentic-workflows
///    #109) into `${RUNNER_TEMP}/factory-setup`, verifying the sidecar first;
///  - ci-heal / token-burn-kicker lanes: call the same factory fetch script
///    with `FACTORY_SETUP_ZIP` pointing at the artifact.
///
/// Updating the setup layer = replacing BOTH files together (new zip +
/// recomputed sidecar). A casual in-place script edit is impossible by
/// construction; tampering requires a deliberate repack + hash update, and
/// any drift between the zip and its sidecar fails THIS test locally and
/// the fetch script on the runner (loud ::error::).
///
/// The contract:
///   1. the artifact exists (`factory-setup.zip` + sidecar) and the zip
///      hash MATCHES the sidecar (recomputed here);
///   2. no factory-agents/ tree at the repo root (the tree layout is the
///      factory's transparent mode — this repo runs the local/ artifact
///      mode; a reintroduced tree would silently switch modes);
///   3. every consumer references the artifact (lanes + the ai-teammate
///      factory input).

const artifactZip = '.dmtools/factory-setup.zip';
const artifactSidecar = '$artifactZip.sha256';
const rootTree = 'factory-agents';
const consumers = <String>[
  '.github/workflows/ci-heal.yml',
  '.github/workflows/token-burn-kicker.yml',
  '.github/workflows/ai-teammate.yml',
];

Future<String> _sha256Hex(String path) async {
  for (final bin in ['sha256sum', 'shasum']) {
    final res = await Process.run(bin, bin == 'shasum' ? ['-a', '256', path] : [path]);
    if (res.exitCode == 0) {
      return (res.stdout as String).trim().split(RegExp(r'\s+')).first;
    }
  }
  fail('no sha256 tool found (sha256sum/shasum) to verify $path');
}

void main() {
  test(
      'setup artifact exists and its hash matches the committed sidecar',
      () async {
    expect(File(artifactZip).existsSync(), isTrue,
        reason: '$artifactZip is the setup layer — the repo has no other '
            'factory provisioning source');
    expect(File(artifactSidecar).existsSync(), isTrue,
        reason: 'the sidecar is the tamper tripwire — without it the zip is '
            'unverified both here and on the runner');
    final actual = await _sha256Hex(artifactZip);
    final expected =
        File(artifactSidecar).readAsStringSync().trim().split(RegExp(r'\s+')).first;
    expect(actual, expected,
        reason: 'zip content drifted from its committed sidecar. If the '
            'change is intended, repack and re-commit BOTH files together; '
            'otherwise restore the committed zip.');
  });

  test(
      'no factory-agents/ tree at the repo root '
      '(this deployment runs the local/artifact mode, not the tree mode)',
      () {
    expect(
      Directory(rootTree).existsSync(),
      isFalse,
      reason: 'A workspace-root $rootTree/ tree makes the factory compat '
          'branch win over the committed artifact (tree mode = transparent '
          'deployment). This repo sealed the setup layer into '
          '$artifactZip (gh-178 demote/revert history); keep exactly one '
          'setup source — the artifact.',
    );
  });

  test('every consumer references the setup artifact', () {
    for (final path in consumers) {
      final file = File(path);
      expect(file.existsSync(), isTrue, reason: '$path should exist');
      expect(
        file.readAsStringSync(),
        contains('factory-setup.zip'),
        reason: '$path must provision from the committed artifact '
            '($artifactZip) — not from a checkout/download of '
            'IstiN/dmtools-agents (zero-fetch contract).',
      );
    }
  });
}
