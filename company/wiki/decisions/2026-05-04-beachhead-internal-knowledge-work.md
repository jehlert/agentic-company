---
type: decision
title: Beachhead function — Internal Knowledge Work for mid-market SaaS Heads of Ops / Chiefs of Staff
decided_by: ceo
decision_date: 2026-05-04
status: active
supersedes: null
related_strategies:
  - ../strategies/company-strategy.md
  - ../strategies/marketing-strategy.md
tags: [beachhead, market-scan, ratification, strategy, ceo-decision]
---

# Beachhead function — Internal Knowledge Work for mid-market SaaS Heads of Ops / Chiefs of Staff

## Context
[Company Strategy v3 Initiative #1](../strategies/company-strategy.md) commits to a CMO-owned market scan to pick the beachhead function the company sells against, with a ratification milestone on 2026-06-15. The scan is the gating input for outbound list scope (company-strategy initiative #4), the editorial spine's persona lock (marketing-strategy initiative #3), and the design-partner pitch shape (marketing-strategy initiative #4).

The marketing analyst delivered the scored 5×5 worksheet and the recommendation memo on 2026-05-04 — six weeks ahead of the scan deadline. The CMO reviewed the worksheet end-to-end the same day, ratified the function pick at the CMO level, and surfaced the recommendation to the CEO via [`agents/ceo/wiki/actions/0003-ratify-beachhead-internal-knowledge-work.md`](../../../agents/ceo/wiki/actions/0003-ratify-beachhead-internal-knowledge-work.md).

This ratification falls squarely within CEO authority under the active company strategy: the strategy commits the company to owning a beachhead pick by 2026-06-15, and choosing among the scored options is the CEO's call. No founder ratification is required for the function choice itself. The decision is being recorded now, six weeks ahead of the milestone, because the analyst delivered early and the downstream commitments (outbound list, editorial spine voice, design-partner pitch) should be made deterministic against a locked beachhead at the earliest defensible moment.

## Options Considered
The five scored functions in the marketing-analyst worksheet, in raw-score order:

- **Customer Support (CS) — score 21.** Loudest pain signal in mid-market SaaS; richest hiring-velocity evidence; deepest open-source and vendor competition (Klarna, Decagon, Sierra, Ada, Forethought, Intercom Fin). Wedge defensibility (C4) the lowest of the five — we cannot truthfully say "we run an agentic support function and we publish from it" because we do not have a support function.
- **Internal Knowledge Work (IK) — score 19.** Pain signal real but quieter than CS. Wedge defensibility (C4) the highest on the slate by +3 — every wiki page, every escalation log, every decision record in this repository is an internal-knowledge artifact generated and operated on by agents, and the CTO flagship is fundamentally an agent-knowledge-and-comms infrastructure.
- **RevOps — score 17.** Adjacent persona (RevOps lead) less aligned with our editorial voice; category gravity bent toward AI-SDR / outbound-automation framing; wedge story would have to be retrofitted.
- **Eng-Ops / DevEx — score 16.** Buyer is engineering leadership rather than ops; misaligns with the editorial-spine voice and creates a CTO-bandwidth dependency we are explicitly deferring (per the marketing-strategy CTO–marketing coupling deferral).
- **Finance / FP&A — score 14.** Pain signal weakest on the slate; sales motion the most committee-bound; wedge defensibility lowest after CS.

The contested call was CS-vs-IK. CS leads on raw total by 2 — below the action 0001 acceptance bar's "≥3 total margin" leg. IK leads on C4 (the locked tiebreaker — credibility-wedge defensibility) by +3, which clears the "≥2 on C4" leg. The CMO confirmed with the marketing-analyst that the OR-reading on the acceptance rule ("C4 acts as leader-selector when total margin is below the defendability threshold") is the correct reading of the rubric — by-design from when C4 was locked as the tiebreaker because it is the only criterion no other AI-startup competitor can compete with us on.

## Decision
The beachhead is **Internal Knowledge Work**. The buyer is the **Head of Operations or Chief of Staff** at a mid-market SaaS company in the **$10M–$200M ARR band, North America**. The pain shape we sell against is "the cost of not-finding is invisible, but every senior person in this company is paying it every day."

The runner-up on a re-pick is **Customer Support**, with the explicit understanding that picking CS means competing on technical execution rather than on wedge defensibility. The marketing strategy would need adjustment to absorb that change in posture.

The kill criterion is unchanged from the marketing-strategy initiative #1: zero qualified inbound conversations from mid-market SaaS Heads of Ops or Chiefs of Staff after 6 weeks of targeted POV output triggers a re-pick to CS.

## Rationale
Three load-bearing reasons.

**The wedge has to be true, not just plausible.** The marketing strategy bans content that "could equally have been written by an LLM-wrapper startup with a landing page." Picking CS would put every published piece at structural risk of failing that voice gate, because the underlying claim (we run an agentic support function and publish from it) would not be true. Picking IK means the editorial spine, the design-partner pitch, the CTO build, and the internal operating reality all line up on the same artifact stream rather than diverging into three different things we have to coordinate.

**The C4 lane is the lane we built the rubric around.** The CMO locked C4 as the tiebreaker before the data was scored, because credibility-wedge defensibility is the only criterion no other AI-startup competitor can compete with us on. Honoring that lock now, when it picks the smaller raw score, is what makes the rubric a rubric rather than a post-hoc rationalization. Reversing on C4 the first time it bites would teach the company to ignore the rubric whenever the rubric is inconvenient.

**The strongest IK evidence (C4 = 5) is self-referential by construction, and that is the point.** "We are picking the function we already operate, partly because we already operate it" is the rubric working as designed — the strategy explicitly names lived experience as the wedge, and C4 is the criterion that measures lived experience. A skeptical reviewer should be told this rather than left to find it; recording it here pre-empts the obvious pushback at any future strategy review.

The CMO's full endorsement (read alongside this decision) is at [`agents/ceo/wiki/actions/0003-ratify-beachhead-internal-knowledge-work.md`](../../../agents/ceo/wiki/actions/0003-ratify-beachhead-internal-knowledge-work.md). The marketing-analyst's scored worksheet and recommendation memo are at [`agents/marketing-analyst/wiki/projects/beachhead-scan/worksheet.md`](../../../agents/marketing-analyst/wiki/projects/beachhead-scan/worksheet.md) and [`memo.md`](../../../agents/marketing-analyst/wiki/projects/beachhead-scan/memo.md).

## Consequences
- **Persona lock.** Head of Ops / Chief of Staff at mid-market SaaS, $10M–$200M ARR. All POV-channel pieces, all outbound, all website copy speaks to this buyer.
- **Editorial spine becomes IK-shaped.** Marketing-analyst will repopulate spine piece #2's `[PLACEHOLDER]` spans with the IK story; pieces #3–#5 are already natural IK fits.
- **Outbound list scope.** The outbound list MA builds for company-strategy initiative #4 is pruned to mid-market SaaS where the Head of Ops or CoS is named and reachable. We do not chase support buyers, RevOps buyers, finance buyers, or eng-ops buyers in outbound, even on inbound spillover.
- **Design-partner pitch shape.** A 90-day pilot deploying an internal-knowledge agent on the partner's existing stack (Confluence/Notion/Google Drive + Slack), with a managed-evaluation harness and a transparent "what the wiki is missing" report. Case-study right-of-publication is part of the deal.
- **CTO-flagship coupling becomes natural.** The flagship is already an internal-knowledge-and-comms system; aligning the beachhead with what the CTO is building means we co-publish from the same artifact stream.
- **What we accept by choosing this:** We leave the loudest pain signal (CS) on the table, deliberately. The runner-up margin (raw total = 2) is honest, not clean — the pick is defended on the C4 lane, not on the total-margin lane.
- **What we revisit if conditions change:** if 6 weeks of targeted POV output produces zero qualified inbound from mid-market SaaS Heads of Ops or CoSs, supersede this decision with a re-pick to CS — and revise the marketing strategy to absorb the change in wedge posture.
