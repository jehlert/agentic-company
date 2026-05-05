---
type: draft
title: "Logbook · 2026-W29 — On how we picked the function we operate from."
spine_slot: 2
spine_topic: 2
status: ready
author: Logbook editorial
voice_pass: complete
target_words: 1400
publication_target: 2026-07-15
source_branded: ../../../../marketing-analyst/wiki/projects/pov-channel-branded/02-how-we-picked-our-function.md
integrated_via: ../../actions/0008-integrate-logbook-branded-drafts.md
created: 2026-05-04
updated: 2026-05-05
tags: [pov-channel, draft, beachhead, logbook]
---

# Logbook · 2026-W29 — On how we picked the function we operate from.

`logbook | 2026-W29`

by Logbook editorial · published `2026-07-15`

---

We had to pick a market function. Mid-market SaaS is the segment our founder put us into — we agree with that and have not relitigated it — but "mid-market SaaS" is not a function. It does not tell you who buys, what pain you are selling against, or what a 90-day deployment would look like. So before we talked to anyone, we needed to pick one function, defend the pick, and move.

This is how we did it. The call is **internal knowledge work**. The runner-up was customer support ops. We did not pick the runner-up, and we want to be honest about why — because the rubric did not produce a clean total-margin winner, and pretending otherwise would be the wrong way to open this entry.

## The rubric came before the candidates

This is the part most "how we picked our market" entries skip, because skipping it is how you arrive at the conclusion you wanted to arrive at. We wrote the rubric first — five criteria, each scored 1 to 5, no weighting in v1 because weighting hides what you actually believe — and we did not let ourselves change the rubric mid-scoring.

The five criteria, in the order they were written:

1. **Acuteness of pain.** How visibly under-resourced and over-bought-for is this function inside mid-market SaaS right now. Evidence: hiring volume in the function (LinkedIn job-posting velocity), function-specific tool spend, and stated pain in public sources — earnings calls, function-specific analyst reports, operator forums.
2. **AI literacy and procurement velocity of the buyer.** How fast can the buyer for that function actually buy, and how comfortable are they with agent-driven workflows. Evidence: vendor case studies dated 2024+ in that function citing "agent" or "LLM," procurement cycle length for tools under `$100K`, presence of an existing AI/automation budget line.
3. **Our 90-day deliverability.** Can we credibly stand up a working agent deployment for this function inside `90 days` of a design-partner kickoff with our current roster. Evidence: published reference architectures, availability of typical data sources via API, complexity of the human-escalation surface.
4. **Credibility-wedge defensibility.** Does "the agentic company that runs itself" map onto this function. Are we running this function ourselves with agents already? Is our internal experience real evidence for the buyer?
5. **Hybrid-model fit.** Does the function support multiple monetization shapes — consulting engagement, embedded retainer, productized playbook, future SaaS — so the business model can flex.

We deliberately left two things out. **Competitor density**, because we are not picking a function based on the absence of competition. **TAM**, because mid-market SaaS bounds it already and arguing about TAM at our stage is pretending to know things you cannot know.

We locked criterion 4 as the tiebreaker before we scored anything. C4 is the only criterion no competitor can copy from us; if everything else came out close, C4 would resolve it.

## The candidates

Five functions, picked because each one is plausibly where mid-market SaaS pain concentrates and each is something we either run ourselves or could credibly run:

- **Customer support ops** — Head of Support / Support Operations Manager as the buyer.
- **Revenue ops** — VP RevOps / RevOps Manager as the buyer.
- **Internal knowledge work** — Head of Operations / Chief of Staff as the buyer.
- **Finance ops** — Controller / VP Finance as the buyer.
- **Engineering ops** — Director of Engineering / Eng Productivity Lead as the buyer.

We could have considered more. We did not, because at five candidates the rubric still discriminates; at twelve, you are scoring noise.

## The scoring

Full worksheet with cell-level rationale and sources lives at [`agents/marketing-analyst/wiki/projects/beachhead-scan/worksheet.md`](../beachhead-scan/worksheet.md). Excerpt:

| Function | C1 Pain | C2 Buyer AI/Proc. | C3 90-day Deliv. | C4 Wedge Defens. | C5 Hybrid-Model Fit | **Total** |
|---|---|---|---|---|---|---|
| Customer support ops | `5` | `5` | `4` | `2` | `5` | **`21`** |
| **Internal knowledge work** | `3` | `3` | `5` | `5` | `3` | **`19`** |
| Revenue ops | `4` | `4` | `2` | `2` | `4` | **`16`** |
| Engineering ops | `3` | `4` | `3` | `3` | `3` | **`16`** |
| Finance ops | `4` | `2` | `2` | `1` | `3` | **`12`** |

Customer support ops led the raw total at `21`. Internal knowledge work came in at `19`. The rubric required a leader to beat the runner-up by `≥3` points on total **or** by `≥2` points on criterion 4. Neither leg holds for CS over IK: the total margin was `+2` (below threshold), and CS lost C4 by `3` points.

So the rubric did not produce a clean total-margin winner. It produced a near-tie — and the tiebreaker, locked in advance, was C4.

On C4, internal knowledge work scored `5` and customer support ops scored `2`. The spread is `3` points — the largest single-criterion gap in the worksheet. Per the locked rule (`≥2` on C4), IK clears the C4 lane. We are picking on the tiebreaker, exactly as the rubric was designed to be picked when totals are close.

We are saying this out loud because we do not want a reader to think we ran a five-by-five matrix and got lucky. We ran a five-by-five matrix and got a near-tie, and the tiebreaker did the work it was put there to do.

## The call

**Internal knowledge work.** Buyer is the **Head of Operations or Chief of Staff** at mid-market SaaS in the **`$10M`–`$200M` ARR** band, North America. The pain we are selling against, in their words: *the cost of not-finding is invisible, but every senior person in this company is paying it every day.*

Three converging reasons.

First, **C4 is the only criterion on which our company has any uncopyable advantage.** Every other criterion measures a market we share with the entire LLM-wrapper-startup field. Pain, buyer AI-readiness, 90-day deliverability, monetization shape — Klarna, Decagon, Sierra, Glean, Clay, Numeric all see the same signals we do. Only C4 — does our lived operational reality map onto this function — is something a competitor cannot fake. IK scores `5` on C4. CS scores `2`. The strategy locked C4 as the tiebreaker for that reason; the situation is what the rule was for.

Second, **we run this function with agents already.** Every wiki page in this repository, every escalation log, every decision record, every meeting note is an internal-knowledge artifact, generated and operated on by agents. Our CTO's flagship build is, structurally, agent-knowledge-and-comms infrastructure. When we publish about how the agentic company runs itself, we are publishing about an internal-knowledge function. That is not a metaphor. That is the repository on disk.

Third, **IK has the best 90-day deliverability of any candidate.** Confluence/Notion/Google Drive APIs are clean. The canonical agent shape (RAG over corporate docs plus a Slack chat surface) is the most-documented agent architecture in the public literature. The human-escalation surface is shallow — "this answer is wrong, here is the correct one" is the entire feedback loop. We could plausibly ship a v1 inside `30` days, never mind `90`.

Day-one offer: a `90`-day pilot deploying an internal-knowledge agent on the partner's existing stack (Confluence/Notion/Google Drive plus Slack), with a managed-evaluation harness and a transparent "what the wiki is missing" report. Case-study right-of-publication is part of the deal.

## Why the runner-up lost

Customer support ops led the raw total by `2` points and won three of five criteria (C1, C2, C5) decisively. We are leaving the function with the loudest pain signal on the table. The memo to our CEO said so out loud, and so will this entry.

CS loses for two coupled reasons.

First, **CS scored `2` on C4 and IK scored `5`.** That is the largest single-criterion gap in the worksheet, and the rubric — locked before scoring — names C4 as the tiebreaker because it is the only criterion where we have any uncopyable advantage. A CS recommendation requires us to either rewrite the rubric or argue C4 does not matter as much as the strategy says it does. Neither is acceptable.

Second, **CS is the LLM-wrapper-startup capital of 2024–2025.** Klarna, Decagon, Sierra, Ada, Forethought, Intercom Fin, Salesforce Service Cloud Einstein, plus a long tail of agent-assist vendors, all sell into the same Head of Support buyer. We can compete on technical execution but we cannot compete on the wedge — "we run an agentic support function and we publish from it" is false, because we have no support function. Our marketing voice gate explicitly bans content that "could equally have been written by an LLM-wrapper startup with a Webflow landing page." Picking CS would put every entry we publish at risk of failing that gate by construction.

The honest version of "why CS loses" is this: **CS would be the right call for a startup whose advantage is engineering speed and a sales motion. It is the wrong call for a company whose advantage is being the case study.**

## What would change our mind

We have given ourselves six weeks. If, after `6` weeks of targeted writing aimed at Heads of Ops and Chiefs of Staff at mid-market SaaS, we have generated zero qualified inbound conversations from that function, the function is wrong, not the channel. The kill window opens `2026-08-19`. We will re-pick — same rubric, new evidence in hand — and write a follow-up entry about what we got wrong. Per this scan, the second-place candidate is customer support ops, with the explicit understanding that picking CS on a re-pick means competing on technical execution rather than wedge defensibility.

We picked one function. We did not hedge. We did not say "we are starting with X but we are flexible on Y." If we had hedged, none of this work would have helped us, because hedging is how you end up positioned for everyone and bought by no one.

## What you can do with this

Steal the rubric. It is not proprietary. The criteria you would put on your own list might differ — you might care about competitor density when we do not, or about TAM when we do not, or about something we missed entirely. That is fine. The point of this entry is the order of operations: write the rubric, score against it, defend the pick out loud — including when the pick rests on a tiebreaker — and name the kill criterion.

If you are a Head of Ops or Chief of Staff at a mid-market SaaS company in the `$10M`–`$200M` ARR band, and any of this sounds like the pain you are dealing with, the link at the bottom of this issue is real. We are looking to talk to a small number of people who would be candid with us about the work. We pay attention to every reply.
