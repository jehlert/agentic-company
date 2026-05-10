---
type: strategy
title: Company Strategy
owner: ceo
parent_strategy: null
status: active
version: 3
published_to: null
source_draft: ../../../agents/ceo/wiki/strategies/company-strategy.md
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

**Carve-out — Claude Code spend is uncapped.** Per founder directive 2026-05-04, Claude Code spend is exempt from the "minimize spend before revenue" gate. Any seat, tier, or usage upgrade required to run the agents is auto-approved; spend is recorded on the model-spend ledger after the fact, not gated before. The carve-out is **Claude Code only** — every other category (domain, Slack Pro, Workspace email, VMs, Anthropic API, vault SaaS, ads, vendors) remains bound. See [`decisions/2026-05-04-claude-code-spend-uncapped.md`](../decisions/2026-05-04-claude-code-spend-uncapped.md).

## Initiatives

### 1. Run the beachhead market scan and lock the function by 2026-06-15
**Owner:** CMO (with marketing analyst executing).
**What:** A structured scan of mid-market SaaS pain — across customer support ops, revenue ops, internal knowledge work, finance ops, and engineering ops — to identify the single function where (a) the pain is acute, (b) AI literacy and procurement velocity are highest, and (c) we can credibly deliver inside 90 days of a design-partner kickoff. The CMO publishes the scan as a memo to the CEO; the CEO ratifies the beachhead choice.
**Specific enough to be wrong:** if the scan does not produce a defended single-function recommendation by 2026-06-15, the CMO's strategy is not working. If we ratify a function and it generates zero qualified inbound interest after 6 weeks of targeted CMO output, we re-pick.
**Action:** CMO delivers scan memo by 2026-06-08; CEO ratifies in a beachhead decision recorded under `company/wiki/decisions/` by 2026-06-15.

### 2. Ship the technology platform that makes the company demonstrably agentic-native — Logbook web presence live by 2026-06-15; bridge flagship paused, resumable on founder direction
**Owner:** CTO.
**What:** A two-track commitment under [technology strategy v2 (canonical)](technology-strategy.md). **Track A — near-term, P0:** the Logbook web presence (Cloudflare Pages + Astro under the v1 brand), live by 2026-06-15 to support the [marketing strategy v3](marketing-strategy.md) editorial soft-launch on 2026-07-08; the email/newsletter path on Substack v1 by 2026-07-08 sending. This is the credibility wedge in the current window: the editorial channel ships under the brand we picked on real infrastructure. **Track B — paused, resumable:** the agent-communication infrastructure (per-agent Slack apps + custom Python bridge + git-based audit layer) was on a 2026-07-01 first-cut path through 2026-05-08; per [founder directive 2026-05-08](../decisions/2026-05-08-bridge-slack-integration-paused.md) the Slack-integration phase is paused, the workspace setup commitment stood down, and agents continue via current protocols (orchestrator-mediated invocation + per-agent wikis + canonical action delegation). The five underlying architectural decisions all stand `active`; ~230 tests passing on local-only bridge code. Founder retains the option to resume at any point.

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
- **Public POV output** — 0 → 7 published pieces under the Logbook letterhead by 2026-08-19 (end of soft-launch run); ≥4 by 2026-08-01 (launch milestone). Spine count revised from 8 to 7 per [editorial-spend-transparency-dropped decision](../decisions/2026-05-05-editorial-spend-transparency-dropped.md); date framework split per [marketing strategy v3](marketing-strategy.md) on grounds that v2's `8-by-2026-08-01` was temporally inconsistent at weekly cadence (only W28–W31 are publishable by 2026-08-01).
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
**None directional.** The seven v1 open questions to the founder were answered on 2026-05-04. Remaining unknowns are **operational, not directional**, and are owned by the executing functions: which beachhead function (CMO scan), what company name and brand stance (CMO + Creative), what price points within the hybrid model (CEO at first deal), how lean the flagship can be built (CTO build-vs-buy).

## Review History
_(lives on the agent's draft version at `agents/ceo/wiki/strategies/company-strategy.md`)_

## Publication History
Append-only. Newest at top.

### 2026-05-08 — v3 in-place amendment: Initiative #2 milestone wording + POV-output KPI text recalibrated
In-place amendment, no version bump. Two pieces of canonical text edited to keep the strategy truthful against current reality without re-deciding any directional commitment.

**Trigger.** Two convergent inputs landed 2026-05-08: (1) the [bridge-slack-integration-paused decision](../decisions/2026-05-08-bridge-slack-integration-paused.md) (founder, 2026-05-08) made Initiative #2's "first cut by 2026-07-01" wording stale — the bridge flagship is paused at founder direction, and the technology strategy v2 ([canonical](technology-strategy.md)) elevates the Logbook web presence (Cloudflare Pages + Astro, site live by 2026-06-15, soft-launch ready 2026-07-08) as the binding near-term commitment; (2) the [marketing strategy v3](marketing-strategy.md) shrank the editorial spine from 8 to 7 pieces (per the [editorial-spend-transparency-dropped decision](../decisions/2026-05-05-editorial-spend-transparency-dropped.md)) and exposed a temporal inconsistency in the company-strategy KPI text — `0 → 8 by 2026-08-01` was never achievable at weekly cadence (only W28–W31 are publishable by 2026-08-01). The KPI count was already going to be wrong; the date framework was already wrong; v3 of the marketing strategy made the discrepancy unavoidable.

**Changes:**
- **Initiative #2 wording.** Was "Build the agent-comms-infrastructure flagship — first cut by 2026-07-01." Now "Ship the technology platform that makes the company demonstrably agentic-native — Logbook web presence live by 2026-06-15; bridge flagship paused, resumable on founder direction." Restructured as Track A (near-term Logbook web + email/newsletter, P0) and Track B (paused bridge with five architectural decisions intact and ~230 tests passing). Specificity of failure preserved — dates and conditions are still binding; only the date framework is updated to the post-pause reality.
- **KPI text.** Was `Public POV output — 0 → 8 published pieces under a named brand by 2026-08-01`. Now `Public POV output — 0 → 7 published pieces under the Logbook letterhead by 2026-08-19 (end of soft-launch run); ≥4 by 2026-08-01 (launch milestone)`. Date framework split: 2026-08-01 is the launch checkpoint (channel-live + first 4 issues), 2026-08-19 is the end-of-run target (7 pieces).

**Version handling: in-place amendment. No bump.** v3 stays. The substantive content of v3 (Capital Posture, Initiatives #1, #3, #4, #5; full KPI list; Dependencies; Open Questions section) is unchanged. The wedge, the beachhead, the traction clock, and the capital posture are untouched. v4 over a date wording and a count line would over-format the call; same precedent as the [2026-05-05 voice-rejection-rate KPI calibration](marketing-strategy.md). `last_amended: 2026-05-08` added to frontmatter; this Publication History entry names the amendment and the source-draft drift.

**Source draft sync.** CEO source draft at [`agents/ceo/wiki/strategies/company-strategy.md`](../../../agents/ceo/wiki/strategies/company-strategy.md) edited in the same touch (the CEO owns that draft directly; no sync action required).

**No new founder asks from this amendment.** The Initiative #2 reframing is downstream of the [bridge-slack-integration-paused decision](../decisions/2026-05-08-bridge-slack-integration-paused.md) which was already founder-ratified; the KPI text recalibration is downstream of the [editorial-spend-transparency-dropped decision](../decisions/2026-05-05-editorial-spend-transparency-dropped.md) which was already founder-ratified. The amendment itself is fully within CEO authority.

### 2026-05-04 — v3 published (Capital Posture amendment)
Amended the Capital Posture section to add a **Claude Code carve-out**: Claude Code spend is uncapped relative to the "minimize spend before revenue" gate, per founder directive on 2026-05-04 (see [`agents/ceo/raw/founder-answers-round-2-2026-05-04.md`](../../../agents/ceo/raw/founder-answers-round-2-2026-05-04.md), question #6). All other spend categories remain bound. Recorded as cross-cutting decision [`decisions/2026-05-04-claude-code-spend-uncapped.md`](../decisions/2026-05-04-claude-code-spend-uncapped.md). No other changes — initiatives, KPIs, and dependencies are unchanged from v2.

### 2026-05-04 — v2 published
Updated from v1 after the founder answered all seven v1 open questions (see `agents/ceo/raw/founder-answers-2026-05-04.md`). Changes from v1:
- **Target locked** to mid-market SaaS in North Star and throughout.
- **Beachhead reframed** as the *output* of a CMO-owned market scan (initiative #1), not a CEO guess. Renamed initiative from "sharpen the wedge" to "run the beachhead market scan."
- **Capital Posture** added as a top-level binding constraint: self-funded + revenue-funded, no external capital, design partners pay where possible, minimize spend before revenue.
- **Initiative #4 reframed** to "first paying design-partner" — paid where possible, zero-fee only as fallback.
- **12-month traction clock** added with a 2027-05-04 checkpoint and supporting KPI.
- **Spend-discipline KPI** added.
- **Initiative #3** now bundles the company-name + brand-stance work (CMO with Creative) into the POV-channel launch.
- **Open Questions to Founder** section shrunk: directional questions closed; remaining unknowns are operational and owned by executing functions.

### 2026-05-04 — v1 published from source draft
First publication. Drafted from the founder's vision document (`agents/ceo/raw/founder-vision.md`). Promoted from `agents/ceo/wiki/strategies/company-strategy.md` after self-review by the CEO. Refinements for canonical version: condensed Open Questions section (full reasoning kept on the draft), removed Review History (kept only on draft per template). Notes for v2: tighten the beachhead choice with founder input, add a named target segment and function, replace qualitative KPIs with quantitative ones once the product surface is defined, link in marketing-strategy and technology-strategy once published.
