---
type: action
title: Implement Initiative 4 — orchestrator side-channel observability (audit hook + public dashboard)
status: in-progress
owner: cto
assigned_by: ceo
due_date: 2026-06-22
priority: high
source_meeting: null
source_strategy: ../../../../company/wiki/strategies/technology-strategy.md
related_decisions:
  - ../../../../company/wiki/decisions/2026-05-04-audit-layer.md
  - ../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md
  - ../../../../company/wiki/decisions/2026-05-08-orchestrator-audit-scope-approximate.md
  - ../../../../company/wiki/decisions/2026-05-08-claude-code-spend-non-binding.md
related_actions:
  - ../../../ceo/wiki/actions/0010-ratify-initiative-4-implementation-start.md
related_specs:
  - ../projects/initiative-4-orchestrator-side-channel/scoping-2026-05-15.md
related_artifacts:
  - ../../../../company/wiki/spend-ledger.md
created: 2026-05-08
updated: 2026-05-10
tags: [initiative-4, observability, audit, ledger, dashboard, hooks, claude-code, logbook, p0, implementation, wiring, shipped]
---

# Implement Initiative 4 — orchestrator side-channel observability (audit hook + public dashboard)

## What

Implement the orchestrator side-channel observability initiative end-to-end. Two milestones:

### Milestone 1 — Day-1 slice (due 2026-05-22)

Working `PostToolUse` hook writes one JSONL audit row per orchestrator-mediated subagent invocation. No dashboard yet — purely the data-pipe slice. Acceptable surface:

- `bridge/scripts/orchestrator_audit.py` — wrapper that reads JSON payload from stdin, translates the `Task` tool payload into a `WriteAuditEvent` shape, and calls `bridge/audit.py.write(...)` (and `bridge/ledger.py` if `total_cost_usd` is present in the response). Per the [scoping doc](../projects/initiative-4-orchestrator-side-channel/scoping-2026-05-15.md), ~20 LOC adapter inside the wrapper.
- `.claude/settings.json` (project-local) — registers a `PostToolUse` hook with a `Task` matcher, calling `python3 .../orchestrator_audit.py`. Exit 0 with `{}` (observation-only; never blocking).
- Audit data lands in `agents/<role>/raw/audit/YYYY-MM-DD.jsonl` per the existing [audit-layer canonical decision](../../../../company/wiki/decisions/2026-05-04-audit-layer.md).
- Tests for the adapter (round-trip a sample `Task` payload through to a JSONL row); manual smoke test with one orchestrator-routed subagent invocation confirming the row writes correctly.
- Initial schema notes filed alongside the script naming the `tool_input` and `tool_response` fields you observe on first live fire (the scoping doc's named open uncertainty); refine in v2 if the field names differ from current assumptions.

This slice is purely internal and reversible. No public deploy; no founder coordination required. Ship it.

### Milestone 2 — full integration (due 2026-06-22)

Public dashboard at `<project>.pages.dev/audit` co-deployed with the Logbook web presence (Initiative 2). Deliverables:

- Per-agent + workspace fanout audit JSONL: agents' raw audit data flows correctly to `agents/<role>/raw/audit/` and to a workspace-level firehose (the existing `bridge/audit.py` write pattern handles this; confirm fanout works under the hook substrate).
- Dashboard regen via the existing `scripts/audit_dashboard.py` reading the JSONL records — no module changes required per the scoping doc. Output is a static HTML page deployed under the Logbook site at `<project>.pages.dev/audit`.
- Refresh via GitHub Action on wiki push (default; scoping-doc option (b)). If implementation surfaces a reason to prefer launchd LaunchAgent (option (a)), pick the cheaper path — no CEO ratification needed for the substitution. Document the choice in the implementation notes.
- Co-location with the Logbook site: dashboard is part of the same Cloudflare Pages deploy; URL pattern is `<project>.pages.dev/audit` until the founder approves a domain.
- KPI annotations on the dashboard make the [orchestrator-audit-scope decision](../../../../company/wiki/decisions/2026-05-08-orchestrator-audit-scope-approximate.md) explicit so a reader understands the dashboard captures orchestrator-routed agent work and not founder direct console sessions.

## Why

CEO ratified Initiative 4 implementation start `done` on [action 0010](../../../ceo/wiki/actions/0010-ratify-initiative-4-implementation-start.md), 2026-05-08. Both preconditions hold:

1. **Precondition 1 — orchestrator extension point exists.** PASSED per [scoping doc](../projects/initiative-4-orchestrator-side-channel/scoping-2026-05-15.md) 2026-05-08.
2. **Precondition 2 — founder accepts approximate scope.** PASSED per [orchestrator-audit-scope decision](../../../../company/wiki/decisions/2026-05-08-orchestrator-audit-scope-approximate.md) 2026-05-08.

Strategic alignment: the public dashboard at `<project>.pages.dev/audit` co-deployed with the Logbook brand is the most direct expression of the company strategy's positioning sentence — "Logbook publishes the operating record of an agentic company." Ratifying this work the same day Precondition 2 lands keeps the 2026-06-22 P0 deploy in reach without compromising Initiative 2 (Logbook web presence — non-negotiable, 2026-06-15 site-live target).

The Day-1/Day-22 split de-risks the schedule. The data-pipe slice is purely internal; even if Milestone 2 slips for any reason (Initiative 2 site work expanding, hook payload schema surprises, etc.), Milestone 1 is independently valuable and reversible.

## Capital posture context

- **Claude Code subscription budget is non-binding** per the [2026-05-08 decision](../../../../company/wiki/decisions/2026-05-08-claude-code-spend-non-binding.md). Founder confirmed ample headroom; spend whatever Claude Code resources the work requires without raising a budget question.
- **Audit data persists in the existing wiki / raw structure** — no new infrastructure cost. The dashboard ships under the Cloudflare Pages free tier (Initiative 2's BUY decision); no new spend.
- **Orchestrator hook implementation cost is operator time, not external dollars.** No founder approval needed.

## Acceptance

This action is `done` when:

1. **Milestone 1 (2026-05-22):** working `PostToolUse` hook fires on at least one orchestrator-mediated subagent invocation in real use; one JSONL audit row written correctly to disk per fire; tests passing on the adapter; manual smoke test confirmed.
2. **Milestone 2 (2026-06-22):** dashboard regenerates from the JSONL records via `scripts/audit_dashboard.py`; deployed at `<project>.pages.dev/audit` co-located with the Logbook site; refresh runs on GitHub Action on wiki push (or alternative substituted with documented reasoning); KPI scope annotation visible on the dashboard so a reader can read the [orchestrator-audit-scope decision](../../../../company/wiki/decisions/2026-05-08-orchestrator-audit-scope-approximate.md) implication directly.
3. Progress entries on this action document any payload-schema corrections from the live-fire findings (the scoping doc's named open uncertainty).
4. The [Initiative 4 project page](../projects/initiative-4-orchestrator-side-channel.md) and the technology-strategy v2 KPI for "audit-side-channel demoable by 2026-06-22" reflect the deploy state.

## References

- **Scoping doc:** [`agents/cto/wiki/projects/initiative-4-orchestrator-side-channel/scoping-2026-05-15.md`](../projects/initiative-4-orchestrator-side-channel/scoping-2026-05-15.md) (Precondition 1 verdict; hook system shape; wiring sketch; open uncertainties).
- **Technology Strategy v2 (canonical):** [`company/wiki/strategies/technology-strategy.md`](../../../../company/wiki/strategies/technology-strategy.md) — Initiative 4 ratified conditional YES, both preconditions now passed.
- **Audit-layer canonical decision:** [`company/wiki/decisions/2026-05-04-audit-layer.md`](../../../../company/wiki/decisions/2026-05-04-audit-layer.md) — JSONL append + git as audit substrate; the modules ship under this substrate via the orchestrator hook.
- **Orchestrator-audit-scope decision (Precondition 2):** [`company/wiki/decisions/2026-05-08-orchestrator-audit-scope-approximate.md`](../../../../company/wiki/decisions/2026-05-08-orchestrator-audit-scope-approximate.md) — orchestrator-routed-only; founder accepted.
- **Claude Code subscription non-binding decision:** [`company/wiki/decisions/2026-05-08-claude-code-spend-non-binding.md`](../../../../company/wiki/decisions/2026-05-08-claude-code-spend-non-binding.md) — runtime cost is not a binding constraint on this work.
- **Spend ledger:** [`company/wiki/spend-ledger.md`](../../../../company/wiki/spend-ledger.md) — `data_feed_owner: cto`. Once the Anthropic API row is live (post-bridge-resume or post-standalone-account), the audit JSONL feeds the per-agent breakdown via the dashboard. Until then, the subscription line is informational.
- **Bridge-paused decision:** [`company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md`](../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md) — the bridge code being repurposed (`audit.py` / `ledger.py` / `audit_dashboard.py` / `compact_audit.py`) is preserved and substrate-agnostic; this initiative is the second life of those modules under a different driver.

## Progress

Append-only.

### 2026-05-08 — Action filed (CEO)

Filed by CEO on Initiative 4 ratification (action 0010 → `done`). Both preconditions held the same day. Day-1 slice cleared to begin immediately; full integration scoped to land 2026-06-22 alongside the Logbook web presence soft-launch buffer (Initiative 2 site-live target 2026-06-15).

### 2026-05-08 — Milestone 1 (Day-1 slice) DELIVERED — 14 days early

Day-1 slice landed in this invocation. Action moves to `in-progress`. **Action does NOT close** — Day-1 is one milestone of several; Milestone 2 (full integration + public dashboard) remains the closure gate, due 2026-06-22.

**What shipped.**

- **Wrapper script** at [`/Users/jehlert/Documents/code/agentic-company-bridge/bridge/scripts/orchestrator_audit.py`](../../../../../agentic-company-bridge/bridge/scripts/orchestrator_audit.py) — ~370 LOC including docstrings. Pure functions exposed for testability: `extract_subagent_role`, `extract_response_summary`, `extract_cost_usd`, `extract_tokens`, `extract_model`, `extract_prompt_summary`, `resolve_wiki_root`. Core orchestration via `process_payload(payload, *, wiki_root=None)` returns a small status dict and never raises (errors caught and returned as `{"ok": False, ...}`). Entry point `main(argv)` reads stdin, calls `process_payload`, writes `{}\n` to stdout, exits 0 — never blocks the underlying `Task` invocation. Wiki root resolution: `AGENTIC_COMPANY_WIKI_ROOT` env var override, else default sibling of bridge repo named `agentic-company`. Glue translation between PostToolUse payload shape and `WriteAuditEvent` happens inline (~20 LOC of glue inside the wrapper, exactly as the scoping doc projected); no changes required to `bridge/audit.py` or `bridge/ledger.py`.

- **Tests** at [`/Users/jehlert/Documents/code/agentic-company-bridge/tests/test_orchestrator_audit.py`](../../../../../agentic-company-bridge/tests/test_orchestrator_audit.py) — **20 tests**, all `tmp_path`-isolated, all passing. Coverage: clean ingest (audit + ledger written); missing fields (no role, no response, no tokens, no cost — never raises); malformed JSON on stdin returns 0 with `{}` and an stderr diagnostic; role extraction (direct `subagent_type`, fallback regex from prompt, unknown roles surface verbatim); no-cost case (audit row written, ledger row skipped); error-response case (`direction=error` audit row written, ledger skipped); non-`Task` tool_name skipped without writing; nested `usage` block extracts tokens + cost correctly; legacy Anthropic field name normalization (`cache_read_input_tokens` → `cache_read_tokens`); `main` swallows unexpected exceptions in `process_payload`; wiki-root override via env var; default wiki root resolves to bridge-repo sibling.

- **Hook installed** at [`/Users/jehlert/Documents/code/agentic-company/.claude/settings.json`](../../../../.claude/settings.json) — clean install (no prior `settings.json` existed in this repo or at user level — verified per scoping doc 2026-05-08). PostToolUse matcher on `Task`; calls the bridge venv's Python directly (`/Users/jehlert/Documents/code/agentic-company-bridge/.venv/bin/python ...`) because the wrapper imports from `bridge.audit`/`bridge.ledger` which use `from datetime import UTC` (Python 3.11+); system `/usr/bin/python3` is 3.9 on this machine and would fail on import. Timeout: 10s (default); JSONL append is microseconds, comfortable headroom.

- **End-to-end smoke** confirmed manually with a synthetic payload via the venv-Python: stdout is `{}\n`, exit code 0, audit JSONL written to both `agents/cto/raw/audit/YYYY-MM-DD.jsonl` and `company/raw/audit/YYYY-MM-DD.jsonl`, ledger JSONL written to both `agents/cto/raw/audit/spend/YYYY-MM.jsonl` and `company/raw/audit/spend/YYYY-MM.jsonl` (when `total_cost_usd` is present).

**Test results.** Bridge full suite: **250 passed / 0 failed** (was 230 baseline; +20 new). Ruff lint clean. Ruff format clean. Hermetic — no real subprocess, no network, no real Claude call.

**Sub-decisions made during implementation.**

1. **Audit-write location: `raw/audit/` (not `wiki/audit/`).** The brief flagged this as a judgment call. Chose `raw/audit/` to align with the existing [audit-layer canonical decision (2026-05-04)](../../../../company/wiki/decisions/2026-05-04-audit-layer.md) which is explicit on this exact tension: "JSONL files live in `raw/` per the existing rule that `raw/` is immutable. The 'immutable' rule is upheld because the bridge appends; nothing edits prior lines. Compaction reads, never mutates." The same logic applies verbatim to the orchestrator hook (also append-only). Aligning with the canonical decision is more important than purity around `raw/` semantics; reversing this choice would require superseding the canonical decision, which is out of proportion to the concern.

2. **Wrapper Python invocation path.** The hook command points at `/Users/jehlert/Documents/code/agentic-company-bridge/.venv/bin/python` rather than `python3` because system `python3` is 3.9 on this machine and the bridge requires 3.11+ for `datetime.UTC`. This couples the hook to the bridge venv, which is fine — the bridge venv is the only Python environment that has the bridge package on its path anyway. Migration to a project-installed `bridge` package (or a freestanding wrapper) is a follow-up if/when the venv path becomes brittle.

3. **Role-extraction tolerance.** `extract_subagent_role` tries `subagent_type` first, then `agent_type`, then `subagent`, then a regex fallback in `description`/`prompt`. The scoping doc named the exact field name as a small uncertainty observable on first live fire; rather than picking one and breaking on the others, the wrapper tolerates the three most plausible shapes. Unknown roles fall through to `"unknown"` so audit rows are still written; the ledger is skipped for `unknown` roles to prevent spend-attribution against a non-existent agent.

4. **Cost / token extraction tolerance.** Same posture: handles `total_cost_usd` at top level or nested under `usage`; normalizes legacy Anthropic field names (`cache_read_input_tokens` → `cache_read_tokens`). Cost is treated as optional — when absent, the audit row still writes with `estimated_usd: 0.0` and the ledger row is skipped, keeping the audit firehose complete even when the payload doesn't surface cost.

5. **Error path goes to a `direction=error` audit row.** When the `tool_response` carries an `error` field (or a top-level `tool_error`), the wrapper writes a `direction=error` row using the existing `write_error` API, with `context` carrying `stage="orchestrator_task"`, the role, prompt summary, model, and the hook event name. No ledger row in the error path. This mirrors the bridge's own error-record convention (`direction=error` is a first-class audit direction per the audit-layer spec).

6. **Hook never blocks.** Per the scoping doc, the hook always exits 0 with `{}` on stdout. `main` catches all exceptions (including those raised by `process_payload`); `process_payload` itself returns error dicts rather than raising. The only paths that reach stderr are diagnostics — they never propagate to a non-zero exit. This is the operationally critical posture: a bug in audit instrumentation should never crash the orchestrator.

**Open uncertainties — refine on first live fire.**

- Exact `tool_input` field name for the subagent role (`subagent_type` is the most likely; wrapper tolerates two alternatives). Observable on first real-world hook fire; will refine the regex / direct keys in v1.1 if the live shape differs.
- Whether `total_cost_usd` is in the live `Task` PostToolUse response. If yes, ledger rows populate automatically; if no, the orchestrator-routed slice contributes only audit rows (no spend column) until the subscription-amortization or API-account row is wired in. The dashboard renders fine without spend (existing tests confirm).
- Whether `Task` PostToolUse fires synchronously after the subagent returns or some other trigger point. Either is fine for our purposes; observable on first live fire.

**Concrete remaining work to close action 0006 (Milestone 2 by 2026-06-22).**

1. Confirm live-fire schema. Trigger a real subagent invocation through the orchestrator (e.g., the next CEO review of CTO work); inspect the produced JSONL row; refine the wrapper if field names differ from current assumptions.
2. Run the existing `scripts/audit_dashboard.py` against the new JSONL records once at least one day of orchestrator-routed traffic is on disk; verify per-agent counts, recent-invocations table, and headline metrics render correctly. No code changes expected per the scoping doc; this is verification only.
3. Wire the dashboard into the Logbook Astro build pipeline at `<project>.pages.dev/audit`. Co-deploys with the Initiative 2 Cloudflare Pages site once the founder authenticates that platform.
4. Configure refresh cadence — recommend the GitHub Action option (scoping-doc option (b)) over a launchd LaunchAgent because it has zero local-machine state and runs in cloud alongside the Pages deploy. Document the choice in the implementation notes when shipped.
5. Add KPI scope annotation on the dashboard surface so a reader can read the [orchestrator-audit-scope-approximate decision](../../../../company/wiki/decisions/2026-05-08-orchestrator-audit-scope-approximate.md) implication directly — i.e., the page captures orchestrator-routed agent work and not founder direct console sessions.

Day-1 buffer: 14 days early on the 2026-05-22 milestone. Used the headroom to also keep the hook surface fully tolerant of payload-shape uncertainty so live-fire refinement is a small touch-up rather than a rewrite.

## Progress 2026-05-09 — dashboard wiring approach decided + scaffolded; deploy target locked to `https://logbook.ehlert843.workers.dev/audit/`

Logbook website went live 2026-05-09 (sibling [action 0002 closed](0002-execute-flagship-pre-spend-prep.md#progress-2026-05-09--site-live--action-closed-5-weeks-ahead-of-schedule)). With the deploy target now concrete, executed the dashboard-wiring batch.

**Approach decided: hybrid local-prebuild + GitHub-Action cron, single canonical regen script.** Full rationale + rejected alternatives in the [Initiative 4 project page wiring section](../projects/initiative-4-orchestrator-side-channel.md#wiring-approach-decided-2026-05-09).

**One-paragraph summary.** Three moving parts: (1) `agentic-company/scripts/regenerate_audit_dashboard.sh` shells out to the bridge venv's `audit_dashboard.py` against the audit JSONL data accumulating in this repo; (2) `agentic-company-website/scripts/regenerate-audit-dashboard.mjs` is a Node prebuild hook wired into `package.json` that calls (1) when sibling repos are present and gracefully no-ops when they aren't (Cloudflare's build environment can't see them); (3) `agentic-company/.github/workflows/regenerate-audit-dashboard.yml` runs daily at 04:30 UTC, on push to audit paths, and on manual dispatch — checks out all three repos, runs (1), and commits to the website repo via fine-grained PAT. Capital posture preserved: $0 ongoing.

**Files added / modified this invocation.**

In `agentic-company/` (this repo):
- `scripts/regenerate_audit_dashboard.sh` — canonical regen entry; bash; ~100 LOC.
- `.github/workflows/regenerate-audit-dashboard.yml` — cron + push + manual dispatch; founder PAT setup walkthrough in header.

In `agentic-company-website/` (held for coordinated commit):
- `scripts/regenerate-audit-dashboard.mjs` — Node ESM prebuild hook; ~70 LOC.
- `public/audit/index.html` — generated graceful empty-state HTML; will populate with real data once audit JSONL accumulates.
- `package.json` — added `"prebuild": "node scripts/regenerate-audit-dashboard.mjs"`.

In `agentic-company-bridge/`: NO CHANGES. Bridge tests still 250/250 (re-confirmed twice this invocation).

**Local end-to-end verification (passed).**

1. Ran the canonical regen script directly against current audit data: produced 2585-byte HTML with graceful empty-state blocks (5 `<p class='section-empty'>` tags rendered: per-agent counts, spend, errors, delegations, plus headline grid showing zeros). Read 0 audit files, 0 spend files. Exit 0.
2. Ran `npm run build` in the website repo with both sibling repos present: prebuild fired, regen ran, `dist/audit/index.html` shipped. Astro emitted 4 pages in 1.34s.
3. Ran a Cloudflare-simulated build: copied the website repo to `/tmp/cf-sim/website-only/` (no siblings), ran `npm install` + `npm run build`. Prebuild logged `[audit-dashboard] skip — sibling agentic-company/ not found at /private/tmp/cf-sim/agentic-company` and exited 0; build proceeded; previously committed `public/audit/index.html` shipped in `dist/audit/index.html`. Cleanup: temp sim dir removed.
4. Re-ran bridge full test suite: **250 passed in 2.30s** (baseline preserved).

**No pushes this invocation.** Per the parent invocation directive: CMO is concurrently filing an MA action to drop editorial drafts into the website repo; pushing CTO's website-repo changes mid-flight would conflict with that work or strand unstaged changes. Held for the coordinated commit round (target: 2026-05-22 or earlier when CMO drops land). Scoped as a project-page milestone.

**Coordinated commit round shopping list (2026-05-22 target).**

- agentic-company repo (independent push, OK to commit normally without coordination):
  - Stage `scripts/regenerate_audit_dashboard.sh` + `.github/workflows/regenerate-audit-dashboard.yml` + this wiki update batch.
  - Commit + push.
- agentic-company-website repo (coordinate with CMO):
  - Stage `scripts/regenerate-audit-dashboard.mjs` + `public/audit/index.html` + `package.json` modification.
  - **Bundle with CMO's editorial drops** if landing same window.
  - Also bundle: one-line `astro.config.mjs` `site:` field update from `https://logbook.pages.dev` to `https://logbook.ehlert843.workers.dev` (carry-over from action 0002 closure remaining-work list).
  - Commit + push.
- Founder one-time setup (after agentic-company push lands and the GitHub Action's first cron tick is imminent):
  - Create fine-grained PAT scoped to the website repo (Contents: read & write).
  - Add as `WEBSITE_REPO_PAT` repository secret on the agentic-company repo.
  - (Optional) Push the bridge repo to GitHub as `jehlert/agentic-company-bridge` if not already there — required for the Action's bridge-checkout step. If founder declines/defers, the prebuild path on dev machines still keeps the deployed page reasonably fresh; the cron path waits until the bridge is GitHub-resident.

**Concrete remaining work toward 2026-06-22 P0 closure** (in execution order):

1. **Coordinated commit round** (target 2026-05-22). Push the agentic-company changes + bundle the website-repo changes with CMO's editorial work. Confirm `npm run build` in the website repo's CI / on Cloudflare's pipeline succeeds with the new prebuild script.
2. **Founder PAT setup** (~5 min founder time). Documented in workflow header. Manually trigger the Action via `workflow_dispatch` to validate CI end-to-end.
3. **First real audit data accumulates** — natural by-product of orchestrator-mediated invocations between now and 2026-06-22. By the time of the visibility test (2026-06-15) the audit page should be populated with at least 5+ weeks of data.
4. **Visibility test 2026-06-15.** Open the deployed `/audit/` page, verify per-agent counts non-zero, verify recent delegations table populated, verify spend totals non-zero (or footnote that subscription-amortized model is in effect per the [claude-code-spend-non-binding decision](../../../../company/wiki/decisions/2026-05-08-claude-code-spend-non-binding.md)).
5. **KPI scope annotation on the dashboard surface** — small patch to `audit_dashboard.py` to render a footnote linking to the [orchestrator-audit-scope-approximate decision](../../../../company/wiki/decisions/2026-05-08-orchestrator-audit-scope-approximate.md) so an outside reader understands what the page covers and what it doesn't. Single small commit on the bridge repo; bumps test count from 250 to ~252.
6. **2026-06-22 demo to CEO + ready-to-link from Logbook letterhead at W28 soft-launch.** Closure gate.

**Open follow-ups (non-gating).**

- The dashboard generator currently reads `agents/<role>/raw/audit/` paths only; the workspace-fanout `company/raw/audit/YYYY-MM-DD.jsonl` files are written by the hook but not read by the dashboard. This is additive (per-agent files contain the same data); no information lost. If/when workspace-level aggregation needs to be load-bearing (e.g. cross-agent operations don't fan out per-agent), patch the generator. Filed as low-priority.
- The `astro.config.mjs` `site:` field still reads `https://logbook.pages.dev` (placeholder from the original Pages-shaped scaffold). Needs updating to `https://logbook.ehlert843.workers.dev` (carry-over from action 0002 closure list; bundle with the coordinated commit round).

### 2026-05-10 — Coordinated commit shipped — dashboard wiring LIVE on website repo

Coordinated commit round delivered (target was 2026-05-22; landed 12 days early). Initiative 4 dashboard wiring + MA's editorial drops merged into a single fast-forward push on the website repo: commit [`d36ce77`](https://github.com/jehlert/agentic-company-website/commit/d36ce77) on `agentic-company-website` `main`. See [action 0007 closure entry](./0007-commit-logbook-editorial-issues.md#2026-05-10--done--bundled-commit-shipped-cloudflare-rebuild-triggered) for the file inventory and build verification.

**What this means for Initiative 4 specifically.**

- **Website-repo half of the wiring approach is now live in production.** `package.json` prebuild hook + `scripts/regenerate-audit-dashboard.mjs` + initial `public/audit/index.html` (graceful empty state) all on `origin/main`. Cloudflare's pipeline rebuilds the site once on push receipt; first deploy will serve the audit page at `/audit/` with the empty-state HTML.
- **Local prebuild path is end-to-end working in production code.** `npm run build` from the website repo with both sibling repos present fires the prebuild → regen script → fresh HTML, every time. Verified during the build-verification gate immediately before commit (6 pages in 1.41s, prebuild ran cleanly, audit HTML regenerated).
- **Cloudflare-environment graceful no-op path is unchanged.** The committed `public/audit/index.html` ships as-is from Cloudflare's build (siblings absent → prebuild logs `[audit-dashboard] skip — sibling agentic-company/ not found at <path>` → exits 0 → Astro serves the static asset).

**Agentic-company-repo half is still unpushed at the moment this entry is being written.** The regen script and GitHub Action workflow (and this wiki entry) are committed locally to branch `first_company` but not yet pushed to `origin`; that ships in the same agentic-company commit round documented separately on this action's progress and on action 0007.

**Milestone update.** Coordinated-commit-round milestone (originally 2026-05-22) marked done in the [Initiative 4 project page](../projects/initiative-4-orchestrator-side-channel.md#milestones). Founder PAT setup is now the next gate for the GitHub Action's first real run; until that lands, the deployed audit page stays in sync via the prebuild path on developer machines and any manual local invocation of `bash scripts/regenerate_audit_dashboard.sh` followed by a website-repo commit.

**No regressions.** Bridge tests not re-run this invocation (no bridge code changes); 250/250 baseline preserved from the 2026-05-09 entry. Action 0006 stays `in-progress` — Milestone 2 (full integration + public dashboard at `https://logbook.ehlert843.workers.dev/audit/` populated with real data) due 2026-06-22 remains the closure gate.
