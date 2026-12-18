import 'dart:io';

import 'package:test/test.dart';

/// Factory-compat contract (gh-178 resolved upstream).
///
/// The AI Teammate legs run through the reusable factory workflow
/// (IstiN/dmtools-agentic-workflows `factory-teammate.yml`). Its
/// `fetch-factory-setup.sh` compat branch:
///
///     if [ -d "${GITHUB_WORKSPACE}/factory-agents" ]; then
///       echo "FACTORY_ROOT=${GITHUB_WORKSPACE}/factory-agents" >> "$GITHUB_ENV"
///       [integrity guards: setup/cache.sh + configs/pr_review.json]
///       rm -rf "${RUNNER_TEMP}/factory-setup"
///       ln -sfn "${GITHUB_WORKSPACE}/factory-agents" "${RUNNER_TEMP}/factory-setup"
///       exit 0
///     fi
///
/// Upstream merged the compat fix (#107: symlink backing the 12
/// `${RUNNER_TEMP}/factory-setup/` literals in `factory-teammate.yml`) plus
/// the hardening (#108: `rm -rf` destination + the two integrity guards) —
/// main `b701e07`. A workspace-root `factory-agents/` tree therefore no
/// longer starves the legs: the compat branch exposes the tree AT the
/// literals' path and downloads nothing from IstiN/dmtools-agents. The
/// root-level vendored tree is the supported zero-fetch layout — gh-178's
/// demote workaround (tree under `.dmtools/factory-agents/`) is reverted.
///
/// The contract:
///   1. the repo root ships a `factory-agents/` tree passing the factory's
///      two compat guards (`setup/cache.sh`, `configs/pr_review.json`);
///   2. exactly one vendored copy — no stale `.dmtools/factory-agents/`;
///   3. lane workflows point `FACTORY_ROOT` at the workspace-root tree.

const laneWorkflows = <String>[
  '.github/workflows/ci-heal.yml',
  '.github/workflows/token-burn-kicker.yml',
];

const vendoredTree = 'factory-agents';
const guardFiles = <String>['setup/cache.sh', 'configs/pr_review.json'];
const demotedPath = '.dmtools/factory-agents';

void main() {
  test(
      'repo root ships a factory-agents/ tree passing the factory '
      'compat guards', () {
    final root = Directory(vendoredTree);
    expect(
      root.existsSync(),
      isTrue,
      reason: 'The vendored tree at the workspace root is the zero-fetch '
          'glue source: the factory compat branch (upstream #107+#108, '
          'main b701e07) consumes it in place and materializes '
          r'${RUNNER_TEMP}/factory-setup/ from it. A missing tree silently '
          'falls back to the dmtools-agents release download.',
    );
    for (final rel in guardFiles) {
      expect(
        File('$vendoredTree/$rel').existsSync(),
        isTrue,
        reason: 'fetch-factory-setup.sh compat guards require '
            '$rel — an incomplete tree must fail here (contract) rather '
            'than on the runner (loud ::error:: in the fetch step).',
      );
    }
  });

  test(
      'exactly one vendored copy — no stale .dmtools/factory-agents '
      '(gh-178 demote leftover)', () {
    expect(
      Directory(demotedPath).existsSync(),
      isFalse,
      reason: 'The gh-178 demote moved the tree under $demotedPath/ while '
          'the upstream compat path was broken. That layout is reverted; '
          'a leftover duplicate would drift from the root tree — the root '
          'copy is the single source of truth.',
    );
  });

  test(
      'lane workflows point FACTORY_ROOT at the workspace-root '
      'factory-agents tree', () {
    expect(laneWorkflows, hasLength(greaterThanOrEqualTo(2)),
        reason: 'both vendoring lanes must stay covered');
    final rootRef =
        RegExp(r'\$\{?GITHUB_WORKSPACE\}?/' + RegExp.escape(vendoredTree));
    for (final path in laneWorkflows) {
      final file = File(path);
      expect(file.existsSync(), isTrue, reason: '$path should exist');
      final body = file.readAsStringSync();
      expect(
        body,
        matches(rootRef),
        reason: '$path must export FACTORY_ROOT pointing at the '
            'workspace-root $vendoredTree/ tree (braced or un-braced '
            'GITHUB_WORKSPACE spelling) — that is the vendored glue the '
            'factory compat path consumes in place.',
      );
      expect(
        body,
        isNot(contains(demotedPath)),
        reason: '$path still references the reverted gh-178 demote path '
            '$demotedPath/ — it no longer exists; point FACTORY_ROOT at '
            'the workspace-root $vendoredTree/ tree.',
      );
    }
  });
}
