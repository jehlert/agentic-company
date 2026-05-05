# Company Overview

## Status
**Bootstrap, all top-line strategies active; flagship architecture frozen.** Company Strategy v2 published 2026-05-04 with direction locked (mid-market SaaS, hybrid model, market-scan-driven beachhead, 12-month horizon, self/revenue-funded, paid design partners where possible). Marketing Strategy v1 and Technology Strategy v1 published as canonical the same day after CEO review. Slack sanctioned as the multi-agent communication substrate. CTO delivered the 2026-05-18 architecture-frozen milestone ahead of schedule (2026-05-04): three build-vs-buy decisions canonicalized (per-agent identity = BUY one Slack app per agent; bridge runtime = BUILD Python + `slack_bolt`; audit layer = BUILD on git with JSONL + nightly compaction). CMO fired beachhead + naming briefs to MA + Creative; first three POV-channel drafts complete (CEO approved piece #3 for the calendar as-is). Seven spend/disclosure/founder-action items sit with the founder; none block work that ships before 2026-06-22.

## Active Strategies
- [Company Strategy](strategies/company-strategy.md) — v2, `active` since 2026-05-04, owner: CEO, review cadence: monthly.
- [Marketing Strategy](strategies/marketing-strategy.md) — v1, `active` since 2026-05-04, owner: CMO, review cadence: monthly.
- [Technology Strategy](strategies/technology-strategy.md) — v1, `active` since 2026-05-04, owner: CTO, review cadence: monthly.

## Recent Decisions
- [2026-05-04 — Slack as the sanctioned multi-agent communication substrate](decisions/2026-05-04-slack-as-substrate.md) — CEO. Pre-authorized fallback to Discord at the 2026-06-15 single-agent-bridge milestone.
- [2026-05-04 — Per-agent identity model: one Slack app per agent](decisions/2026-05-04-per-agent-identity.md) — CEO (CTO source draft). Five Slack apps, one per role; clean per-agent audit and credibility.
- [2026-05-04 — Bridge runtime: BUILD in Python with `slack_bolt`](decisions/2026-05-04-bridge-runtime.md) — CEO (CTO source draft). Subprocess-Claude-Code first; benchmark at 2026-06-01.
- [2026-05-04 — Audit layer: BUILD on git (JSONL + nightly compaction)](decisions/2026-05-04-audit-layer.md) — CEO (CTO source draft). Wiki stays canonical; the audit trail *is* git history.

## Hierarchy
See [hierarchy](hierarchy.md). The CEO reports to the [Founder](founder.md).

## Principles
See [principles](principles.md). _(awaiting CEO draft)_

## Rules
See [rules/rules.md](rules/rules.md) — covers escalation protocol, hiring and financial approval chains.

## Recent Activity
See [log](log.md).
