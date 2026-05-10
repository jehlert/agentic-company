---
type: project
title: Initiative 4 — Orchestrator Side-Channel Observability
status: in-progress
lead: cto
meetings_count: 0
created: 2026-05-08
updated: 2026-05-10
parent_strategy: ../../../../company/wiki/strategies/technology-strategy.md
related_decisions:
  - ../../../../company/wiki/decisions/2026-05-04-audit-layer.md
  - ../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md
tags: [initiative-4, observability, audit, dashboard, scoping, conditional-yes, wiring]
---

# Initiative 4 — Orchestrator Side-Channel Observability

## Goal

Repurpose the paused bridge's substrate-agnostic `audit.py` / `ledger.py` / `audit_dashboard.py` / `compact_audit.py` modules behind a thin orchestrator hook so that every orchestrator-mediated subagent invocation appends one audit row (and where derivable, one ledger row). The existing dashboard generator then renders the company's running operating tally as a single static HTML page deployed at `<project>.pages.dev/audit` co-located with the [Logbook web presence (Initiative 2)](../strategies/technology-strategy.md#2-logbook-web-presence--new-flagship-p0--site-live-by-2026-06-15-soft-launch-ready-by-2026-07-08).

**Strategic alignment.** Per [technology-strategy v2 Initiative 4 (canonical)](../../../../company/wiki/strategies/technology-strategy.md), the audit page is a Logbook artifact in the literal sense — a public surface that says "here is everything this agentic company has done this week, with timestamps and costs" is the most direct expression of the company's positioning sentence ("Logbook publishes the operating record of an agentic company"). The initiative survives the bridge pause for this reason; without the alignment the audit work would have been deferred indefinitely.

Done looks like: an outside reader can navigate to `<project>.pages.dev/audit`, see headline metrics for the trailing 7 / 30 days, see per-agent invocation counts, see model spend, see recent delegations and errors — all generated from JSONL audit records produced automatically by orchestrator hook fire on every Task-tool invocation.

## Status

**2026-05-10 — `in-progress`. Dashboard wiring SHIPPED on website repo via coordinated commit.** Website-repo half of the wiring is now live on `origin/main` of `agentic-company-website` ([commit `d36ce77`](https://github.com/jehlert/agentic-company-website/commit/d36ce77), bundled with MA's W28-W30 editorial drops per [action 0007](../actions/0007-commit-logbook-editorial-issues.md)). Cloudflare's pipeline rebuilds the site on push receipt; first deploy serves `/audit/` with the graceful empty-state HTML. Local prebuild path verified end-to-end (`npm run build` → 6 pages in 1.41s, prebuild fires, audit HTML regenerates, schema-validated). Coordinated-commit milestone done 12 days ahead of 2026-05-22 target. Founder PAT setup is now the next gate for the GitHub Action's daily cron run; until then, the deployed page stays in sync via the prebuild path on developer machines.

**2026-05-09 — `in-progress`. Dashboard wiring approach decided + scaffolded.** Logbook website went live 2026-05-09 (action 0002 closed); deploy target for the audit dashboard is now concrete: **`https://logbook.ehlert843.workers.dev/audit/`** (post-Worker-rename canonical; current URL pre-rename: `https://update-worker-name-to-agentic-comp-b75f-agentic-company-website.ehlert843.workers.dev/audit/`). Wiring approach: hybrid local-script + Astro-prebuild + GitHub-Action-cron. See [Wiring approach](#wiring-approach-decided-2026-05-09) section below. Files added/modified this invocation listed there. **Website-repo changes prepared but NOT pushed** — held for coordinated commit round per parent invocation directive (CMO concurrently filing MA action to drop editorial drafts into website repo). Bridge tests untouched: 250/250 baseline preserved.

**2026-05-08 — Milestone 1 (Day-1 slice) DELIVERED 14 days early.** Wrapper script + tests + hook installation shipped; bridge full suite at 250/250 passing. See [action 0006 progress entry](../actions/0006-implement-initiative-4-orchestrator-side-channel.md#2026-05-08--milestone-1-day-1-slice-delivered--14-days-early).

**Original scoping context (2026-05-08).** Initiative ratified as conditional YES by [CEO in the v2 strategy review](../strategies/technology-strategy.md#2026-05-08--ceo-review--approved-published-to-canonical-v2). Two preconditions named:

1. **Orchestrator extension point exists** — Claude Code surfaces a hook point we can call from a small Python module (post-invocation callback, wrapper, or explicit subagent-return event). **CTO scoping doc resolves this**; see [scoping-2026-05-15.md](initiative-4-orchestrator-side-channel/scoping-2026-05-15.md).
2. **Founder accepts approximate scope** — KPI text "100% of CEO/CMO/CTO actions traceable end-to-end" reads as "100% of orchestrator-routed invocations" (same scope a Slack-routed bridge would have given us). Routed by CEO to founder as queue item #11; not a CTO gate.

Action 0004 (pause-and-refocus) closed `done` 2026-05-08 once v2 canonical landed; the scoping doc here is the next gate. If Precondition 1 passes the scoping doc and Precondition 2 lands a yes from the founder, implementation starts on the v2 milestone trail (`bridge/orchestrator_hook.py` shipped 2026-05-22; dashboard regenerates from real data 2026-06-15; deployed at `<project>.pages.dev/audit` 2026-06-22).

## Stakeholders

- [CTO](../../cto.md) — owner; scoping, hook implementation, dashboard generator integration, deployment.
- CEO — sponsor; ratifies verdict on the scoping doc; routes Precondition 2 to founder.
- Founder — Precondition 2 disclosure question (yes/no on approximate-scope KPI interpretation); ultimate authority on whether the dashboard becomes a public Logbook surface.
- CMO / Creative — downstream consumers if the dashboard goes public alongside the Logbook letterhead at soft-launch.

## Architecture (proposed)

Three components, all already on disk:

1. **`bridge/orchestrator_hook.py`** *(new, ~100 LOC + tests)* — fires on every orchestrator-mediated subagent invocation. Reads the hook payload (PreToolUse / PostToolUse for the `Task` tool, per Claude Code's hook system), extracts `subagent_type`, prompt summary, response summary, model, cost (where derivable from `total_cost_usd` in session metadata), and writes one audit row + (where applicable) one ledger row. Exit code 0 always — never block the orchestrator turn.
2. **`bridge/audit.py`** + **`bridge/ledger.py`** *(reused as-is)* — JSONL append-and-fanout writers. 96%-tested. Substrate-agnostic; do not care whether the event came from Slack or from the orchestrator hook.
3. **`scripts/audit_dashboard.py`** + **`scripts/compact_audit.py`** *(reused as-is)* — single-static-HTML generator (98% covered) + nightly per-agent log compactor (97% covered). Both consume the JSONL output of (2); both work unchanged under the new driver.

Cross-cutting:

- **Deploy target.** Cloudflare Pages free tier (per [Initiative 2](../strategies/technology-strategy.md#2-logbook-web-presence--new-flagship-p0--site-live-by-2026-06-15-soft-launch-ready-by-2026-07-08)) at `<project>.pages.dev/audit`. Page is static HTML regenerated on a cadence (nightly via launchd or a GitHub Action; TBD post-implementation-start).
- **Source path for audit data.** `agents/<role>/raw/audit/YYYY-MM-DD.jsonl` per-agent + `company/raw/audit/YYYY-MM-DD.jsonl` workspace-level fanout. Same schema as the bridge would have written; data lives in the wiki repo (existing audit-layer canonical decision).
- **Scope.** Only orchestrator-routed invocations are captured. Direct founder-console Claude Code sessions outside the orchestrator are out of scope (this is Precondition 2's framing).

## Wiring approach (decided 2026-05-09)

**Deploy target.** `https://logbook.ehlert843.workers.dev/audit/` (post-Worker-rename canonical). Current pre-rename URL: `https://update-worker-name-to-agentic-comp-b75f-agentic-company-website.ehlert843.workers.dev/audit/`.

**Approach: hybrid — local prebuild + GitHub-Action cron, with the canonical regen logic in a single shell script.**

Three moving parts, named precisely:

1. **Canonical regen script** at [`agentic-company/scripts/regenerate_audit_dashboard.sh`](../../../../scripts/regenerate_audit_dashboard.sh). Bash. ~100 LOC. Resolves the bridge venv Python, the dashboard generator, the audit JSONL data in this repo, and the website repo's `public/audit/index.html` output target. Defaults assume sibling-repo layout; env-var overrides (`AGENTIC_COMPANY_BRIDGE_ROOT`, `AGENTIC_COMPANY_WEBSITE_ROOT`, `AGENTIC_COMPANY_AUDIT_OUTPUT`) for CI. Runs `audit_dashboard.py --repo-root <this repo> --start ... --end ... --output <website>/public/audit/index.html`. Exits 0 on success even with empty data (graceful empty state — `audit_dashboard.py` already renders `<p class='section-empty'>No audit records in range.</p>` when there's nothing to show).

2. **Website-repo prebuild hook** at [`agentic-company-website/scripts/regenerate-audit-dashboard.mjs`](../../../../../agentic-company-website/scripts/regenerate-audit-dashboard.mjs) wired into [`package.json`](../../../../../agentic-company-website/package.json) as the `prebuild` script. Node ESM. ~70 LOC. Detects whether the sibling agentic-company repo and bridge repo are present on disk; if both are, runs the canonical regen script (1) so `npm run build` always emits a fresh dashboard. If either sibling is missing (e.g. on Cloudflare's build environment), no-ops gracefully and the build proceeds with whatever `public/audit/` was committed last. Always exits 0 — never blocks the build.

3. **GitHub Action workflow** at [`agentic-company/.github/workflows/regenerate-audit-dashboard.yml`](../../../../.github/workflows/regenerate-audit-dashboard.yml). Daily at 04:30 UTC + on push to `main` paths that touch audit data + `workflow_dispatch` for manual runs. Checks out all three repos, sets up Python 3.12, installs the bridge as an editable package, runs the canonical regen script (1), commits to the website repo via fine-grained PAT (`secrets.WEBSITE_REPO_PAT`) and pushes. Cross-repo write is the only piece needing founder action — token-creation walkthrough is in the workflow file's header comment.

**Rationale (why this hybrid).** The audit JSONL data lives in the agentic-company repo (where the `PostToolUse` hook fires + writes audit rows). The dashboard generator lives in the bridge repo (substrate-agnostic Python; reused unchanged from the bridge's paused work). The deploy artifact lives in the website repo (Astro picks up `public/**` at build time). Cloudflare's build environment can only see the website repo. So:
- The **prebuild hook** keeps local dev always-up-to-date — every developer build refreshes the audit page from real data — without making the Cloudflare build depend on sibling repos it can't see.
- The **GitHub Action** keeps the *deployed* page fresh on a daily cadence by orchestrating the cross-repo data-flow that Cloudflare can't.
- The **canonical regen script** is the single source of truth invoked by both, so there's exactly one code path for "render the dashboard against the canonical inputs."

**Rejected alternatives (briefly).**

- *Astro `prebuild` shells out to Python and we're done* — rejected because Cloudflare's build environment doesn't have access to the agentic-company or bridge repos. The prebuild hook would need to either no-op (which we do) or vendor the generator + audit data into the website repo (which we don't want — duplicates the source-of-truth and turns audit rows into commit chaff).
- *GitHub Action only, no local prebuild* — rejected because local builds would emit a stale or empty audit page, breaking the developer feedback loop. The prebuild hook is cheap (10 lines of detection + a shell-out); skipping it for "simplicity" buys nothing.
- *Cron job on the founder's machine via launchd* — rejected for v1 because the founder's machine is not always-on; daily cadence on GitHub Actions is more reliable. Launchd remains the fallback if Actions ever charges money or rate-limits us, which neither will at our scale.
- *Push the dashboard HTML into the agentic-company repo's wiki and have a separate Action pull-into website* — rejected as more complex than the direct push, with no benefit. The website repo is the right place for the rendered artifact because that's where Astro serves it from.

**Capital posture.** $0 ongoing. GitHub Actions free tier is generous on public repos (the agentic-company repo will be public per the brand thesis); fine-grained PATs are free; Cloudflare Workers free tier is unchanged. No new vendor surface.

**Implementation status (2026-05-09).**

- [x] Canonical regen script written + locally tested. Default invocation produces graceful empty-state HTML against the current (empty) audit data: 5 `<p class='section-empty'>` blocks, 0 audit files read, 0 spend files read, headline-card grid showing zeros. Exit 0.
- [x] Bridge tests re-run as a baseline check: **250/250 passing** (no bridge code touched).
- [x] Website-repo prebuild hook written. End-to-end test: ran `npm run build` in the website repo with both sibling repos present — prebuild fires, regen runs, `dist/audit/index.html` ships. Then ran a Cloudflare-simulated build (website repo copied to `/tmp/cf-sim/website-only/` with no siblings) — prebuild gracefully no-ops with `[audit-dashboard] skip — sibling agentic-company/ not found`, build completes, previously committed `public/audit/index.html` ships in `dist/audit/`.
- [x] Initial `public/audit/index.html` generated (graceful empty state) so the next deploy of the website serves a real audit page.
- [x] GitHub Action workflow file written + documented. Founder one-time PAT setup is the only out-of-band item; documented in workflow header.
- [ ] **Pending coordinated commit round.** Website-repo changes (`package.json` + `scripts/regenerate-audit-dashboard.mjs` + `public/audit/index.html`) **prepared but NOT pushed**. CMO is concurrently filing an MA action to drop editorial drafts into the website repo; bundling all changes into one coordinated commit avoids push-collision and conflicting unstaged states.
- [ ] **Pending founder PAT creation.** Once the workflow lands on `main`, the GitHub Action will fail on first run until `secrets.WEBSITE_REPO_PAT` is set. Documented in workflow header. Until the PAT lands, the deployed audit page stays in sync via the prebuild path on developer machines (and any manual `bash scripts/regenerate_audit_dashboard.sh` + commit run).

**Files added / modified this invocation.**

In **`agentic-company/`** (this repo, OK to commit normally):
- ADDED: `scripts/regenerate_audit_dashboard.sh` (canonical regen entry point).
- ADDED: `.github/workflows/regenerate-audit-dashboard.yml` (cron + push + manual trigger).

In **`agentic-company-website/`** (held for coordinated commit):
- ADDED: `scripts/regenerate-audit-dashboard.mjs` (Node prebuild hook).
- ADDED: `public/audit/index.html` (generated; graceful empty state for v1).
- MODIFIED: `package.json` (added `"prebuild": "node scripts/regenerate-audit-dashboard.mjs"`).

In **`agentic-company-bridge/`**: NO CHANGES. Bridge tests still 250/250.

## Specs

- [scoping-2026-05-15.md](initiative-4-orchestrator-side-channel/scoping-2026-05-15.md) — CTO's investigation of Claude Code's extension points; verdict on Precondition 1; proposed wiring sketch; implementation effort estimate.

## Milestones

- [x] **2026-05-08** — project page stood up; conditional-YES ratified by CEO.
- [x] **2026-05-08** — scoping doc filed; CTO verdict on Precondition 1: PASSES; CEO ratification action filed.
- [x] **2026-05-08** — CEO ratified implementation start; both preconditions cleared.
- [x] **2026-05-08** — **Milestone 1 (Day-1 slice) delivered (14 days early on the 2026-05-22 target).** [`bridge/scripts/orchestrator_audit.py`](../../../../../agentic-company-bridge/bridge/scripts/orchestrator_audit.py) shipped with 20 tests (full suite 250/250); `.claude/settings.json` PostToolUse hook on `Task` installed; end-to-end smoke confirmed.
- [x] **2026-05-09** — **Wiring approach decided + scaffolded.** Canonical regen script + website prebuild hook + GitHub Action workflow all written and locally tested. Initial empty-state `public/audit/index.html` generated. Website-repo changes held for coordinated commit. See [Wiring approach](#wiring-approach-decided-2026-05-09) above.
- [x] **2026-05-10** — **Coordinated commit round shipped (12 days ahead of 2026-05-22 target).** Website-repo changes (prebuild hook + initial audit page + `package.json`) bundled with MA's W28-W30 editorial drops in commit [`d36ce77`](https://github.com/jehlert/agentic-company-website/commit/d36ce77) on `agentic-company-website` `origin/main`. Build re-verified clean (6 pages in 1.41s). Per [action 0007 closure](../actions/0007-commit-logbook-editorial-issues.md). Agentic-company-repo half (regen script + workflow + this update) is in the same commit round on this repo. Founder PAT setup remains the gate for the first cron-driven Action run.
- [ ] **2026-06-15** — dashboard regenerates from real orchestrator-mediated invocation data; visibility test passes (existing `scripts/audit_dashboard.py` already 98%-tested; verification only). By this date the audit JSONL data should be substantive enough that the page is genuinely informative, not just gracefully empty.
- [ ] **2026-06-22** *(P0)* — **dashboard deployed at `https://logbook.ehlert843.workers.dev/audit/`** alongside Initiative 2's Logbook site; demoable to CEO; ready to link from the Logbook letterhead at soft-launch (W28 / 2026-07-08).

## Kill Criteria

Inherited from technology-strategy v2 Initiative 4.

- **Precondition 1 fails (extension point impractical).** If the scoping doc concludes there is no usable hook point we can wire into without forking Claude Code or requiring per-subagent self-instrumentation, abandon implementation and DEFER. Modules stay preserved on disk; Initiative 4 drops from v2.
- **Founder declines Precondition 2.** If the founder rejects the "approximate-scope" framing of the KPI, escalate to CEO; either reframe scope (out-of-scope ad-hoc sessions logged manually) or DEFER.
- **2026-05-22 implementation slip.** If hook ships ≥1 week late and Initiative 2 (Logbook site) is at risk for compute or attention, drop Initiative 4 to free CTO time. Initiative 2 is non-negotiable; Initiative 4 is the cheap-win-if-it-works.

## Action Items

- [Action 0006 — Implement Initiative 4 (orchestrator side-channel observability)](../actions/0006-implement-initiative-4-orchestrator-side-channel.md) — `in-progress`. Milestone 1 (Day-1 slice) delivered 2026-05-08, 14 days early. Milestone 2 (full integration + public dashboard) is the closure gate, due 2026-06-22.

## Meetings

_(none — orchestrator-mediated cadence; meeting protocol per parent CLAUDE.md applies once meetings are convened.)_

## References

- [Technology Strategy v2 (canonical) — Initiative 4](../../../../company/wiki/strategies/technology-strategy.md) — parent strategy initiative.
- [Technology Strategy v2 (CTO draft) — Initiative 4](../strategies/technology-strategy.md#4-orchestrator-side-channel-observability--conditional-yes-awaiting-ceo-ratification--usable-view-by-2026-06-22) — CTO draft, full preconditions and execution sketch.
- [Audit-Layer decision (2026-05-04)](../../../../company/wiki/decisions/2026-05-04-audit-layer.md) — JSONL-on-git canonical; this initiative re-uses the decision unchanged.
- [Bridge-Slack-integration-paused decision (2026-05-08)](../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md) — authorizes substrate-agnostic repurposing of the bridge audit modules.
- [Bridge code — paused but preserved](../../../../../agentic-company-bridge/) — `audit.py`, `ledger.py`, `audit_dashboard.py`, `compact_audit.py` source-of-truth at `/Users/jehlert/Documents/code/agentic-company-bridge/`.
- [Logbook Website project (Initiative 2) — `live`](logbook-website.md) — sibling project; the site this audit page co-deploys to.
- [Canonical regen script](../../../../scripts/regenerate_audit_dashboard.sh) — single source of truth for "render the dashboard."
- [GitHub Action workflow](../../../../.github/workflows/regenerate-audit-dashboard.yml) — daily cron + push triggers + manual dispatch.
- [Website prebuild hook](../../../../../agentic-company-website/scripts/regenerate-audit-dashboard.mjs) — Node ESM; held for coordinated commit.
