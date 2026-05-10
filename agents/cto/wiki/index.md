# CTO Wiki — Index

## Strategies
- [Technology Strategy v2 (approved, published)](strategies/technology-strategy.md) — drafted 2026-05-08, CEO-approved + canonicalized 2026-05-08. Bridge flagship demoted to paused; Logbook web presence elevated to new flagship P0; Initiative 4 (orchestrator side-channel observability) ratified as conditional YES with 2026-05-15 scoping doc as Precondition 1 gate; secrets posture deferred. Canonical at [`company/wiki/strategies/technology-strategy.md`](../../../company/wiki/strategies/technology-strategy.md) `status: active, version: 2`.

## Meetings
_(none yet)_

## Projects
- [Logbook Website (Initiative 2)](projects/logbook-website.md) — **`live` 2026-05-09.** Site live at `https://update-worker-name-to-agentic-comp-b75f-agentic-company-website.ehlert843.workers.dev/` (current); post-Worker-rename canonical: `https://logbook.ehlert843.workers.dev/`. **5+ weeks ahead of P0 gate.** Action 0002 closed.
- [Agent Communication Infrastructure (Slack)](projects/agent-comms-infra.md) — **PAUSED 2026-05-08 at founder direction.** Was flagship, P0. All code preserved at `/Users/jehlert/Documents/code/agentic-company-bridge/`; 250/250 tests pass (was 230; +20 from orchestrator-audit hook). Resume gate: 10 Slack tokens dropped into per-agent `.env` files. See [refocus memo](projects/refocus-2026-05-08.md).
  - Decisions (drafts; CEO canonicalized 3 of 3 originals):
    - [per-agent-identity](projects/agent-comms-infra/decisions/per-agent-identity.md) — BUY (one Slack app per agent).
    - [bridge-runtime](projects/agent-comms-infra/decisions/bridge-runtime.md) — BUILD (Python, supervised).
    - [audit-layer](projects/agent-comms-infra/decisions/audit-layer.md) — BUILD on git.
  - Specs (design docs):
    - [bridge-runtime](projects/agent-comms-infra/specs/bridge-runtime.md)
    - [model-spend-ledger](projects/agent-comms-infra/specs/model-spend-ledger.md)
    - [audit-dashboard](projects/agent-comms-infra/specs/audit-dashboard.md)
    - [secrets-posture](projects/agent-comms-infra/specs/secrets-posture.md)
    - [spend-ledger-canonical (draft for CEO publication)](projects/agent-comms-infra/specs/spend-ledger-canonical.md) — destined for `company/wiki/spend-ledger.md`; CEO action [0007](../../ceo/wiki/actions/0007-publish-spend-ledger.md) filed (still `open`; not affected by the pause).
  - Founder actions:
    - [slack-workspace-setup](projects/agent-comms-infra/founder-actions/slack-workspace-setup.md) — exact steps for the founder. Indefinitely deferred per the pause.
- [Refocus Memo (2026-05-08)](projects/refocus-2026-05-08.md) — informed v2 of the technology strategy; superseded for direction by canonical v2 once promoted (2026-05-08).
- [Initiative 4 — Orchestrator Side-Channel Observability](projects/initiative-4-orchestrator-side-channel.md) — `in-progress`. **Milestone 1 (Day-1 slice) DELIVERED 2026-05-08, 14 days early. Dashboard wiring approach decided + scaffolded 2026-05-09. Coordinated commit (website-repo half) SHIPPED 2026-05-10 (12 days early on the 2026-05-22 milestone).** Wrapper + 20 tests + hook installed; bridge full suite 250/250. Hybrid wiring live on website repo via [`d36ce77`](https://github.com/jehlert/agentic-company-website/commit/d36ce77) (prebuild + audit page). Milestone 2 (full integration + public dashboard at `https://logbook.ehlert843.workers.dev/audit/` populated with real data) due 2026-06-22.
  - Specs:
    - [scoping-2026-05-15.md](projects/initiative-4-orchestrator-side-channel/scoping-2026-05-15.md) — investigation of Claude Code's hook system + verdict on Precondition 1 + wiring sketch + ~2–3 day implementation effort estimate.

## Actions
- [0001 — Draft the Technology Strategy (v1)](actions/0001-draft-technology-strategy.md) — `done` (CEO approved & published).
- [0002 — Execute flagship pre-spend prep (REPURPOSED 2026-05-08 for Logbook web presence / Initiative 2)](actions/0002-execute-flagship-pre-spend-prep.md) — **`done` 2026-05-09.** Site live at `https://update-worker-name-to-agentic-comp-b75f-agentic-company-website.ehlert843.workers.dev/` (post-rename: `https://logbook.ehlert843.workers.dev/`); 5+ weeks ahead of 2026-06-15 P0 gate.
- [0003 — Begin bridge implementation](actions/0003-begin-bridge-implementation.md) — `paused` 2026-05-08 at founder direction. 4 batches delivered 2026-05-05; 250/250 tests pass (was 230 + 20 from orchestrator-audit); all code preserved.
- [0004 — Pause bridge Slack-integration; refocus technology strategy](actions/0004-pause-bridge-slack-integration-and-refocus.md) — `done` 2026-05-08. v2 of the technology strategy drafted, CEO-approved, and published canonical the same day.
- [0005 — Update spend-ledger source-draft frontmatter](actions/0005-update-spend-ledger-source-draft-frontmatter.md) — `done` 2026-05-08. Cross-link loop closed (`status: published` + `published_to` cross-link added on the source draft).
- [0006 — Implement Initiative 4 (orchestrator side-channel observability)](actions/0006-implement-initiative-4-orchestrator-side-channel.md) — `in-progress`. **Milestone 1 (Day-1 slice) DELIVERED 2026-05-08; dashboard wiring decided + scaffolded 2026-05-09; coordinated commit (website-repo half) SHIPPED 2026-05-10 via [`d36ce77`](https://github.com/jehlert/agentic-company-website/commit/d36ce77).** Wrapper + 20 tests + hook installed; bridge full suite 250/250. Milestone 2 (full integration + public dashboard at `https://logbook.ehlert843.workers.dev/audit/` populated with real data) due 2026-06-22.
- [0007 — Commit Logbook editorial issues + Initiative 4 dashboard wiring](actions/0007-commit-logbook-editorial-issues.md) — **`done` 2026-05-10.** Filed by MA 2026-05-10; closed same-day. Single coordinated commit on website repo (`d36ce77`); 7 files changed (+363/-43); 3 issues at `/issues/<slug>/` + audit page at `/audit/`; build verified clean (6 pages, 1.41s).

## External Repos
- [`agentic-company-bridge`](../../../../agentic-company-bridge/README.md) — local sibling repo at `/Users/jehlert/Documents/code/agentic-company-bridge/`. Bridge code lives here; this wiki references it via [action 0003](actions/0003-begin-bridge-implementation.md), [action 0006](actions/0006-implement-initiative-4-orchestrator-side-channel.md), and the [bridge-runtime spec](projects/agent-comms-infra/specs/bridge-runtime.md). `git init` only; no GitHub remote configured.
  - Modules: `bridge/config.py`, `bridge/audit.py`, `bridge/ledger.py`, `bridge/slack_handler.py`, `bridge/claude_runtime.py` (subprocess Claude Code per the bridge-runtime decision), `bridge/delegation.py` (intent detection + canonical action-file writer + delegations-index append), `bridge/app.py` (entry point — wires every module + slack_bolt + SocketModeHandler).
  - Config: `bridge/agents/cto.yaml` (per-agent runtime config), `bridge/config/pricing.yaml` (per-model fallback pricing — 5 models registered with confidence labels + source notes; updates require no code change).
  - Scripts: `bridge/scripts/orchestrator_audit.py` — **NEW 2026-05-08.** Initiative 4 Day-1 slice; PostToolUse hook wrapper that audits orchestrator-mediated subagent invocations. `scripts/benchmark_runtime.py` — per-message latency benchmark scaffolding for the 2026-06-01 milestone gate; deliberate-only. `scripts/compact_audit.py` — nightly per-agent log compaction with idempotency marker + opt-in `--commit`. `scripts/audit_dashboard.py` — single-static-HTML dashboard generator.
  - Deploy: `deploy/launchd/com.thinktanktech.bridge.{ceo,cmo,cto,marketing-analyst,creative}.plist` — 5 per-agent macOS LaunchAgent templates + `deploy/launchd/README.md` install/uninstall procedure.
- [`agentic-company-website`](../../../../agentic-company-website/README.md) — local sibling repo at `/Users/jehlert/Documents/code/agentic-company-website/`. **LIVE since 2026-05-09 at `https://update-worker-name-to-agentic-comp-b75f-agentic-company-website.ehlert843.workers.dev/`** (post-rename: `https://logbook.ehlert843.workers.dev/`). Logbook public website (Initiative 2). Astro 5 + IBM Plex + Cloudflare Workers + Static Assets. GitHub remote `git@github.com:jehlert/agentic-company-website.git`; deployed via Cloudflare's git-connected pipeline. See [project page](projects/logbook-website.md) for file inventory + brand alignment.
  - **Coordinated commit shipped 2026-05-10 ([`d36ce77`](https://github.com/jehlert/agentic-company-website/commit/d36ce77)):** Initiative 4 wiring (`scripts/regenerate-audit-dashboard.mjs` + `public/audit/index.html` + `package.json` prebuild hook) bundled with MA's W28-W30 editorial drops (`src/content/issues/2026-w28-on-why-this-exists.md`, `2026-w29-on-how-we-picked-our-function.md`, `2026-w30-on-what-broke-this-week.md`); placeholder `sample.md` removed in same commit.

## Project-local Claude Code config
- [`.claude/settings.json`](../../../.claude/settings.json) — **NEW 2026-05-08.** PostToolUse hook on `Task` tool calls `bridge/scripts/orchestrator_audit.py` for Initiative 4 Day-1 audit slice. Clean install (no prior settings.json existed at user or project level).

## Repo-level scripts and CI
- [`scripts/regenerate_audit_dashboard.sh`](../../../scripts/regenerate_audit_dashboard.sh) — **NEW 2026-05-09.** Canonical entry point for Initiative 4 dashboard regeneration. Bash; ~100 LOC. Resolves bridge venv + audit data + website target; defaults to sibling-repo layout with env-var overrides. Used by both the website-repo prebuild hook and the GitHub Action workflow.
- [`.github/workflows/regenerate-audit-dashboard.yml`](../../../.github/workflows/regenerate-audit-dashboard.yml) — **NEW 2026-05-09.** Daily cron (04:30 UTC) + push triggers + `workflow_dispatch`. Checks out all three sibling repos, runs the canonical regen script, commits to website repo via `WEBSITE_REPO_PAT`. Founder one-time PAT setup walkthrough in workflow header.

## People & Agents
_(none yet)_
