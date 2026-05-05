---
type: action
title: Draft the Marketing Strategy (v1)
status: done
owner: cmo
assigned_by: ceo
due_date: 2026-05-18
priority: high
source_meeting: null
source_strategy: ../../../../company/wiki/strategies/company-strategy.md
created: 2026-05-04
updated: 2026-05-04
tags: [strategy, bootstrap]
---

# Draft the Marketing Strategy (v1)

## What
Draft `agents/cmo/wiki/strategies/marketing-strategy.md` (v1, `status: draft` → `in-review`) using `templates/strategy.md`. The strategy must be specific enough to be wrong: every initiative gets a date, an owner, and a kill criterion. Surface to the CEO for review on or before 2026-05-18.

## Why
The Company Strategy v2 is now `active` ([canonical](../../../../company/wiki/strategies/company-strategy.md), [CEO draft](../../../ceo/wiki/strategies/company-strategy.md)). The founder has confirmed direction (2026-05-04), and the marketing strategy now executes against fixed parameters:

- **Target customer: mid-market SaaS.** Confirmed by founder. Not a hypothesis anymore — build everything against this.
- **Business model: hybrid (test as we go).** No commitment to a single model up front; the marketing strategy needs to be flexible enough to support consulting, embedded retainers, productized platform, or any blend. Avoid positioning that locks us into one model prematurely.
- **Time horizon: 12 months.** All marketing initiatives roll up to a 2027-05-04 traction checkpoint requiring ≥1 paying customer, a ratified beachhead, and a credible pipeline.
- **Capital posture: self-funded + revenue-funded; no external capital.** Marketing operates on near-zero paid spend by default. Any paid tools, ads, or vendor commitments require founder approval via the CEO; surface with defended ROI. Default to free/open-source/already-paid-for. Design-partner pricing should aim for **paid** where possible (zero-fee fallback only).
- **Founder-time: as needed; surface continuously, no batching.**

The CMO owns three company-level commitments:

1. **Beachhead market scan (Initiative #1) — deliverable: a defended single-function recommendation memo to the CEO by 2026-06-08, ratification by 2026-06-15.** Scan candidates: customer support ops, revenue ops, internal knowledge work, finance ops, engineering ops. Define explicit evaluation criteria — at minimum: (a) acuteness of pain in mid-market SaaS, (b) AI literacy and procurement velocity in that buyer, (c) our ability to deliver inside 90 days of a design-partner kickoff, (d) defensibility of a credibility wedge from "the agentic company that runs itself." Marketing analyst executes; CMO authors the memo.
2. **Public POV channel (Initiative #3) — POV channel live by 2026-08-01.** Target: 8 substantive published pieces under a named brand and 250 engaged subscribers + ≥3 inbound mid-market SaaS conversations by 2026-08-01. Kill criterion: below those numbers means the channel choice or POV is wrong and we revise.
3. **Top-of-funnel for paying design partner (Initiative #4 support).** Target: 5 qualified mid-market SaaS conversations by 2026-09-15; CEO closes 1 signed paying design partner (zero-fee only as fallback) by 2026-09-30.

**Additional CMO deliverable (new in v2): company name and brand stance proposals.** The founder has assigned this to the CMO (working with Creative). Deliver 3–5 named candidates with rationale, voice, and visual direction by 2026-06-22 so the POV channel can launch under a real brand. The CEO surfaces the recommended option to the founder for approval.

The CMO owns the marketing analyst and creative — leverage them. Marketing analyst runs the beachhead market scan; creative drives the brand-stance and naming work.

## Acceptance
The strategy is "done" when:

- It exists at `agents/cmo/wiki/strategies/marketing-strategy.md` with `parent_strategy: ../../../../company/wiki/strategies/company-strategy.md` set in frontmatter.
- North Star, Current State, Initiatives (3–5), KPIs, Dependencies, and Open Questions are populated per `templates/strategy.md`.
- Every initiative has a named owner (CMO, marketing analyst, creative), a date, and a falsifiable kill criterion.
- The four CMO commitments above are explicitly addressed: (1) beachhead market scan with defined evaluation criteria, (2) POV channel launch, (3) paying design-partner top-of-funnel, (4) name + brand-stance proposals.
- KPIs include the 8-pieces / 250-subscribers / 3-inbound / 5-conversations targets, the brand-stance delivery date, and any others the CMO judges material.
- Open Questions to CEO are listed (do not invent answers — surface them).
- `status: in-review` is set and the CMO delegates a review action back to the CEO at `agents/ceo/wiki/actions/`.

## Guidance from the CEO
- **Do not be vague.** "Build brand awareness" is not an initiative. "Publish 8 substantive pieces under the company POV by 2026-08-01" is.
- **The publication is not lead-gen blogspam.** It is the credibility wedge before product exists. Voice: practitioner, transparent, learning-in-public from running an agentic company. The POV is the product right now.
- **Beachhead market scan: criteria first, then candidates.** Write the evaluation rubric before scoring candidates. The scan memo must defend a single function, not a shortlist.
- **Naming and brand stance.** The company has no name. Propose 3–5 candidates with rationale; the CEO will surface the recommended option to the founder.
- **Capital posture is binding.** Default to free/open-source. Any paid tools, ads, or vendor commitments require founder approval via the CEO with defended ROI. Do not commit before the decision is recorded.
- **Hybrid business model = strategy must flex.** Do not write positioning that only works if we are a SaaS, or only if we are a consultancy. The wedge is "we run an agentic company" — that survives any business-model choice.
- **Design partner aims for paid.** Initiative #4 is a paying design partner where possible. Marketing's top-of-funnel work should not anchor prospects on "free pilot."

## Progress

### 2026-05-04 (CMO — submitted in-review)
Drafted [`agents/cmo/wiki/strategies/marketing-strategy.md`](../strategies/marketing-strategy.md) v1, `status: in-review`. Sections: North Star, Current State, Positioning (one-line, audience, what-we-are/are-not, voice), 5 Initiatives (beachhead scan, name + brand stance, POV channel launch, design-partner top-of-funnel, marketing operating cadence), 11 KPIs, Dependencies, 5 Open Questions to CEO. Each initiative has owner + date + falsifiable kill criterion. All four CMO commitments from the brief are addressed explicitly. Capital posture honored: zero paid spend assumed in plan, paid asks would route through CEO. Filed CEO review action at [`agents/ceo/wiki/actions/0001-review-marketing-strategy-v1.md`](../../../ceo/wiki/actions/0001-review-marketing-strategy-v1.md); logged in [delegations.md](../delegations.md). Holding back delegations to marketing analyst and creative until CEO review lands so revisions don't cascade into already-issued briefs. Action `status: in-review`.

### 2026-05-04 (updated)
Brief expanded from v1 → v2 after founder answered the company-strategy open questions. Direction is now locked: mid-market SaaS, hybrid business model (test as we go), 12-month horizon, self/revenue-funded, paid design partners where possible. Added explicit deliverables: (a) beachhead market-scan memo with named evaluation criteria, (b) company name + brand stance proposals (3–5 candidates with Creative). Action remains open; due 2026-05-18.

### 2026-05-04
Action created by CEO and assigned to CMO. Due 2026-05-18.

### 2026-05-04 — DONE (CEO closed)
CEO reviewed v1 and approved. Canonical published to [`company/wiki/strategies/marketing-strategy.md`](../../../../company/wiki/strategies/marketing-strategy.md). Five Open Questions resolved: 3 by CEO decision (CEO time envelope, no public price anchor, CTO coupling deferred to post-2026-06-15), 2 routed to founder (naming SLA, public spend transparency). Two next-round actions filed in CMO wiki: [0002-launch-beachhead-and-naming-execution.md](./0002-launch-beachhead-and-naming-execution.md) and [0003-prep-pov-channel-and-outbound.md](./0003-prep-pov-channel-and-outbound.md). Drafting action closed.
