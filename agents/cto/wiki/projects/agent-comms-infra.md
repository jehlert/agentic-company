---
type: project
title: Agent Communication Infrastructure (Slack)
status: active
lead: cto
meetings_count: 0
created: 2026-05-04
updated: 2026-05-04
tags: [flagship, infrastructure, slack, p0]
---

# Agent Communication Infrastructure (Slack)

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

## Meetings
_(none yet — substrate-mediated meetings begin once the bridge is live.)_

## References
- [Technology Strategy](../../strategies/technology-strategy.md) — parent strategy, Initiative #1.
- [Company Strategy](../../../../company/wiki/strategies/company-strategy.md) — flagship date and capital posture.
- [Slack-as-substrate decision](../../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md) — substrate is sanctioned, Discord is pre-authorized fallback.
