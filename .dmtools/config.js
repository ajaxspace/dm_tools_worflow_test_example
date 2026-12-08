// Machine loop wiring for THIS repository (see dmtools-agents
// docs/machine-factory-integration.md §5a). The factory resolves leg →
// runner here; runner paths are repo-relative.
module.exports = {
  // Whose login is "the machine" — auto rework and pr_approved arming
  // fire only on PRs authored by this login.
  machineAuthor: 'ajaxspace',
  sm: {
    runners: {
      bug: '.dmtools/runners/fa-bug-dev.json',
      story: '.dmtools/runners/fa-story-dev.json',
      review: '.dmtools/runners/fa-review.json',
      rework: '.dmtools/runners/fa-rework.json'
    }
  },
  // Token-burn defender per-agent patch (configLoader.resolveInstructions →
  // jobParamPatches['token_burn_defender'].customParams.tokenBurnDefender).
  // ADDITIVE block — the pack entry (token_burn_defender-0.0.1.zip) already
  // ships these defaults; this block re-pins the safety knobs for THIS repo
  // and corrects excludeWorkflows to the workflow FILENAMES that exist here
  // (the entry's list predates the polygon kicker filename; deepMerge
  // replaces arrays wholesale, so this list wins). Layers: defaults < entry
  // json < THIS patch < config.tokenBurnDefender section.
  jobParamPatches: {
    token_burn_defender: {
      customParams: {
        tokenBurnDefender: {
          // Dry-run default restored after the enforcing one-shot proved
          // filing (issue #160 for gh-154, tick 46804531484, filed=1) and
          // the stop-proof (agent:skip gate bypass, run 46805181320).
          // TRIGGER GATE (PR #165 rework — makes the enforcing window close
          // at merge): enforcement is possible ONLY on workflow_dispatch
          // runs (the owner's polygon-verification order, "проверяем оба
          // варианта" 2026-12-08, matrix legs V1/V2/Heal are dispatched on
          // the branch ref). Scheduled ticks — and any context without a
          // GitHub event (local eval, foreign CI) — always resolve dry, so
          // the merged main cron can never arm. This patch is the DECISIVE
          // layer: the 0.0.3 one-shot filed #160 with the CLI flag true AND
          // the runner json true, so a gate on the flag alone cannot protect
          // the cron. The kicker's --customParams flag carries the same
          // gate (token-burn-kicker.yml).
          dryRun:
              typeof process !== 'undefined' &&
                      process.env &&
                      process.env.GITHUB_EVENT_NAME === 'workflow_dispatch'
                  ? false
                  : true,
          // Observe-only predicates: findings land in the verdict + run
          // summary but no issue is created for them. P4a (empty-source
          // rows) stays observe-only until the factory-data contract is
          // confirmed against live rows.
          observeOnly: {
            P4a: true,
            P5: true,
            P6: true
          },
          // The same live defaults the entry ships, re-pinned here so the
          // polygon's sensitivity is visible without unzipping the pack.
          graceMinutes: 15,
          strikeThreshold: 2,
          evalWindowRuns: 10,
          caps: {
            dev: 60,
            review: 40,
            rework: 50
          },
          // OWNER DECISION (2026-12-01): effectively unbounded — measure the
          // REAL cost of full-window evidence probing instead of capping at
          // 25. Still a guard against pathology (perPage 100 bounds the run
          // list, so the key population is bounded too). Watch EVIDENCE-BLIND
          // disappearing from the verdict.
          maxKeysPerTick: 1000,
          // Filenames (runInScope matches run.workflowName): this kicker
          // (self), the chaos drills, ci-heal, and the LEG lanes other than
          // the monitored ai-teammate.yml.
          excludeWorkflows: [
            'token-burn-kicker.yml',
            'ci-chaos.yml',
            'ci-code-chaos.yml',
            'ci-heal.yml',
            'ci-params.yml',
            'ci-geo.yml'
          ]
        }
      }
    }
  }
};
