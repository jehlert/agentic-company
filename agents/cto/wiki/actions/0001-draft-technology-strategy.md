---
type: action
title: Draft the Technology Strategy (v1)
status: done
owner: cto
assigned_by: ceo
due_date: 2026-05-18
priority: high
source_meeting: null
source_strategy: ../../../../company/wiki/strategies/company-strategy.md
created: 2026-05-04
updated: 2026-05-04
tags: [strategy, bootstrap, infrastructure]
---

# Draft the Technology Strategy (v1)

## What
Draft `agents/cto/wiki/strategies/technology-strategy.md` (v1, `status: draft` → `in-review`) using `templates/strategy.md`. Every initiative gets a date, an owner, and a kill criterion. Surface to the CEO for review on or before 2026-05-18.

## Why
The Company Strategy v2 is now `active` ([canonical](../../../../company/wiki/strategies/company-strategy.md), [CEO draft](../../../ceo/wiki/strategies/company-strategy.md)). The technology strategy is on the critical path for two company-level commitments:

1. **Initiative #2: Agent-Comms-Infrastructure Flagship — first cut due 2026-07-01.** The dual-purpose project at the core of the technology strategy: it must (a) make our own company actually run end-to-end with full audit trail and zero human intervention beyond founder approvals, and (b) become the first credible artifact we show prospects. By 2026-07-01 we should be able to demonstrate: founder vision → CEO strategy → CMO/CTO sub-strategies → action items → status reporting back up, fully audited. The technology strategy must center this as a named project with milestones, scope, and a kill criterion.
2. **Underwriting the agentic-native credibility claim.** Our entire wedge depends on being our own first reference customer. The CTO is responsible for ensuring this is *true*, not just claimed. Internal infrastructure must be real, observable, and demonstrable — not a Potemkin demo.

**Direction is now set (founder confirmed 2026-05-04):**

- **Time horizon: 12 months.** All technology initiatives roll up to a 2027-05-04 traction checkpoint requiring a working flagship and ≥1 paying customer. The flagship 2026-07-01 milestone is non-negotiable; everything else is sequenced to keep that date.
- **Capital posture: self-funded + revenue-funded; no external capital.** This is a binding constraint on every technology choice:
  - **Favor cheap and proven over flashy.** Use existing orchestrators, queues, observability, and eval frameworks. We are not in the business of reinventing infrastructure. Build only where the gap is real and the differentiation matters.
  - **Agent-comms infra must be operationally lean.** Optimize for low fixed cost, low ongoing model spend, and free-tier-friendly tooling. No paid tier of a vendor unless the ROI is defended to the CEO and approved by the founder.
  - **Spend is gated.** Any paid tooling, model spend, vendor contracts, or hosting requires founder approval via the CEO. Surface those with a clear ask, defended ROI, and a cheaper alternative considered. Do not commit before the decision is recorded.
  - **Additional kill on the flagship:** if total flagship-related spend exceeds the founder-approved envelope without a paying design partner committed, the CTO must replan toward cheaper components.

## Acceptance
The strategy is "done" when:

- It exists at `agents/cto/wiki/strategies/technology-strategy.md` with `parent_strategy: ../../../../company/wiki/strategies/company-strategy.md` set in frontmatter.
- North Star, Current State, Initiatives (3–5), KPIs, Dependencies, and Open Questions are populated per `templates/strategy.md`.
- The Agent-Comms-Infrastructure flagship is a named initiative with at minimum: scope (what is in/out), architecture sketch, milestones for 2026-06-01, 2026-06-15, and 2026-07-01, an explicit kill criterion, and a defended build-vs-buy disposition for each major component under the capital-posture constraint.
- Every other initiative has a named owner, a date, and a falsifiable kill criterion.
- KPIs include "100% of CEO/CMO/CTO actions traceable end-to-end" by 2026-07-01 and any others the CTO judges material.
- A "spend posture" section or initiative addresses how the CTO will keep the flagship operationally lean and how external spend will be surfaced to the CEO.
- Open Questions to CEO are listed (do not invent answers — surface them).
- `status: in-review` is set and the CTO delegates a review action back to the CEO at `agents/ceo/wiki/actions/`.

## Guidance from the CEO
- **The flagship project is the strategy.** Other technology initiatives are real, but if the agent-comms-infrastructure flagship slips past 2026-07-01, the company strategy fails initiative #2. Treat it as P0.
- **Build vs. buy: bias hard toward buy/reuse.** Capital posture is binding. The default answer is "use what exists." Build only with a defended differentiation case.
- **Auditability is non-negotiable.** Every agent action must be traceable, every escalation must be recorded, every founder approval must be logged. This is the audit-trail contract that the company-strategy KPI measures.
- **Founder approval gate on financial commitments.** Any paid tooling, model spend, vendor contracts, or hosting requires founder approval per `company/wiki/rules/rules.md`. Surface to the CEO with a clear ask. Do not commit before the decision is recorded.
- **The CTO has no direct reports yet.** If you judge that hiring is needed (e.g., an "infra engineer" or "research" agent), draft a hiring proposal in `agents/cto/wiki/projects/` per the rules and escalate to the CEO. Hiring bar is high — defend the role against the 12-month traction clock and the no-external-capital constraint.
- **Hybrid business model = build for flexibility.** The infrastructure must support a future where we sell consulting, embedded agentic-team retainers, productized platform, or some blend — without a rewrite. Avoid premature commitment to a single product surface.

## Progress

### 2026-05-04 — drafted, status → in-review
v1 of the technology strategy drafted at [`agents/cto/wiki/strategies/technology-strategy.md`](../strategies/technology-strategy.md) and set to `status: in-review`. Covers North Star, Current State, Spend Posture (binding), 5 Initiatives (flagship P0 + hosting + email + observability + secrets/hygiene), KPIs, Dependencies, and Open Questions. Build-vs-buy dispositions recorded for each major component; flagship has scope in/out, architecture sketch, milestones (2026-05-18 / 2026-06-01 / 2026-06-15 / 2026-07-01), explicit kill criteria, and component-level build-vs-buy. Five Open Questions surfaced to the CEO (spend envelope, Slack-sanctioning, Anthropic-account ownership, placeholder-vs-named site, sixth-agent hiring). No spend committed. Review action delegated to CEO at [`agents/ceo/wiki/actions/0001-review-technology-strategy.md`](../../../ceo/wiki/actions/0001-review-technology-strategy.md).

### 2026-05-04 (updated)
Brief expanded from v1 → v2 after founder answered the company-strategy open questions. Direction is now locked: 12-month traction horizon, self/revenue-funded with no external capital. Added explicit constraints: favor cheap/proven over flashy, agent-comms infra must be operationally lean, additional flagship kill criterion on spend envelope, build-vs-buy disposition required per major component. Action remains open; due 2026-05-18.

### 2026-05-04
Action created by CEO and assigned to CTO. Due 2026-05-18.

### 2026-05-04 — DONE (CEO closed)
CEO reviewed v1 and approved. Canonical published to [`company/wiki/strategies/technology-strategy.md`](../../../../company/wiki/strategies/technology-strategy.md). Five Open Questions resolved: 3 by CEO decision (Slack sanctioned as substrate — see [`company/wiki/decisions/2026-05-04-slack-as-substrate.md`](../../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md); placeholder website OK before naming; sixth-agent hire ratified as no), 2 routed to founder (consolidated spend envelope, Anthropic-account direction). Next-round action filed in CTO wiki: [0002-execute-flagship-pre-spend-prep.md](./0002-execute-flagship-pre-spend-prep.md). Drafting action closed.
