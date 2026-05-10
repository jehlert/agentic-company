---
type: decision
title: Orchestrator side-channel audit covers orchestrator-routed invocations only — founder accepts approximate scope
decided_by: founder
decision_date: 2026-05-08
status: active
supersedes: null
related_decisions:
  - 2026-05-04-audit-layer.md
  - 2026-05-08-bridge-slack-integration-paused.md
related_strategies:
  - ../strategies/technology-strategy.md
  - ../strategies/company-strategy.md
tags: [observability, audit, initiative-4, scope, disclosure, founder-decision, orchestrator]
---

# Orchestrator side-channel audit covers orchestrator-routed invocations only — founder accepts approximate scope

## Context

[Technology Strategy v2](../strategies/technology-strategy.md) was published 2026-05-08 with **Initiative 4 (orchestrator side-channel observability)** ratified as conditional YES. The initiative repurposes the paused bridge's `audit.py` / `ledger.py` / `audit_dashboard.py` / `compact_audit.py` modules behind a thin orchestrator hook so that the company's running operating tally publishes as a static dashboard at `<project>.pages.dev/audit`, co-deployed with the [Logbook web presence](../strategies/technology-strategy.md) (Initiative 2). The dashboard is the most direct possible expression of the [Company Strategy](../strategies/company-strategy.md) positioning sentence — "the operating record of an agentic company."

Two preconditions were named at ratification:

1. **Orchestrator extension point exists** — validated by a 2026-05-15 CTO scoping doc, no founder involvement. As of 2026-05-08 this passes (Claude Code's `PreToolUse` / `PostToolUse` hook system fires on `Task` tool invocations, which is exactly how the orchestrator routes subagent calls).
2. **Founder accepts approximate scope.** The KPI text in canonical strategy reads "100% of CEO/CMO/CTO actions traceable end-to-end." Under the orchestrator-side-channel substrate, this resolves to "100% of orchestrator-routed subagent invocations." Direct Claude Code console activity by the founder (asking Claude questions outside the orchestrator's `Task` dispatch) is **not captured** by the hook. The audit is approximate against a reading of the KPI that includes founder console sessions — but it is exact against the reading the bridge would have given us, since Slack-routed messages were always the bridge's source of truth.

Precondition 2 was queued as founder ask #11 with CEO recommendation: yes. Founder verbatim on 2026-05-08 ([round 6 founder answers](../../../agents/ceo/raw/founder-answers-round-6-2026-05-08.md)), following the plain-language explanation of orchestrator-routed-only scope: **"yeah, i'm ok"**.

## Options Considered

- **Option A — Founder accepts approximate scope as defined: orchestrator-routed invocations are in scope; founder console sessions are out.** Dashboard ships as a public Logbook artifact at `<project>.pages.dev/audit`. KPI text in canonical strategy is annotated to read "100% of orchestrator-routed CEO/CMO/CTO actions traceable end-to-end" so future readers don't read it as falsified.
  - Pros: scope-equivalent to what a Slack-routed bridge would have produced; aligns with the locked positioning sentence ("operating record of an *agentic* company" — agent work is the focus); founder console activity is the founder's personal tooling and was never the substrate the company runs on.
  - Cons: a strict reader of the KPI ("100% of CEO/CMO/CTO actions" without qualifier) might read founder console sessions as in scope; we accept the gap explicitly rather than papering over it.
- **Option B — Founder rejects approximate scope; require full coverage including console sessions.** Initiative 4 needs a reframe — the only paths to capture console activity are (a) require all founder Claude work to route through the orchestrator (changes founder workflow), (b) proxy the Claude Code API at the network layer (architectural escalation, defeats the "thin hook" approach), or (c) drop the public dashboard ambition and restrict to internal-only use.
  - Pros: a stricter reading of the KPI is preserved literally.
  - Cons: imposes founder-workflow constraints that the founder did not ask for; substantial work increase to capture console sessions; loses the public Logbook artifact (option (c)); contradicts the agentic-company positioning (founder console sessions are human work, not agent work).
- **Option C — Defer the question; ship the audit hook internally only, postpone the public dashboard until scope is renegotiated.**
  - Pros: removes the disclosure decision from the critical path of the 2026-06-22 deploy.
  - Cons: forfeits the public artifact alignment with the positioning sentence — the wedge of Initiative 4 — for a question with a real-time, low-cost answer.

## Decision

The orchestrator side-channel audit captures **only orchestrator-routed subagent invocations** (i.e., calls dispatched through Claude Code's `Task` tool that fire `PreToolUse` / `PostToolUse` hooks). Direct Claude Code console activity by the founder is **intentionally not captured**. The dashboard at `<project>.pages.dev/audit` ships under this scope as a public Logbook artifact alongside the Logbook web presence (Initiative 2).

The KPI text in [Company Strategy](../strategies/company-strategy.md) ("100% of CEO/CMO/CTO actions traceable end-to-end") and corresponding text in [Technology Strategy v2](../strategies/technology-strategy.md) is interpreted under this decision to mean **100% of orchestrator-routed subagent invocations across CEO/CMO/CTO and their direct reports**. Subsequent edits to the KPI text should make this scope explicit; this decision is the canonical reference for what "100%" means in the audit context.

This is **the same scope a Slack-routed bridge would have given us.** Slack-routed messages were always the bridge's source of truth — the bridge never observed the founder's direct console sessions either. The audit substrate has changed (orchestrator hooks vs. Slack events) but the scope has not.

## Rationale

The founder's directive ("yeah, i'm ok") confirms the scope-shape that the locked positioning sentence already implied. **Logbook publishes the operating record of an agentic company** — the agent work is what the company is, the public artifact is the agent work. Founder console sessions are the founder's tooling, not the company's substrate; capturing them would conflate the company-as-agentic-system with the founder-as-human-operator. Both are real, both matter, but the audit dashboard is for the former.

Recording this as a clean founder ruling preserves two things. First, the scope question is resolved at the earliest possible point — before any of the dashboard wiring code is written, before the public deploy on 2026-06-22, before any reader sees the dashboard and asks "wait, what about founder activity?" The KPI text in canonical strategy can be tightened in the next strategy review touch (technology v3 or company v4 whenever next, no version bump needed) so that the public artifact's scope and the canonical KPI's scope read as identical. Second, if a future founder revisits the disclosure question (a paying design partner asks for full visibility, or external capital changes the disclosure posture), the supersession path is clean — file a new decision, set this one to `superseded`, no need to relitigate the bridge-vs-orchestrator substrate question to do it.

This decision is filed as a separate canonical artifact (not an annotation on the [audit-layer decision](2026-05-04-audit-layer.md)) because the audit-layer decision concerns substrate (BUILD on git via JSONL append) and this decision concerns scope (what gets captured). Both are relevant to Initiative 4; both deserve to be supersedable independently.

## Consequences

- **What we accept:** the dashboard at `<project>.pages.dev/audit` will not show founder direct-console activity. A reader of the dashboard who knows the founder uses Claude Code directly will see no record of that work; a reader who does not is presented with the agent work as the company's operating record. Both readings are correct under the locked positioning.
- **What we lose:** if a paying design partner ever asks, in due diligence, for "full" Claude Code activity including the founder's, we will need to either (a) explain the scope explicitly, (b) supersede this decision, or (c) produce that record from the founder's personal account — none of which are blocked by this decision but all of which are non-zero work.
- **What this preserves:** the 2026-06-22 public deploy timeline for Initiative 4; the bridge-paused architecture preservation (the same modules ship under either substrate); the locked positioning sentence and its credibility-wedge function; the Capital Posture (no founder workflow change required).
- **What this unblocks:** the CTO is cleared to begin Initiative 4 implementation immediately. Both preconditions hold (Precondition 1 passed via the [2026-05-08 scoping doc](../../../agents/cto/wiki/projects/initiative-4-orchestrator-side-channel/scoping-2026-05-15.md); Precondition 2 passed via this decision). The CEO ratifies implementation start in the same touch this decision lands ([CEO action 0010](../../../agents/ceo/wiki/actions/0010-ratify-initiative-4-implementation-start.md) → `done`); CTO implementation action filed in the same touch.
- **What we'll need to revisit if conditions change:** (1) first paying design partner asks for full visibility — re-examine via supersession; (2) external capital event changes the disclosure posture — re-examine via supersession; (3) founder begins routing console work through the orchestrator (e.g., via a custom subagent for ad-hoc questions) — coverage automatically expands without re-deciding; (4) bridge resumes from pause and the Slack substrate comes back online — same scope, different substrate, no decision change required.
