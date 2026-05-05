---
type: project
title: Beachhead Market Scan — Recommendation Memo
status: in-review
lead: marketing-analyst
meetings_count: 0
created: 2026-05-04
updated: 2026-05-04
tags: [beachhead, market-scan, memo]
---

# Beachhead Market Scan — Recommendation Memo

**For:** CMO (review, then memo composition for CEO).
**From:** Marketing Analyst.
**Date:** 2026-05-04.
**Companion:** [Scoring worksheet](worksheet.md). [Action 0001](../../actions/0001-beachhead-market-scan.md). [Marketing Strategy Initiative #1](../../../../../company/wiki/strategies/marketing-strategy.md).

## Recommendation
**Internal knowledge work** is the beachhead. The buyer is the **Head of Operations or Chief of Staff at a mid-market SaaS company in the $10M–$200M ARR band**. We sell against the **"nobody can find the right answer fast enough, and the cost is invisible"** pain shape, with the wedge that we are the only vendor whose entire operation is itself an internal-knowledge agentic system that we publish from.

Score margin: **the rubric did not produce a clean total-margin winner.** CS leads on raw total (21 vs. IK 19, a 2-point gap, which is below the 3-point defendability threshold). IK wins the locked tiebreaker — criterion 4, credibility-wedge defensibility — by a 3-point margin (IK 5 vs. CS 2), which clears the ≥2-on-C4 leg of the defendability rule. **IK is defended on the criterion-4 lane, not on the total-margin lane.** Full reasoning is in the worksheet's [Defendability Check](worksheet.md#defendability-check) section; the honest version is named explicitly there and again under "Why the runner-up loses" below.

## The five required narrative questions

### (a) Why this function?
Three converging reasons.

First, **C4 is the only criterion on which our company has any real moat**, and the strategy explicitly names it the tiebreaker for that reason. Every other criterion measures a market we share with the entire LLM-wrapper-startup field. Pain (C1), buyer AI-readiness (C2), 90-day deliverability (C3), monetization shape (C5) — Klarna, Decagon, Sierra, Glean, Clay, Numeric all see the same signals we do. Only C4 — does our lived operational reality map onto this function — is something a competitor cannot fake. IK scores 5 on C4. CS scores 2.

Second, **we genuinely run this function with agents already.** Every wiki page in this repository, every escalation log, every decision record, every meeting note is an internal-knowledge artifact, generated and operated on by agents. The CTO flagship is fundamentally agent-comms-and-knowledge infrastructure. When we publish about how the agentic company runs itself, we are publishing about an internal-knowledge function. That is not a metaphor. It is the repository on disk.

Third, **IK has the best 90-day deliverability of any candidate** (C3 = 5). Confluence/Notion/Google Drive APIs are clean. The canonical agent shape (RAG over corporate docs + Slack chat surface) is the single most-documented architecture in the public literature. Human-escalation surface is shallow. We could plausibly ship a v1 inside 30 days, never mind 90 — which is exactly the thing we need to be true to convert a design partner inside the company-strategy 2026-09-30 window.

These three combine: we win on the only defensible criterion (C4), we win on the criterion that gates whether a paid pilot is even feasible in the timeline (C3), and the function is one we are already running, which means our editorial spine has material to publish from on day one.

### (b) Who specifically buys it?
**Head of Operations or Chief of Staff**, at a mid-market SaaS company in the **$10M–$200M ARR band**, North America.

Concretely: the person who owns "how does this company actually function." Title varies — "Head of Ops," "Chief of Staff to the CEO," "VP Operations," "Director of Business Operations." At the $10M–$50M sub-band this is often a Chief of Staff (single-threaded on internal hygiene, reporting to the CEO). At the $50M–$200M sub-band this is more often a Head of Ops or VP Operations with a small team and a portfolio that includes internal tooling, knowledge, and cross-functional process.

The sharpest-pain version of this buyer has these markers: company has grown headcount >2x in 24 months, has migrated from one knowledge stack to another in the last 18 months (Notion → Confluence, or vice versa, or "we have both and it's a mess"), and the buyer has personally answered the same internal question more than three times in a quarter. They are personally AI-literate (uses Claude or ChatGPT daily) but they do not have an "AI budget line" of their own — they fund knowledge work out of an Operations or general-productivity budget.

Caveat from C2: this buyer's procurement is fast for $20-per-seat self-serve tools and slower for project-shaped engagements. Our offering will be a project-shaped engagement, so we should expect 6–10 week procurement cycles, which is consistent with the 2026-09-30 design-partner timeline if we start outbound the week beachhead ratifies (~2026-06-15).

### (c) What specific pain shape do we sell against?
**"The cost of not-finding is invisible, but every senior person in this company is paying it every day."**

The pitch is not "search is bad" or "your wiki is messy." Both are true and both have been said by every IK vendor since 2018. The pitch is:

- The Chief of Staff or Head of Ops *knows* internal knowledge is broken, but it has never had a forcing function.
- Headcount growth, tool migrations, and post-Notion-AI / post-Glean expectations have changed the math: senior employees now expect to ask in natural language and get an answer, and they treat "I had to ask three people" as a tax that should not exist.
- The buyer cannot directly measure the cost — there is no ticket, no SLA, no missed-deal — but they can tell you the names of the five most-asked people in the company, and they can tell you those people's calendars are wall-to-wall with Slack DMs that are 80% answers to questions the wiki should already answer.
- An agent that owns "answer the question, route it correctly when you can't, and tell me what the wiki is missing" turns this from invisible cost into a continuously-shrinking backlog.

Why this pain shape and not the louder ones: support has a louder pain (C1 = 5) but the buyer is in a price war with Klarna's headline number and a dozen well-funded startups. RevOps has a complicated pain but every RevOps deployment is bespoke (C3 = 2). Finance has a budgeted pain but the procurement and integration tax kills the 90-day clock (C2 = 2, C3 = 2). IK has the pain that is real, ambient, and uncontested — and that is the pain where our wedge ("we run this internally and we publish from it") lands without translation.

### (d) Why does the runner-up lose?
**Customer support ops** is the runner-up. CS leads the worksheet on raw total (21 vs. 19) and wins three of five criteria (C1, C2, C5) decisively. Picking IK over CS is not a trivial call and the memo should say so explicitly: we are leaving the function with the loudest pain signal on the table.

CS loses for two coupled reasons.

First, **CS scores 2 on the locked tiebreaker (C4) and IK scores 5.** That is the biggest single-criterion gap in the entire worksheet, and the rubric — locked before scoring, by the CMO who wrote the strategy — names C4 as the tiebreaker because it is the only criterion on which we have any uncopyable advantage. A CS recommendation requires us to either rewrite the rubric or argue that C4 doesn't matter as much as the strategy says it does. Neither is acceptable.

Second, **the CS market is the LLM-wrapper-startup capital of 2024–2025.** Klarna, Decagon, Sierra, Ada, Forethought, Intercom Fin, Salesforce Service Cloud Einstein, plus a long tail of agent-assist vendors, all sell into the same Head of Support buyer. We can compete on technical execution but we cannot compete on the wedge — "we run an agentic support function and we publish from it" is false because we have no support function. Our marketing strategy explicitly bans content that "could equally have been written by an LLM-wrapper startup with a landing page." Picking CS puts every content piece we publish at risk of failing that voice gate by construction.

The honest version of "why CS loses" is this: **CS would be the right choice for a startup whose advantage is engineering speed and a sales motion. It is the wrong choice for a company whose advantage is being the case study.**

### (e) What would change our mind in 6 weeks?
This mirrors the kill criterion in marketing-strategy initiative #1 and company-strategy initiative #1.

**Hard kill criterion:** zero qualified inbound conversations from mid-market SaaS Heads of Ops or Chiefs of Staff after 6 weeks of targeted POV output published under the named brand. "Qualified" per the marketing-strategy rubric (mid-market SaaS by ARR, IK-function buyer, decision/influence authority, expressed concrete pain, open to paid design-partner conversation).

**Two soft kill criteria** that should also trigger replanning:
1. **Voice gate failure.** If ≥2 of the first 4 published pieces under the IK frame fail the voice-gate test ("could an LLM-wrapper startup write this?"), the function may be too generic and we replan.
2. **Outbound list quality collapse.** If, when MA builds the targeted-outbound list of ~50 mid-market SaaS Heads of Ops, the list converges on the same 5–10 companies a generic Glean/Sana sales rep is already chasing, we have not actually picked a defensible buyer.

If any of these fire by 2026-09-15 (aligned to company-strategy initiative #4), the CMO triggers a re-pick using the second-place candidate. Per this scan, that is **Customer support ops** — with the explicit understanding that picking CS on a re-pick means competing on technical execution rather than on wedge defensibility, and the marketing strategy needs adjustment to absorb that.

## Why the runner-up lost — the short version
Customer support ops scored higher on raw total (21 vs. 19) but lost the locked tiebreaker (criterion 4) by 3 points. The strategy locked C4 as the tiebreaker because credibility-wedge defensibility is the only criterion no competitor can copy from us. Picking the function with the louder market signal but the weaker wedge would mean entering a category dominated by well-funded vendors with the same product narrative — exactly the category the marketing strategy's voice gate is designed to keep us out of.

## What this commits us to
- **Persona lock.** Head of Ops / Chief of Staff at mid-market SaaS, $10M–$200M ARR. All POV-channel pieces, all outbound, all website copy speaks to this buyer.
- **Editorial spine becomes IK-shaped.** Spine piece #2 ("how we picked our function") gets populated with the IK story. Spine pieces #3 ("what broke this week") and #4 ("how an agent escalates") become natural fits because both surface from the agent-knowledge-and-comms infrastructure that is already our daily operation. Spine piece #5 ("first thing we got wrong about agent communication") is co-bylined with the CTO and is essentially an IK story by another name.
- **Outbound list scope.** The ~50-account list MA builds for company-strategy initiative #4 is pruned to mid-market SaaS where the Head of Ops or CoS is named and reachable. We do not chase support buyers, RevOps buyers, finance buyers, or eng-ops buyers in outbound, even if we encounter them as inbound.
- **Design-partner pitch shape.** A 90-day pilot deploying an internal-knowledge agent on the partner's existing stack (Confluence/Notion/Google Drive + Slack), with a managed-evaluation harness and a transparent "what the wiki is missing" report. Our case-study right-of-publication (sanitized per the CMO–CTO protocol opening 2026-06-15) is part of the deal.
- **CTO-flagship coupling.** The flagship is already an internal-knowledge-and-comms system. Aligning the beachhead with what we are already building means CTO and marketing co-publish from the same artifact stream rather than the CTO building one thing and the CMO marketing a different thing.

## What this forecloses (be honest)
- **We do not pursue CS as the beachhead.** We do not chase the Klarna-shaped opportunity even though it is the loudest pain signal in mid-market SaaS. If CS turns out to be the right market, we will know inside the 6-week kill window and we will replan.
- **We do not pursue RevOps, finance, or eng-ops as the beachhead.** Same logic. We can write about adjacent topics if they intersect with IK (e.g., "the RevOps team's most-asked questions in our partner's wiki"), but we do not position against RevOps, finance, or eng-ops buyers.
- **We do not pretend the rubric produced a clean winner.** The defendability calculation in the worksheet is honest: CS leads on raw total by 2 points, which is below the 3-point threshold. The IK recommendation rests on the locked tiebreaker (C4), which is exactly what the tiebreaker is for, but it is analyst judgment on top of a near-tie, not a runaway numerical victory. The CMO and CEO should know that going in. If either reads the defendability rule differently than we did, we declare a CS/IK tie and propose a tiebreaker mechanism (CMO voice-gate judgment is our suggested fallback).
- **We accept that the strongest single piece of evidence (IK C4 = 5) is self-referential.** "We are picking the function we already operate, partly because we already operate it." That is the wedge working as designed, but it is by-construction and not coincidence, and a skeptical reviewer should be told this rather than left to find it.

## Open questions for CMO
Carried from the worksheet:
1. Do you accept the "criterion 4 as leader-selector when total margin <3" reading of the defendability rule? If not, the alternative is to declare a CS/IK tie and recommend a tiebreaker mechanism.
2. Is the IK score for C4 self-justifying enough to flag explicitly to the CEO in your final memo? Recommend yes — it pre-empts the obvious reviewer pushback.
3. Does the memo to CEO need to absorb the CS pain trade-off explicitly? Recommend yes — same reason.
4. One paid-spend ask surfaced: paid LinkedIn Talent Insights would tighten C1 hiring-velocity scores. Worth raising to CEO/founder, or accept current confidence and move on?
