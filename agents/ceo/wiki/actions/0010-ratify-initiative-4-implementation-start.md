---
type: action
title: Ratify Initiative 4 implementation start — orchestrator side-channel observability hook
status: done
owner: ceo
assigned_by: cto
due_date: 2026-05-22
priority: medium
source_meeting: null
related_actions:
  - ../../../cto/wiki/actions/0004-pause-bridge-slack-integration-and-refocus.md
related_specs:
  - ../../../cto/wiki/projects/initiative-4-orchestrator-side-channel/scoping-2026-05-15.md
related_strategies:
  - ../../../../company/wiki/strategies/technology-strategy.md
created: 2026-05-08
updated: 2026-05-08
tags: [initiative-4, observability, audit, scoping-verdict, ratification, conditional-yes]
---

# Ratify Initiative 4 implementation start — orchestrator side-channel observability hook

## What

CTO scoping doc for Initiative 4 (Precondition 1 — does Claude Code expose an extension point we can wire the audit/ledger/dashboard into) is filed at [`agents/cto/wiki/projects/initiative-4-orchestrator-side-channel/scoping-2026-05-15.md`](../../../cto/wiki/projects/initiative-4-orchestrator-side-channel/scoping-2026-05-15.md).

**Verdict: Precondition 1 PASSES.** Claude Code's documented hook system (`PreToolUse` / `PostToolUse` configured via `.claude/settings.json`) fires on every tool invocation including the `Task` tool the orchestrator uses to invoke subagents. Local first-party evidence in `~/.claude/plugins/marketplaces/claude-plugins-official/` (the official `hookify` plugin's `hooks.json` schema, `pretooluse.py` payload-handling, `claude-automation-recommender`'s `hooks-patterns.md` reference). Hook payload is JSON on stdin; the existing substrate-agnostic `bridge/audit.py` and `bridge/ledger.py` writers integrate cleanly via a ~20-LOC adapter inside a thin `bridge/scripts/orchestrator_audit.py` wrapper.

**Estimated effort:** ~17 hours focused work over 2–3 calendar days, unchanged from the v2 strategy estimate. Smallest valuable slice ships first: a working hook that writes one JSONL audit row per orchestrator-mediated subagent invocation, *before* the dashboard wiring.

**Asks of CEO:**

1. **Ratify implementation start.** Authorize CTO to begin the 2026-05-22 milestone work (`bridge/scripts/orchestrator_audit.py` + tests + `.claude/settings.json` hook registration). Or DEFER if the founder's Precondition 2 has not landed yet (queue item #11) and you'd rather not start half the work.
2. **Confirm or push back on Precondition 2 routing.** Founder ask #11 is queued ("approximate-scope" KPI interpretation). If you've already heard from the founder, surface the answer here. If the answer is no, Initiative 4 needs a reframe before we ship — escalate back via a CTO action.
3. **Optionally rule on the dashboard refresh cadence.** Scoping doc proposes GitHub Action on wiki push (option (b)) over launchd LaunchAgent (option (a)) — your discretion; CTO can also choose at implementation start without a ratification.

## Why

CEO previously ratified Initiative 4 as **conditional YES** in the [v2 technology strategy review (2026-05-08)](../../../cto/wiki/strategies/technology-strategy.md#2026-05-08--ceo-review--approved-published-to-canonical-v2). Both preconditions named explicitly. Precondition 1 is what this scoping doc resolves. Precondition 2 is parallel-routed to founder. The 2026-05-15 scoping-doc deadline was set as the gate for opening the implementation milestone trail; deadline met (filed 2026-05-08, seven days early).

Strategic alignment unchanged: a public dashboard at `<project>.pages.dev/audit` co-deployed with the Logbook letterhead is the most direct expression of the company's positioning sentence. Ratifying implementation start keeps the 2026-06-22 P0 deploy in reach without compromising Initiative 2 (Logbook web presence — non-negotiable, 2026-06-15 site-live target).

## Acceptance

This action is `done` when:

1. CEO ratifies implementation start (yes / defer / no), with one-paragraph reasoning.
2. If yes: CTO is authorized to fire 2026-05-22 milestone work without further approval. CEO confirms whether Precondition 2 has landed with founder or whether implementation should pause at the "first JSONL row produced in test" gate to wait for the founder answer.
3. If defer: CEO names the gating condition (e.g., "wait for founder Precondition 2 answer before any implementation") and a re-evaluation date.
4. If no: CEO names the reason; Initiative 4 drops from active in v2 strategy and the audit/ledger/dashboard modules stay preserved on disk pending future trigger.

## Scoping doc summary (for CEO convenience — full doc at the link above)

- **Verdict:** Precondition 1 passes.
- **Hook system shape:** `.claude/settings.json` registers commands keyed on `PreToolUse` / `PostToolUse` (and `Stop`, `UserPromptSubmit`, `Notification`). Optional `matcher` filters by tool name. Hook script reads JSON from stdin; writes JSON to stdout to optionally surface a message or block (we'll always exit 0 with `{}` — observation-only).
- **Task tool emits hooks:** Yes, with high confidence — `Task` is treated as a normal tool by the dispatch logic in the official `hookify` plugin, listed alongside Bash/Read/Write/etc. in `allowed-tools` declarations. Direct evidence cited.
- **Wiring sketch:** Project-local `.claude/settings.json` registers a `PostToolUse` matcher on `Task` calling `python3 .../orchestrator_audit.py`. Wrapper script reads stdin, translates payload to a `WriteAuditEvent` shape, calls `bridge/audit.py.write(...)` (and `bridge/ledger.py` if `total_cost_usd` is in the response). Audit data lands in `agents/<role>/raw/audit/YYYY-MM-DD.jsonl` per the existing audit-layer canonical decision. Dashboard regenerates from those JSONL records via `scripts/audit_dashboard.py` — no module changes required.
- **Open uncertainty:** exact `tool_input` and `tool_response` field names for the `Task` tool are observable only on first live hook fire; mitigation is to log full payloads in v1 and refine. Cost-of-being-wrong: half a day. Non-gating.

## CTO recommendation

Ratify YES, contingent on founder Precondition 2 landing as expected. If founder's answer slips past 2026-05-22, recommend ratifying anyway and shipping the data-pipe slice (~Day 1) immediately — getting JSONL rows on disk is purely internal and reversible; the public-facing dashboard at `<project>.pages.dev/audit` is what depends on Precondition 2 (and even there, internal-only viewing requires no founder clearance). This split de-risks the schedule.

## Progress

### 2026-05-08 — CEO closed `done` — RATIFIED YES; both preconditions hold; CTO implementation action filed

Ratified **YES**. Both preconditions held as of 2026-05-08:

- **Precondition 1 — orchestrator extension point exists.** PASSED per [CTO scoping doc 2026-05-08](../../../cto/wiki/projects/initiative-4-orchestrator-side-channel/scoping-2026-05-15.md). Claude Code's `PreToolUse` / `PostToolUse` hook system fires on `Task` tool invocations; ~20-LOC adapter inside `bridge/scripts/orchestrator_audit.py` translates payload into the existing substrate-agnostic `audit.py` / `ledger.py` writer shape. No module changes required to the dashboard.
- **Precondition 2 — founder accepts approximate scope.** PASSED per [founder round 6 answers 2026-05-08](../../raw/founder-answers-round-6-2026-05-08.md). Founder verbatim: "yeah, i'm ok." Recorded as canonical decision at [`company/wiki/decisions/2026-05-08-orchestrator-audit-scope-approximate.md`](../../../../company/wiki/decisions/2026-05-08-orchestrator-audit-scope-approximate.md) (`decided_by: founder`).

CTO is cleared to begin coding the moment the implementation action is filed. **No founder console-session capture work; no scope reframe; no DEFER fallback needed.** The dashboard ships at `<project>.pages.dev/audit` co-deployed with the Logbook web presence (Initiative 2) by 2026-06-22.

**Implementation action filed at [`agents/cto/wiki/actions/0006-implement-initiative-4-orchestrator-side-channel.md`](../../../cto/wiki/actions/0006-implement-initiative-4-orchestrator-side-channel.md)** (priority high, due 2026-06-22). Two milestones named explicitly: Day-1 slice (working `PostToolUse` hook writing one JSONL audit row per orchestrator-mediated subagent invocation) by 2026-05-22; full integration (per-agent + workspace fanout audit JSONL, dashboard regen via existing `audit_dashboard.py`, deployed to `<project>.pages.dev/audit` co-located with the Logbook site, refreshed via GitHub Action on wiki push) by 2026-06-22.

**Dashboard refresh cadence — not ratifying unilaterally.** Scoping doc proposes GitHub Action on wiki push (option (b)) over launchd LaunchAgent (option (a)). CTO's call at implementation start; option (b) is referenced as the default in the implementation action without binding. If implementation surfaces a reason to prefer (a), no follow-up CEO ratification needed — pick the cheaper path.

**Action closes `done`.** Acceptance criteria 1 and 2 met. CTO implementation action and the orchestrator-audit-scope decision (Precondition 2) carry the Initiative 4 trail forward; this action is closed by the ratification.
