import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

/// Token-burn kicker trigger-gate contract (PR #165 rework regression).
///
/// PR #165 flipped `dryRun:false` into ALL THREE enforcement layers —
/// `.dmtools/config.js` jobParamPatches, `.dmtools/runners/fa-token-burn.json`,
/// and the kicker's `--customParams` CLI flag — with no restore commit and no
/// guard: the moment the PR merges, main's `*/30 * * * *` cron enforces real
/// issue creation (⚠️ review thread on `.dmtools/config.js:37`), contradicting
/// the workflow's own header ("Any real issue creation from this workflow is a
/// bug").
///
/// Repo history pins the layer precedence: the 0.0.3 enforcing one-shot
/// (cfc7bac → fe0effd) FILED (issue #160 for gh-154, scheduled tick
/// 46804531484, filed=1) with the CLI flag `true` AND the runner json `true` —
/// only config.js was `false` — so the config.js jobParamPatches patch is the
/// DECISIVE layer: it beats both the runner json and the CLI flag. A trigger
/// gate must therefore live in config.js itself; gating only the CLI flag
/// cannot protect scheduled ticks.
///
/// The contract (reviewer's trigger-gate alternative, made precedence-proof —
/// every reachable layer agrees in every scenario):
///   1. config.js resolves dryRun from the trigger: ONLY a
///      `workflow_dispatch` run (the verification matrix legs) may enforce;
///      `schedule` — and any other event, and any context without a GitHub
///      event (local eval, foreign CI) — stays dry;
///   2. the runner json stays dry (restored safety default);
///   3. the kicker's `--customParams` flag is computed from the same trigger
///      and is never hardcoded `false`;
///   4. the workflow's safety docs describe the trigger gate — no
///      unconditional "dry run" claims, no "(dry run)" run-summary title.

const configPath = '.dmtools/config.js';
const runnerJsonPath = '.dmtools/runners/fa-token-burn.json';
const kickerPath = '.github/workflows/token-burn-kicker.yml';

/// Evaluates `.dmtools/config.js` in a fresh node process with
/// [githubEventName] exported (absent when null) and returns the resolved
/// `jobParamPatches.token_burn_defender.customParams.tokenBurnDefender.dryRun`.
Future<bool?> resolveDryRun({String? githubEventName}) async {
  final script = [
    'const path = require("path");',
    'const cfg = require(path.resolve(".dmtools/config.js"));',
    'const dryRun = cfg.jobParamPatches.token_burn_defender.customParams'
        '.tokenBurnDefender.dryRun;',
    'console.log(JSON.stringify(dryRun === undefined ? null : dryRun));',
  ].join('\n');
  final environment = Map<String, String>.of(Platform.environment)
    ..remove('GITHUB_EVENT_NAME');
  if (githubEventName != null) {
    environment['GITHUB_EVENT_NAME'] = githubEventName;
  }
  // includeParentEnvironment: false — the map above is already the FULL
  // parent environment (minus GITHUB_EVENT_NAME); with the default true,
  // Dart merges the parent env back in and a removed key would survive.
  final result = await Process.run('node', ['-e', script],
      environment: environment, includeParentEnvironment: false);
  expect(result.exitCode, 0,
      reason: 'config.js must evaluate cleanly under node\n${result.stderr}');
  return switch (result.stdout.trim()) {
    'true' => true,
    'false' => false,
    'null' => null,
    _ => throw StateError('unexpected dryRun output: ${result.stdout}'),
  };
}

void main() {
  group('config.js jobParamPatches dryRun (decisive layer — trigger gate)', () {
    test('stays dry with no GitHub event context (local/foreign eval)',
        () async {
      final dryRun = await resolveDryRun();
      expect(dryRun, isTrue,
          reason: 'a run without GITHUB_EVENT_NAME must resolve DRY — that is '
              'the safety default. The hardcoded dryRun:false arms every '
              'context that loads config.js, including the merged main cron '
              '(PR #165 review thread on .dmtools/config.js:37).');
    });

    test('stays dry on scheduled ticks', () async {
      final dryRun = await resolveDryRun(githubEventName: 'schedule');
      expect(dryRun, isTrue,
          reason: 'the */30 cron must NEVER enforce — the merge lands this '
              'config on main, so scheduled ticks stay dry regardless of any '
              'test window (review thread: "the window must close at merge").');
    });

    test('stays dry on any other trigger (push boundary)', () async {
      final dryRun = await resolveDryRun(githubEventName: 'push');
      expect(dryRun, isTrue,
          reason: 'the gate opens for workflow_dispatch EXACTLY — any other '
              'event (push, pull_request, …) must resolve dry like schedule.');
    });

    test('enforces only on workflow_dispatch (the verification window)',
        () async {
      final dryRun =
          await resolveDryRun(githubEventName: 'workflow_dispatch');
      expect(dryRun, isFalse,
          reason: 'the owner-ordered verification matrix (V1/V2/Heal/'
              'Idempotency) runs via workflow_dispatch on the branch ref — '
              'the gate must open exactly there, without a re-flip commit.');
    });
  });

  group('runner json (fa-token-burn.json) safety default', () {
    test('dryRun is true — restored, never enforcing by itself', () {
      final json =
          jsonDecode(File(runnerJsonPath).readAsStringSync())
              as Map<String, dynamic>;
      final params = json['params'] as Map<String, dynamic>;
      final customParams = params['customParams'] as Map<String, dynamic>;
      final defender =
          customParams['tokenBurnDefender'] as Map<String, dynamic>;
      expect(defender['dryRun'], isTrue,
          reason: 'the runner json must stay dry; the enforcing window is '
              'carried by the trigger-gated layers (config.js + CLI flag), '
              'and repo history proved this json cannot block them — the '
              '0.0.3 one-shot filed #160 with json dryRun:true.');
    });

    test('pins the released pack line (0.2.1) — the branch-build zip is '
        'not re-vendored (thread PRRT_kwDOVf1xH87BkqAM)', () {
      final json =
          jsonDecode(File(runnerJsonPath).readAsStringSync())
              as Map<String, dynamic>;
      final parent = json['parent'] as Map<String, dynamic>;
      expect(parent['path'], '.dmtools/packs/token_burn_defender-0.2.1.zip',
          reason: 'PR #173 shipped pack 0.2.1 (sourceCommit 7cbf1841) to '
              'main with the anchor-heal logic this PR verified PLUS the '
              'epoch probe shape tolerance fix; keeping the 0.1.12-tbf.1 '
              'pin would downgrade main\'s defender and hand any post-merge '
              'dispatched enforcement leg the build without the epoch fix '
              '(reviewer option 1: rebase the window onto 0.2.1).');
      expect(
          File('.dmtools/packs/token_burn_defender-0.1.12-tbf.1.zip')
              .existsSync(),
          isFalse,
          reason: 'the branch-build zip must not linger as a third stale '
              'token_burn_defender vendoring alongside main\'s 0.2.0/0.2.1');
    });
  });

  group('kicker workflow (token-burn-kicker.yml)', () {
    test('--customParams flag is computed from the trigger, never hardcoded '
        'false', () {
      final yaml = File(kickerPath).readAsStringSync();
      expect(yaml.contains(r'"dryRun\":$DRYRUN'), isTrue,
          reason: 'the --customParams flag must interpolate the trigger-'
              'computed DRYRUN value (reviewer alternative: "keep the '
              'enforcing flag only when github.event_name == '
              'workflow_dispatch")');
      expect(yaml.contains(r'"dryRun\":false'), isFalse,
          reason: 'a hardcoded dryRun:false flag enforces scheduled ticks '
              'whenever config.js loses precedence — the flag must be '
              'computed per trigger');
      expect(yaml.contains(r'"dryRun\":true'), isFalse,
          reason: 'a hardcoded dryRun:true flag would kill the dispatched '
              'verification legs the PR exists for');
    });

    test('flag gate branches on GITHUB_EVENT_NAME (schedule → dry, '
        'dispatch → enforcing)', () {
      final yaml = File(kickerPath).readAsStringSync();
      expect(
        yaml.contains('if [ "\$GITHUB_EVENT_NAME" = "workflow_dispatch" ]'),
        isTrue,
        reason: 'the run script must gate DRYRUN on the trigger, mirroring '
            'the config.js gate (same env var, same constant)',
      );
      expect(yaml.contains('DRYRUN=false'), isTrue,
          reason: 'the workflow_dispatch branch must compute the enforcing '
              'value');
      expect(yaml.contains('DRYRUN=true'), isTrue,
          reason: 'every other trigger must compute the dry value');
    });

    test('safety docs describe the trigger gate (no stale dry-run claims)',
        () {
      final yaml = File(kickerPath).readAsStringSync();
      final header = yaml.substring(0, yaml.indexOf("name: 'Token"));
      expect(header.contains('workflow_dispatch'), isTrue,
          reason: 'the header SAFETY paragraph must state the trigger gate — '
              'during the window it is the ONLY true statement about when '
              'filing happens (💡 review thread on the header lines)');
      expect(yaml.contains('token_burn_defender result (dry run)'), isFalse,
          reason: 'the run-summary title must not claim a dry run while '
              'dispatched legs are expected to file (💡 review thread on '
              'line 116)');
    });
  });
}
