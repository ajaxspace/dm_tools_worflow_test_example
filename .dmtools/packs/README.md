# Agent packs — vendored zip snapshot of IstiN/dmtools-agents

This directory is a **full commit-time snapshot** of the agent packs shipped
by [IstiN/dmtools-agents](https://github.com/IstiN/dmtools-agents) release
**`agents-rel-20261215-100458`** (2026-12-15). Every agent zip + its
`.sha256` sidecar + the release's `catalog.json` are committed here, so the
machine loop runs with **zero network access to IstiN/dmtools-agents** —
the repo keeps working even if that repository disappears entirely.

| | |
|---|---|
| Source release | `agents-rel-20261215-100458` (published 2026-12-15T10:05Z) |
| Snapshot content | 81 agent `<agent>-<version>.zip` + 81 `.zip.sha256` sidecars + `catalog.json` |
| Vendored bytes | ~44 MB |
| Machine setup | `factory-agents/` at the repo root (see below — consumed in place by the factory compat path; gh-178 resolved upstream) |
| Snapshot provenance knob | repo variable `vars.AGENTS_VERSION = agents-rel-20261215-100458` (documents the source; also pins the factory-sm lane) |

## What consumes these packs

| Runner (`.dmtools/runners/`) | Lane | `parent.path` (LOCAL zip) |
|---|---|---|
| `fa-analyst.json` | ci-heal | `.dmtools/packs/ci_analyst-0.1.27.zip` |
| `fa-token-burn.json` | token-burn kicker | `.dmtools/packs/token_burn_defender-0.1.24.zip` |
| `fa-bug-dev.json` | LEG bug dev | `.dmtools/packs/bug_development-0.1.412.zip` |
| `fa-story-dev.json` | LEG story dev | `.dmtools/packs/story_development-0.1.412.zip` |
| `fa-review.json` | LEG review | `.dmtools/packs/pr_review-0.1.413.zip` |
| `fa-rework.json` | LEG rework | `.dmtools/packs/pr_rework-0.1.386.zip` ⚠ therapy exception — see below |

All six are **resolver form 1** (local zip path, `File(base).existsSync()`):
the resolver reads the embedded `manifest.json`, unpacks, and enforces the
per-file sha256 + mode inventory — **no network, no registry, no
`DMTOOLS_PACK_REGISTRY`** anywhere in this repo's workflows.

## The factory-agents/ tree at the repo root (workflow glue, also vendored)

`factory-agents/` (repo root) is the commit-time copy of the
`factory-setup-20261215100455.zip` release asset (built by upstream
`ci/release_packs.mjs` from the same tag commit):

- `setup/` — the toolbelt the factory legs execute (`install.sh`,
  `cache.sh`, `fa-session.sh`, `review-verdict.sh`, …)
- `scripts/` — the 17 engine-side scripts the factory glue calls
  (`git-push-guard.sh`, `report-leg-failure.sh`, …)
- `configs/` — the four legacy leg entry configs
  (`bug_development.json`, `story_development.json`, `pr_review.json`,
  `pr_rework.json`) — the guard's parent-config fallback on fresh runners
  (pack `launch.json` stays primary, Wave-2)
- `js/common/` — `legFailureReport.js`, `commentMarkup.js`,
  `ticketKeyShapes.js` (required by `report-leg-failure.sh`)
- `SHA256SUMS` — integrity inventory of everything above

The tree sits at the repo ROOT by design: the dmtools-agentic-workflows
glue's `fetch-factory-setup.sh` compat branch detects it
(`→ compat: factory-agents/ tree is mounted — it wins (FACTORY_ROOT=tree)`),
exports `FACTORY_ROOT=${GITHUB_WORKSPACE}/factory-agents` **instead of
downloading anything from IstiN/dmtools-agents**, and — since upstream
merged the compat fix (IstiN/dmtools-agentic-workflows #107 + #108,
main `b701e07`) — also materializes the 12
`${RUNNER_TEMP}/factory-setup/` literals in `factory-teammate.yml` as a
symlink to this tree (destination `rm -rf`'d first; the two integrity
guards `setup/cache.sh` + `configs/pr_review.json` run before anything is
touched). The gh-178 starvation signature ("compat wins, nothing populates
`RUNNER_TEMP/factory-setup`" — runs 49860580437/49811854508) is therefore
obsolete, and the gh-178 demote workaround (tree under
`.dmtools/factory-agents/`) is reverted. The polygon-owned workflows
(ci-heal, token-burn-kicker) point `FACTORY_ROOT` at the root tree
directly. The two remaining runtime fetches are unchanged (factory kit:
IstiN/dmtools-agentic-workflows; dmtools CLI: epam/dmtools-dart releases).

## Bumping the snapshot

1. Pick the new upstream release tag (`agents-rel-<ts>`).
2. Download ALL its assets into `.dmtools/packs/`
   (`gh release download <tag> --repo IstiN/dmtools-agents --dir .dmtools/packs --clobber`,
   excluding the `factory-setup-*.zip` pair — it becomes the tree, not a pack).
3. `git rm` the superseded `<agent>-<version>.zip(.sha256)` pairs; keep
   `pr_rework-0.1.386.*` until the therapy experiment closes.
4. Update `catalog.json` with the new release's copy.
5. Bump `parent.path` in the affected `.dmtools/runners/fa-*.json`.
6. Refresh `.dmtools/factory-agents/` from the SAME tag: download that
   release's `factory-setup-*.zip` and extract it over
   `.dmtools/factory-agents/` (or
   `git archive <tag> setup scripts` + the engine scripts/configs mapping —
   the zip is the assembled form and is what the compat path would fetch).
7. Update `vars.AGENTS_VERSION` to the new tag (repo settings) so the
   snapshot provenance knob and the factory-sm lane point at it.
8. Never hand-compile a zip: agent changes go upstream via PRs to
   IstiN/dmtools-agents and ride the next release (the ~10-min kicker).

## Verifying a vendored pack (ad-hoc)

Every zip carries its committed sidecar, exactly as shipped upstream:

    shasum -a 256 -c .dmtools/packs/<agent>-<version>.zip.sha256

The factory-agents tree is inventoried by its own `SHA256SUMS`:

    (cd .dmtools/factory-agents && sha256sum -c SHA256SUMS)

## Rollback

Everything is git: `git revert` the snapshot commit, or restore a single
pack with `git checkout <sha> -- .dmtools/packs/<agent>-<version>.zip*`.
Superseded versions (ci_analyst 0.0.4–0.0.7, token_burn_defender
0.0.1–0.2.1, bug/story_development 0.1.369/371, pr_review 0.1.370,
pr_rework 0.1.369) were deleted from HEAD in the same PR — their bytes live
in git history, so the pre-snapshot lanes are one revert away.

## Therapy exception (do not delete)

`pr_rework-0.1.386.zip` (+ `.sha256`) is the workstate-diet experiment
artifact (rework experiment 2026-11-30, built from upstream branch
`ai/rework-experiment-2026-11-30`). It is **not reproducible from any
release** — `fa-rework.json` pins it and the experiment (batch T) is still
open. Every other zip here is byte-identical to its upstream release asset.
