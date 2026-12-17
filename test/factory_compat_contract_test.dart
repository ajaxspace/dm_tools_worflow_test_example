import 'dart:io';

import 'package:test/test.dart';

/// Factory-compat trip-wire contract (gh-178 regression guard).
///
/// The AI Teammate legs run through the reusable factory workflow
/// (IstiN/dmtools-agentic-workflows `factory-teammate.yml`). Its
/// `fetch-factory-setup.sh` step has a compat branch:
///
///     if [ -d "${GITHUB_WORKSPACE}/factory-agents" ]; then
///       echo "FACTORY_ROOT=${GITHUB_WORKSPACE}/factory-agents" >> "$GITHUB_ENV"
///       exit 0
///     fi
///
/// A `factory-agents/` directory at the WORKSPACE ROOT makes the compat
/// branch win and exit WITHOUT populating `${RUNNER_TEMP}/factory-setup/`.
/// Every leg step that invokes a script under that literal RUNNER_TEMP path
/// (`restore-fa-session.sh`, `fa-trace-watchdog.sh`, `publish-token-usage.sh`,
/// `persist-fa-session.sh`, `persist-fa-memory.sh`, `close-rework-cycle.sh`,
/// `collect-fa-crash-log.sh`) then dies with "No such file or directory" —
/// the deterministic pr-176 red signature (runs 49860580437, 49811854508,
/// live log line: "→ compat: factory-agents/ tree is mounted — it wins").
///
/// The tree itself is still welcome in the repo — vendored under
/// `.dmtools/factory-agents/` (where the compat check never looks) the
/// polygon lanes keep their zero-external-fetch FACTORY_ROOT while the
/// factory's normal zip-download path materializes
/// `${RUNNER_TEMP}/factory-setup/` for the ai-teammate legs again.
///
/// The contract:
///   1. the repo root never ships a `factory-agents/` directory;
///   2. no lane workflow points `FACTORY_ROOT` at the workspace-root
///      `factory-agents` path (the trip-wire must stay demoted even if a
///      lane re-introduces a vendored tree elsewhere).

const laneWorkflows = <String>[
  '.github/workflows/ci-heal.yml',
  '.github/workflows/token-burn-kicker.yml',
];

const tripWireSubdir = 'factory-agents';

void main() {
  test(
      'repo root ships no factory-agents/ tree '
      '(factory compat trip-wire stays demoted)', () {
    final root = Directory(tripWireSubdir);
    expect(
      root.existsSync(),
      isFalse,
      reason: 'A workspace-root factory-agents/ directory makes the factory '
          'fetch-factory-setup.sh compat branch win and exit without '
          r'populating ${RUNNER_TEMP}/factory-setup/, so every '
          'ai-teammate persist/restore step dies with "No such file or '
          'directory" (gh-178, pr-176 runs 49860580437/49811854508). '
          'Vendor the tree under .dmtools/factory-agents/ instead.',
    );
  });

  test(
      'lane workflows never point FACTORY_ROOT at the workspace-root '
      'factory-agents path', () {
    expect(laneWorkflows, hasLength(greaterThanOrEqualTo(2)),
        reason: 'both vendoring lanes must stay covered');
    for (final path in laneWorkflows) {
      final file = File(path);
      expect(file.existsSync(), isTrue, reason: '$path should exist');
      expect(
        file.readAsStringSync(),
        isNot(contains(
            RegExp(r'\$\{?GITHUB_WORKSPACE\}?/' + tripWireSubdir))),
        reason: '$path must not export FACTORY_ROOT pointing at the '
            'workspace-root $tripWireSubdir/ tree (braced or un-braced '
            'GITHUB_WORKSPACE spelling) — that path is the '
            'factory compat trip-wire (gh-178). Point it at '
            '.dmtools/$tripWireSubdir/ instead.',
      );
    }
  });
}
