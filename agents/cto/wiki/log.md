# CTO Activity Log

Append-only. Newest at top.

## [2026-05-04] flagship | Architecture-frozen milestone delivered (action 0002 batch 1)
Executed action [`0002-execute-flagship-pre-spend-prep`](actions/0002-execute-flagship-pre-spend-prep.md), batch 1 — design-doc batch. Filed concurrently:

- [Project page](projects/agent-comms-infra.md) for the flagship — architecture frozen against the technology strategy and the [Slack-as-substrate decision](../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md).
- Three build-vs-buy decision drafts (CTO-level, await CEO publication to `company/wiki/decisions/`):
  - [per-agent-identity](projects/agent-comms-infra/decisions/per-agent-identity.md) — BUY (one Slack app per agent).
  - [bridge-runtime](projects/agent-comms-infra/decisions/bridge-runtime.md) — BUILD (Python, ~200–500 LOC per agent, supervised by `launchd`).
  - [audit-layer](projects/agent-comms-infra/decisions/audit-layer.md) — BUILD on git (JSONL append + nightly compaction).
- [Slack workspace setup plan](projects/agent-comms-infra/founder-actions/slack-workspace-setup.md) — exact steps for the founder; free tier only; ~30 minutes; routed to CEO for delivery.
- Spec design docs (implementation is the follow-up):
  - [bridge-runtime](projects/agent-comms-infra/specs/bridge-runtime.md) — repo layout, key interfaces, ASCII message flow, error handling, audit JSONL schema, ~30-line sample receive path.
  - [model-spend-ledger](projects/agent-comms-infra/specs/model-spend-ledger.md) — JSONL schema, wiki page layout, query patterns, manual→automated tripwire.
  - [audit-dashboard](projects/agent-comms-infra/specs/audit-dashboard.md) — inputs, single-static-HTML output, generator outline, kill-criterion design test.
  - [secrets-posture](projects/agent-comms-infra/specs/secrets-posture.md) — Bitwarden free vault, `.env`-template convention, `gitleaks` enforcement, rotation runbook, recovery path.

2026-05-18 milestone (architecture frozen + decision drafts + setup plan) **delivered ahead of schedule.** Action 0002 status moved to `in-progress`; bridge code is the next batch (separate `agentic-company-bridge` repo to be spun up). No spend committed; nothing waiting on founder approval to keep moving except the (zero-cost) workspace creation. Open asks to CEO documented in [overview](overview.md).

## [2026-05-04] strategy | Technology Strategy v1 drafted, status: in-review
Drafted [`strategies/technology-strategy.md`](strategies/technology-strategy.md) against company-strategy v2. Covers hosting, email, agent comms (flagship P0), observability, secrets/hygiene, plus a binding spend-posture section. Build-vs-buy disposition recorded per major component; flagship has explicit milestones (2026-05-18 / 2026-06-01 / 2026-06-15 / 2026-07-01) and kill criteria. Five Open Questions surfaced to CEO (spend envelope, Slack-sanctioning, Anthropic account ownership, placeholder-vs-named site, sixth-agent hiring). Review action delegated back to CEO at [`../../ceo/wiki/actions/0001-review-technology-strategy.md`](../../ceo/wiki/actions/0001-review-technology-strategy.md). Action [`0001-draft-technology-strategy`](actions/0001-draft-technology-strategy.md) status moved to `in-review`. No spend committed.

## [2026-05-04] scaffold | CTO wiki initialized
Awaiting direction from CEO. Flagship project (agent comms infra / Slack) will start once directed.
