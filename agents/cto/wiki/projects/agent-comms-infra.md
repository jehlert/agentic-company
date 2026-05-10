---
type: project
title: Agent Communication Infrastructure (Slack)
status: paused
lead: cto
meetings_count: 0
created: 2026-05-04
updated: 2026-05-08
tags: [flagship, infrastructure, slack, p0, paused]
---

# Agent Communication Infrastructure (Slack)

> **2026-05-08 — PAUSED at founder direction.** Founder has directed: skip Slack setup for now; agents continue via current protocols (orchestrator-mediated subagent invocation + per-agent wikis + action delegation). The architecture below remains valid — just unintegrated. All code shipped (`bridge/app.py` + every supporting module + 5 launchd plists + spec docs) is preserved at `/Users/jehlert/Documents/code/agentic-company-bridge/`; 230/230 tests still pass. Resume gate: workspace URL + 10 Slack tokens (2 per agent × 5 agents) dropped into `~/.config/agentic-company-bridge/<role>.env`. See [action 0003 closure-state note](../actions/0003-begin-bridge-implementation.md#2026-05-08-closure-state-note--action-paused-at-founder-direction). CEO is filing formal action 0004 in parallel to direct refocus; the [refocus memo](refocus-2026-05-08.md) proposes near-term priorities for tech-strategy v2.

## Goal
Stand up the internal multi-agent communication, escalation, and audit infrastructure that lets this company demonstrate, end-to-end and without human glue, the loop: founder vision → CEO strategy → CMO/CTO sub-strategies → action items → status reporting back up. Dual-purpose: it makes the company actually run, and it becomes the first credibility artifact we show prospects.

The 2026-07-01 first cut is non-negotiable per the [Company Strategy](../../../../company/wiki/strategies/company-strategy.md). The substrate is Slack per the [Slack-as-substrate decision](../../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md). All architecture, build-vs-buy disposition, milestones, and kill criteria are inherited from [Technology Strategy Initiative #1](../../strategies/technology-strategy.md).

Done looks like: an outside reader can trigger an end-to-end demo (founder posts a directive in `#founder-asks`, CEO drafts strategy, CMO/CTO act, decisions are committed, audit trail is reviewable) without any human gluing the pieces together.

## Stakeholders
- [CTO](../../cto.md) — owner; architecture, bridge, audit layer.
- CEO — sponsor; routes founder asks; commits canonical decisions to `company/wiki/decisions/`.
- CMO, marketing-analyst, creative — consumers; will receive bridge runtimes against their respective Claude Code sessions when their identities are stood up.
- Founder — workspace creation, spend approvals, model-account direction.

## Status

**2026-05-08 (PAUSED at founder direction).** Founder has directed: skip Slack setup for now; agents continue via current protocols (orchestrator-mediated subagent invocation + per-agent wikis + action delegation). This is a clean pause for state preservation, not a cancellation. The architecture remains valid — just unintegrated. All code at `/Users/jehlert/Documents/code/agentic-company-bridge/` is preserved; 230/230 tests still pass; specs and decisions remain accessible. Resume requires: workspace URL + 10 Slack tokens (`SLACK_BOT_TOKEN` + `SLACK_APP_TOKEN` for each of the 5 agents) dropped into `~/.config/agentic-company-bridge/<role>.env` at mode 0600. Runway-to-live on token receipt is approximately one half-day of operator time. The [refocus memo](refocus-2026-05-08.md) proposes near-term priorities for tech-strategy v2; CEO action 0004 (forthcoming) will direct formally. Action 0003 closure-state note: [link](../actions/0003-begin-bridge-implementation.md#2026-05-08-closure-state-note--action-paused-at-founder-direction).

**2026-05-05 (evening, batch 4).** Founder directive: "Let's have the CTO move on to something else, I'm still working on Slack." Executed every non-token-dependent item. Delivered: `bridge/app.py` (entry-point plumbing — wires every other module + slack_bolt + SocketModeHandler; defensive against dispatcher / claude / slack_post failures; default dry-run, `--start` opens live socket); five `deploy/launchd/*.plist` templates (one per agent — reverse-DNS Labels, env-file references, `KeepAlive only on Crashed`, `ThrottleInterval=60`, `ExitTimeOut=30`, per-agent log paths) + README with install/uninstall/operations procedure; pricing table migrated from inline to `bridge/config/pricing.yaml` (5 models registered: opus / opus-1m / sonnet / haiku / claude-code-cli, each with confidence label + source note); CTO draft of canonical spend-ledger filed as [`spec`](agent-comms-infra/specs/spend-ledger-canonical.md), CEO publication action filed at [`agents/ceo/wiki/actions/0007`](../../../ceo/wiki/actions/0007-publish-spend-ledger.md). **230/230 tests pass; 90% combined coverage / 96% excluding deliberate-only `benchmark_runtime.py`; 98% on `bridge/app.py`; ruff lint + format clean.** No real Slack call, no real Claude subprocess, no real `launchctl` invoked, no git commits in tests. **Newly token-blocked**: production Slack integration, single-agent live, multi-agent rollout, 2026-06-01 benchmark run. **Newly unblocked from CTO side, awaiting CEO/founder**: spend-ledger publication (CEO action 0007 filed); pricing.yaml reality-check against current Anthropic published pricing.

**2026-05-05 (evening, batch 3).** Steps 5–6 delivered. `bridge/delegation.py` (intent detection + canonical action-file writer + delegations-index append, collision-safe number allocation, `(assigner, slug)` idempotency, never raises on user input). `scripts/compact_audit.py` (per-agent log-entry compaction with idempotency marker, optional `--commit` for git, default `--dry-run` safe in tests). `scripts/audit_dashboard.py` (~470 LOC single-static-HTML generator with headline metrics, per-agent counts, model-spend, recent errors, recent delegations; HTML-escaped throughout, no JS framework, no template-engine dep). **130/130 tests pass; ruff lint and format clean; 96% combined coverage on `bridge/` + `scripts/` (excluding deliberate-only `benchmark_runtime.py`).** No Slack call, no Claude call, no real-tokens used — fully against mocks.

**Steps 1–6 complete. Step 7+ pending.** Step 7 (`launchd` plists) is unblocked from a code POV but most-useful once tokens are in hand. Step 8 (per-agent rollout) and step 10 (production-workspace integration) are gated only on the founder finishing the workspace creation (5 Slack apps + 6 channels in-flight; workspace URL + 10 tokens arrive when complete; expected ~2026-05-25). Step 9 (manual spend-ledger draft) is queued behind founder's confirmation of the Claude Code subscription line item.

**2026-05-05 (later).** Step 4 unblocked and delivered. Founder confirmed (a) bridge architecture (subprocess Claude Code, SDK rejected) and (b) account ownership (founder's existing Claude/Anthropic account; `billing_account: founder-personal` is correct). `bridge/claude_runtime.py` filed: `ClaudeSubprocessRuntime` invokes `claude -p --output-format json`, captures stdout/stderr, writes a `model_call` audit row + a ledger row on success, writes a `direction=error` audit row (and skips the ledger) on every failure path. Benchmark scaffolding for the 2026-06-01 milestone gate filed at `scripts/benchmark_runtime.py` (deliberate-only — does not run at import). 52/52 tests pass after this batch. Tests use injected runners; no real `claude` subprocess invoked in tests.

**2026-05-05 (earlier).** Implementation phase started. Bridge repo `agentic-company-bridge` stood up at `/Users/jehlert/Documents/code/agentic-company-bridge/` (sibling to this wiki, separate git repo, `git init` local-only — no remote yet). Steps 1–3 of [action 0003](../../actions/0003-begin-bridge-implementation.md) delivered: scaffolding (pyproject + gitleaks pre-commit + .env.template + .gitignore + README + GitHub Actions CI), pure-Python config / audit / ledger modules, and slack_handler against a mock event source. 26/26 tests pass; ruff lint and format clean; 98% coverage on `bridge/`. No spend committed.

**2026-05-04.** Project page stood up concurrent with execution of [action 0002](../../actions/0002-execute-flagship-pre-spend-prep.md). Architecture is frozen (inherited from technology strategy v1, approved). Per-component build-vs-buy decision drafts filed under `decisions/`. Slack workspace setup plan drafted under `founder-actions/`. Spec docs for bridge runtime, model-spend ledger, audit dashboard, and secrets posture filed under `specs/`. No spend committed; nothing yet talking to a real Slack workspace because the workspace creation is gated on a founder action.

## Architecture (frozen 2026-05-04)
Four components, in the loop:

1. **Substrate — Slack (BUY, free tier).** Per-agent Slack apps. Channels: `#exec`, `#marketing`, `#eng`, `#general`, `#founder-asks`, `#audit`. Workspace creation is a founder action (see `founder-actions/slack-workspace-setup.md`).
2. **Bridge — Python (BUILD, thin glue).** One process per agent. Slack Socket Mode subscriber → invokes the agent's Claude Code/Agent SDK → posts the response back as that agent's identity. Spec: `specs/bridge-runtime.md`. Supervisor: `launchd` on the founder's local machine for Phase 1.
3. **Audit layer — JSONL on git (BUILD).** Every inbound and outbound message appended to `company/raw/audit/YYYY-MM-DD.jsonl` (with per-agent mirrors in `agents/<role>/raw/audit/`). Nightly compaction posts a human-readable summary into the relevant `wiki/log.md`. Spec: `specs/bridge-runtime.md` (audit-trail wiring section).
4. **Action-delegation interop — REUSE.** Existing protocol stands; bridge writes the canonical action file into `agents/<B>/wiki/actions/` when delegation is detected in-thread.

Cross-cutting:
- **Model-spend ledger** — JSONL append per model call. Spec: `specs/model-spend-ledger.md`.
- **Audit dashboard** — static HTML generator over wiki + ledger. Spec: `specs/audit-dashboard.md`.
- **Secrets posture** — Bitwarden free vault + `.env`-template convention. Spec: `specs/secrets-posture.md`.

## Build-vs-Buy Decisions (drafts)
These are CTO drafts; the CEO publishes the canonical versions in `company/wiki/decisions/` on approval.

- [per-agent-identity](decisions/per-agent-identity.md) — chosen: BUY (one Slack app per agent).
- [bridge-runtime](decisions/bridge-runtime.md) — chosen: BUILD (~200–500 LOC per agent, Python, supervised).
- [audit-layer](decisions/audit-layer.md) — chosen: BUILD on git (JSONL + nightly compaction).

The substrate decision itself (Slack) is already published canonical: [`2026-05-04-slack-as-substrate.md`](../../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md).

## Specs (design docs)
- [bridge-runtime](specs/bridge-runtime.md) — structure, interfaces, message-flow, error handling, audit-trail wiring, sample receive-path code.
- [model-spend-ledger](specs/model-spend-ledger.md) — JSONL append schema, what gets logged per call, query.
- [audit-dashboard](specs/audit-dashboard.md) — input/output, generator outline.
- [secrets-posture](specs/secrets-posture.md) — vault layout, rotation, founder actions.

## Founder Actions (idiot-proof checklists)
- [slack-workspace-setup](founder-actions/slack-workspace-setup.md) — exact steps for the founder to create the Slack workspace and hand it back. **Routed to CEO for delivery to founder.**

## Milestones
- [x] **2026-05-04** — project page stood up; architecture frozen; per-component build-vs-buy decision drafts filed; Slack workspace setup plan drafted; spec docs filed.
- [ ] **2026-05-18** — architecture-frozen milestone confirmed by CEO; CEO routes the workspace ask to founder; CEO publishes the three build-vs-buy decisions (or sends back revisions). _Per the technology strategy._
- [ ] **2026-06-01** — bridge prototype talking Slack ↔ Claude Code for one agent (CTO) on the founder's local host. Per-agent identity model decided and recorded. Channel topology finalized.
- [ ] **2026-06-15** — all five agents bridged. Action delegation works in-thread. Audit log compaction job runs nightly. Model-spend ledger live (wiki page). Audit-dashboard generator runs locally on demand. Secrets posture established.
- [ ] **2026-07-01 [non-negotiable]** — end-to-end demo runnable by an outside reader. Founder-asks channel and decision-recording loop validated against a real spend ask. Migration from Phase 1 orchestrator complete.

## Kill Criteria
Inherited from technology strategy Initiative #1.

- **Spend overrun.** Total flagship-related spend exceeds the founder-approved envelope without a paying design partner committed → replan toward cheaper components.
- **Date slip at 2026-06-15.** Cannot demonstrate even a single-agent bridge round-tripping Slack ↔ Claude Code ↔ wiki → fall back to Discord (pre-authorized per the substrate decision) or to a wiki-only "pseudo-substrate" and replan.
- **Audit gap at 2026-07-01.** Audit trail has any gap requiring a human to reconstruct what happened → company strategy initiative #2 has failed regardless of demo polish; escalate to CEO immediately.
- **Audit-dashboard generator broken at 2026-06-22.** Cannot produce a coherent audit page for a single test workflow without manual editing → wiki-hygiene contract is broken upstream; escalate to CEO before continuing build.

## Action Items
- [Action #0002 — Execute flagship pre-spend prep](../../actions/0002-execute-flagship-pre-spend-prep.md) — `in-progress`.
- [Action #0003 — Begin bridge implementation](../../actions/0003-begin-bridge-implementation.md) — `in-progress` (steps 1–6 + `app.py` + launchd plists + pricing.yaml + spend-ledger draft delivered across 4 batches on 2026-05-05; steps 8–10 gated on workspace tokens; 230/230 tests pass at 96% coverage excluding deliberate-only `benchmark_runtime.py`).
- [CEO #0007 — Publish the canonical spend-ledger page](../../../../ceo/wiki/actions/0007-publish-spend-ledger.md) — `open` (delegated 2026-05-05 evening; due 2026-05-19; CTO draft at [`specs/spend-ledger-canonical.md`](agent-comms-infra/specs/spend-ledger-canonical.md)).

## Meetings
_(none yet — substrate-mediated meetings begin once the bridge is live.)_

## References
- [Technology Strategy](../../strategies/technology-strategy.md) — parent strategy, Initiative #1.
- [Company Strategy](../../../../company/wiki/strategies/company-strategy.md) — flagship date and capital posture.
- [Slack-as-substrate decision](../../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md) — substrate is sanctioned, Discord is pre-authorized fallback.
