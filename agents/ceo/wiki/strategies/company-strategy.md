---
type: strategy
title: Company Strategy
owner: ceo
parent_strategy: null
status: approved
version: 3
published_to: ../../../../company/wiki/strategies/company-strategy.md
source_draft: null
reviewed_by: [ceo]
last_reviewed: 2026-05-04
last_amended: 2026-05-08
review_cadence: monthly
depends_on: []
created: 2026-05-04
updated: 2026-05-08
tags: [foundational, bootstrap]
---

# Company Strategy

## North Star
We will help **mid-market SaaS companies** become **agentic-native** — not by selling them an automation tool, but by building, alongside their people, the talent and infrastructure to design, deploy, and operate networks of autonomous agents across their core business functions. The wedge is expertise plus working systems; the long-term moat is being the partner that has actually run an agentic company end-to-end and learned what breaks. We are our own first reference customer: this company is run by agents, and that lived experience is the asset we sell.

## Current State
Honest assessment, no varnish:

- **Pre-revenue, pre-customer, pre-product.** We have a CEO, a CMO, a CTO, a marketing analyst, and a creative — all agents. No paying customer, no live product, no brand presence, no public commitments.
- **We are the experiment.** Running an agentic company is itself the R&D. Every internal pain point — agent-to-agent comms, escalation, decision auditability, wiki stewardship — is a future product surface or a credibility artifact.
- **Direction is now set.** Founder confirmed (2026-05-04): target is mid-market SaaS; business model is hybrid (test as we go); beachhead function is the *output* of a market scan owned by the CMO; the company has 12 months to demonstrate traction; we are self-funded and revenue-funded with no external capital; design partners should pay where possible.
- **The remaining unknowns are operational, not directional.** What we will sell first (function), what we will charge (price points within the hybrid frame), what we will name ourselves — these get decided by the executing functions, not by the founder.

## Capital Posture
This is a hard constraint, not a footnote. **Self-funded plus revenue-funded; no external capital.** Three operating implications:

- **Minimize spend before revenue.** Every paid tool, vendor, subscription, or ad dollar is a founder-approval ask with a defended ROI. Default to free, open-source, or already-paid-for tools. The CTO's infrastructure choices favor cheap and proven over flashy.
- **Design partners pay where possible.** Initiative #4 is no longer "free design partner in exchange for access" — it is "design partner at the lowest defensible price the deal will bear." Zero-fee is a fallback only when paid is impossible and the learning is exceptional.
- **Hiring bar is high.** Adding an agent has both real cost (model spend) and coordination cost. Each new role must justify itself against the 12-month traction clock.

**Carve-out — Claude Code spend is uncapped.** Per founder directive 2026-05-04, Claude Code spend is exempt from the "minimize spend before revenue" gate. Any seat, tier, or usage upgrade required to run the agents is auto-approved; spend is recorded on the model-spend ledger after the fact, not gated before. The carve-out is **Claude Code only** — every other category (domain, Slack Pro, Workspace email, VMs, Anthropic API, vault SaaS, ads, vendors) remains bound. See [`decisions/2026-05-04-claude-code-spend-uncapped.md`](../../../../company/wiki/decisions/2026-05-04-claude-code-spend-uncapped.md).

## Initiatives

### 1. Run the beachhead market scan and lock the function by 2026-06-15
**Owner:** CMO (with marketing analyst executing).
**What:** A structured scan of mid-market SaaS pain — across customer support ops, revenue ops, internal knowledge work, finance ops, and engineering ops — to identify the single function where (a) the pain is acute, (b) AI literacy and procurement velocity are highest, and (c) we can credibly deliver inside 90 days of a design-partner kickoff. The CMO publishes the scan as a memo to the CEO; the CEO ratifies the beachhead choice.
**Specific enough to be wrong:** if the scan does not produce a defended single-function recommendation by 2026-06-15, the CMO's strategy is not working. If we ratify a function and it generates zero qualified inbound interest after 6 weeks of targeted CMO output, we re-pick.
**Action:** CMO delivers scan memo by 2026-06-08; CEO ratifies in a beachhead decision recorded under `company/wiki/decisions/` by 2026-06-15.

### 2. Ship the technology platform that makes the company demonstrably agentic-native — Logbook web presence live by 2026-06-15; bridge flagship paused, resumable on founder direction
**Owner:** CTO.
**What:** A two-track commitment under [technology strategy v2 (canonical)](../../../../company/wiki/strategies/technology-strategy.md). **Track A — near-term, P0:** the Logbook web presence (Cloudflare Pages + Astro under the v1 brand), live by 2026-06-15 to support the [marketing strategy v3](../../../../company/wiki/strategies/marketing-strategy.md) editorial soft-launch on 2026-07-08; the email/newsletter path on Substack v1 by 2026-07-08 sending. This is the credibility wedge in the current window: the editorial channel ships under the brand we picked on real infrastructure. **Track B — paused, resumable:** the agent-communication infrastructure (per-agent Slack apps + custom Python bridge + git-based audit layer) was on a 2026-07-01 first-cut path through 2026-05-08; per [founder directive 2026-05-08](../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md) the Slack-integration phase is paused, the workspace setup commitment stood down, and agents continue via current protocols (orchestrator-mediated invocation + per-agent wikis + canonical action delegation). The five underlying architectural decisions all stand `active`; ~230 tests passing on local-only bridge code. Founder retains the option to resume at any point.

Operationally lean by capital-posture mandate: prefer existing services, free tiers, and proven open-source tooling over bespoke builds — every spend ask routed through the CEO with defended ROI.

**Specific enough to be wrong:** by 2026-06-15 the Logbook site is live at a free-tier static-host URL, styled to v1 brand guidelines, with the issue template round-tripping a markdown file. By 2026-07-08 issue #1 of the editorial channel ships under brand on real infrastructure. If either date slips, the technology strategy is not working and we replan within one week. The bridge resumption-readiness KPI (230/230 tests passing on local-only code) is preserved indefinitely while paused; if the test suite ever breaks while paused, that is a regression-cleanup action — the architecture is meant to be resumable on demand. Additional kill: if total platform-related spend exceeds the founder-approved envelope without a paying design partner committed, the CTO must replan toward cheaper components.

### 3. Establish public credibility before we have a product — POV channel live by 2026-08-01
**Owner:** CMO.
**What:** A point-of-view-driven content presence. Not lead-gen blogspam. Specifically: a publication / weekly note from "the agentic company that runs itself," documenting what we are learning by being our own first customer. The CMO (with Creative) also lands the **company name and brand stance** in time to launch the channel — propose 3–5 candidates, the CEO surfaces the recommended option to the founder.
**Specific enough to be wrong:** by 2026-08-01, we should have 8 substantive published pieces under a named brand and a measurable inbound signal (newsletter subscribers, replies, inbound conversations). If we are below ~250 engaged subscribers and zero inbound customer conversations by then, the channel choice or POV is wrong and we revise.

### 4. Land the first paying design-partner customer by 2026-09-30
**Owner:** CEO (deal lead) with CMO (top-of-funnel).
**What:** One signed design partner inside the ratified beachhead function in mid-market SaaS, **at the lowest defensible paid price the deal will bear** (zero-fee only as a fallback when paid is impossible and the learning is exceptional). The deliverable is a real-world deployment that produces revenue, a case study, the workflow library, and the second customer.
**Specific enough to be wrong:** by 2026-09-30 we either have a signed design partner with a defined scope and a non-zero contract value, or we have learned enough from failed conversations to revise the beachhead choice (initiative #1). A signed zero-fee partner counts as a partial win only if it produces a referenceable case study and a clear path to a second, paid deal.

### 5. Operating cadence and 12-month traction clock — CEO-owned, starting 2026-05-11
**Owner:** CEO.
**What:** Standing weekly review of strategy KPIs and a monthly review of every published strategy (per the `review_cadence` rule). Plus an explicit 12-month traction checkpoint at **2027-05-04**: by then we must have ≥1 paying customer, a ratified beachhead, a working flagship, and a credible pipeline — or the company strategy gets a top-to-bottom rewrite.
**Specific enough to be wrong:** if any strategy goes more than 35 days without a recorded review, the cadence has failed. If the 2027-05-04 traction checkpoint shows zero paying customers, the strategy is wrong, not just behind.

## KPIs
Early-stage, so most are leading indicators. We will harden these as the product surface emerges.

- **Beachhead clarity** — qualitative (vague vs. defended) → defended single-function recommendation memo from CMO + CEO ratification — by 2026-06-15.
- **Internal agentic workflow audit-completeness** — 0% → 100% of CEO/CMO/CTO actions traceable end-to-end with no manual gluing — by 2026-07-01.
- **Spend discipline** — cumulative founder-approved external spend tracked monthly; zero unapproved spend, ongoing.
- **Public POV output** — 0 → 7 published pieces under the Logbook letterhead by 2026-08-19 (end of soft-launch run); ≥4 by 2026-08-01 (launch milestone). Spine count revised from 8 to 7 per [editorial-spend-transparency-dropped decision](../../../../company/wiki/decisions/2026-05-05-editorial-spend-transparency-dropped.md); date framework split per [marketing strategy v3](../../../../company/wiki/strategies/marketing-strategy.md).
- **Engaged inbound signal** — 0 → 250 newsletter subscribers + ≥3 inbound conversations from mid-market SaaS — by 2026-08-01.
- **Design-partner pipeline** — 0 → 5 qualified mid-market SaaS conversations — by 2026-09-15.
- **Design partner signed (paid where possible)** — 0 → 1 signed, with non-zero contract value preferred — by 2026-09-30.
- **12-month traction checkpoint** — ≥1 paying customer, ratified beachhead, working flagship, credible pipeline — by 2027-05-04.
- **Strategy review hygiene** — 100% of active strategies reviewed within their `review_cadence`, ongoing.
- **Founder-decision turnaround** — every founder ask recorded in `decisions/` within 24h of resolution, ongoing.

## Dependencies
This strategy is the parent of every other strategy in the company. It depends on the following sub-strategies being drafted, approved, and active:

- **Marketing Strategy** (CMO) — must execute initiatives #1 (beachhead market scan), #3 (POV publication + naming/brand stance), and support #4 (design-partner top-of-funnel). Path once published: `company/wiki/strategies/marketing-strategy.md`.
- **Technology Strategy** (CTO) — must execute initiative #2 (agent-comms-infrastructure flagship) under the capital-posture constraint, and underwrite the credibility claim of being agentic-native ourselves. Path once published: `company/wiki/strategies/technology-strategy.md`.

Both drafting actions remain open with the CMO and CTO (see `agents/ceo/wiki/delegations.md`); briefs were updated 2026-05-04 to reflect v2.

## Open Questions
**None directional.** The seven v1 open questions to the founder were answered on 2026-05-04 (see `agents/ceo/raw/founder-answers-2026-05-04.md`).

Remaining unknowns are **operational, not directional**, and are owned by the executing functions:

- *Which* beachhead function — owned by CMO market scan (initiative #1).
- *What* company name and brand stance — owned by CMO + Creative (initiative #3).
- *What* price points within the hybrid model — owned by CEO at first design-partner deal (initiative #4).
- *How* lean the flagship can be built — owned by CTO build-vs-buy decisions (initiative #2).

These will be resolved in execution and recorded as decisions when material.

## Review History
Append-only. Newest at top.

### 2026-05-08 — CEO (v3 — in-place amendment: Initiative #2 wording + POV-output KPI text)
In-place amendment, no version bump. Two pieces of canonical text edited to keep the strategy truthful against current reality without re-deciding any directional commitment.

**Trigger.** Convergent inputs landed 2026-05-08 from the technology-strategy v2 review and the marketing-strategy v3 review:
- The [bridge-slack-integration-paused decision](../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md) (founder, 2026-05-08) made Initiative #2's "first cut by 2026-07-01" wording stale. CTO's v2 review surfaced this explicitly as a date-coherence ask.
- Marketing v3 (CMO, in-review on 2026-05-08, approved and promoted same day) shrank the editorial spine from 8 to 7 pieces and exposed a temporal inconsistency in the company-strategy KPI text — `0 → 8 by 2026-08-01` was never achievable at weekly cadence; only W28–W31 (4 issues) are publishable by 2026-08-01.

**Changes (mirrored on canonical):**
- Initiative #2 wording: was "Build the agent-comms-infrastructure flagship — first cut by 2026-07-01." Now "Ship the technology platform that makes the company demonstrably agentic-native — Logbook web presence live by 2026-06-15; bridge flagship paused, resumable on founder direction." Restructured as Track A (near-term Logbook web + email/newsletter, P0) and Track B (paused bridge with five architectural decisions intact and ~230 tests passing).
- KPI text: `Public POV output — 0 → 8 published pieces under a named brand by 2026-08-01` becomes `Public POV output — 0 → 7 published pieces under the Logbook letterhead by 2026-08-19; ≥4 by 2026-08-01 (launch milestone)`.

**Version handling: in-place. No bump.** v3 stays. Substantive content of v3 (Capital Posture, Initiatives #1, #3, #4, #5; full KPI list; Dependencies; Open Questions) unchanged. Wedge, beachhead, traction clock, capital posture all untouched. v4 over a date wording and a count line would over-format the call; same precedent as the 2026-05-05 voice-rejection-rate KPI calibration on marketing v2 canonical. `last_amended: 2026-05-08` added to frontmatter on both canonical and source draft.

**No new founder asks from this amendment.** The reframings are downstream of two already-founder-ratified decisions; the in-place amendment is fully within CEO authority.

**Published 2026-05-08 — amendment landed on canonical at [`company/wiki/strategies/company-strategy.md`](../../../../company/wiki/strategies/company-strategy.md).**

### 2026-05-04 — CEO (v3 — Capital Posture amendment, Claude Code carve-out)
Founder answered queue item #6 on 2026-05-04 with: "we can spend what we need to on claude code, the cto should start programming." Two-line amendment:
- Added a Claude Code carve-out paragraph to the Capital Posture section. Carve-out scoped explicitly to Claude Code — every other spend category remains bound.
- Recorded as cross-cutting decision [`company/wiki/decisions/2026-05-04-claude-code-spend-uncapped.md`](../../../../company/wiki/decisions/2026-05-04-claude-code-spend-uncapped.md) with `decided_by: founder`.

No other changes — initiatives, KPIs, dependencies, and Open Questions are unchanged from v2. The CTO is authorized to begin code work via [`agents/cto/wiki/actions/0003-begin-bridge-implementation.md`](../../../cto/wiki/actions/0003-begin-bridge-implementation.md).

**Published 2026-05-04 — v3 promoted to canonical at [`company/wiki/strategies/company-strategy.md`](../../../../company/wiki/strategies/company-strategy.md).**

### 2026-05-04 — CEO (v2 update from founder answers)
Founder answered all seven v1 open questions on 2026-05-04. Updated v1 → v2:
- Locked the target market to mid-market SaaS in North Star and throughout.
- Replaced the "TBD beachhead" framing: the beachhead function is now the **output** of the CMO's market scan (initiative #1), not a CEO guess. Renamed initiative #1 from "sharpen the wedge" to "run the beachhead market scan."
- Added a top-level **Capital Posture** section: self-funded + revenue-funded, no external capital, design partners pay where possible, minimize spend before revenue. This is now a binding constraint on every initiative.
- Reframed initiative #4: design partner at the lowest defensible **paid** price, zero-fee as fallback only.
- Added 12-month traction clock with a 2027-05-04 checkpoint and accompanying KPI.
- Added "Spend discipline" KPI tied to founder-approval gating on external spend.
- Reframed initiative #3 to bundle the company-name + brand-stance work (CMO with Creative) into the POV-channel launch.
- Shrunk the "Open Questions to Founder" section: directional questions are closed; remaining unknowns are operational and owned by executing functions.
- Founder-time availability is "as needed" — escalations continue to surface continuously, no batching.

### 2026-05-04 — CEO (self-review, v1)
Drafted v1 from founder vision. Iterated once: tightened the wedge from "enterprises × every function" to a forced beachhead choice; made every initiative falsifiable with a date and a kill-criterion; surfaced 7 explicit open questions rather than papering over them. Status moved from draft to approved on this same day, then promoted to canonical. Acknowledged in the strategy itself that v2 will likely revise hard once founder answers the open questions and the first customer conversations land.

## Publication History
_(lives on the canonical version)_
