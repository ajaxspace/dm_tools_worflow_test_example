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
| Machine setup | `.dmtools/factory-setup.zip` + `.sha256` (see below — local mode: unpacked by the factory fetch script, upstream #109) |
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

## The setup artifact (.dmtools/factory-setup.zip — local mode)

The setup layer ships as a SEALED ARTIFACT, not as an editable tree:
`.dmtools/factory-setup.zip` + its `.sha256` sidecar are the byte-exact
copies of the upstream release asset `factory-setup-20261215100455.zip`
(built by `ci/release_packs.mjs` from the same tag commit). Content:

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

**Why an artifact and not a tree** (two factory deployment modes): the
tree mode (transparent — `factory-agents/` mounted at the repo root,
upstream compat path, #107/#108) allows editing the setup scripts in
place — which historically let an agent restructure the vendored layout
with the best intentions (gh-178 demote, reverted). This repo runs the
LOCAL mode (upstream IstiN/dmtools-agentic-workflows #109): the zip is
unpacked at run start by the factory's own fetch script —
`FACTORY_SETUP_ZIP` / `factory_setup_zip` input — with the `.sha256`
sidecar verified first (mismatch = loud `::error::`). Updating the setup
layer = replacing BOTH files together from the next release asset; any
drift between zip and sidecar is caught locally by
`test/factory_compat_contract_test.dart` and on the runner by the fetch
script.

**Consumers** (zero dmtools-agents downloads either way):

- ai-teammate legs — `factory-teammate.yml` input
  `factory_setup_zip: .dmtools/factory-setup.zip`;
- ci-heal / token-burn-kicker — call the factory fetch script from the
  factory-kit (main) with `FACTORY_SETUP_ZIP` pointing at the artifact,
  `FACTORY_ROOT` at `${RUNNER_TEMP}/factory-setup`.

The two remaining runtime fetches are unchanged (factory kit:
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
6. Refresh the setup artifact from the SAME tag: download that release's
   `factory-setup-*.zip` and its `.sha256` sidecar, commit BOTH as
   `.dmtools/factory-setup.zip(.sha256)` — never one without the other
   (the contract test recomputes the hash and goes red on drift).
7. Update `vars.AGENTS_VERSION` to the new tag (repo settings) so the
   snapshot provenance knob and the factory-sm lane point at it.
8. Never hand-compile a zip: agent changes go upstream via PRs to
   IstiN/dmtools-agents and ride the next release (the ~10-min kicker).

## Verifying a vendored pack (ad-hoc)

Every zip carries its committed sidecar, exactly as shipped upstream:

    shasum -a 256 -c .dmtools/packs/<agent>-<version>.zip.sha256

The setup artifact carries its committed sidecar too — verify it the same
way (the contract test does exactly this):

    shasum -a 256 .dmtools/factory-setup.zip   # compare with .sha256's hash field

Note `shasum -c` wants the sidecar's embedded FILENAME to match, and the
sidecar keeps the original asset name — compare the hash fields instead.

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
