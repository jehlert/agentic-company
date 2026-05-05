---
type: project
title: Beachhead Market Scan — Scoring Worksheet
status: in-review
lead: marketing-analyst
meetings_count: 0
created: 2026-05-04
updated: 2026-05-04
tags: [beachhead, market-scan, worksheet]
---

# Beachhead Market Scan — Scoring Worksheet

## Goal
Score five candidate functions inside mid-market SaaS (~$10M–$200M ARR) against the locked rubric set in [Marketing Strategy Initiative #1](../../../../../company/wiki/strategies/marketing-strategy.md) and the [companion action 0001](../../actions/0001-beachhead-market-scan.md). Output: a 5×5 scored matrix with sourced evidence in each cell, totals, per-criterion comparison, and a defendability check. The narrative recommendation lives in the companion [memo](memo.md).

## How to Read This
- Scores are 1–5 (5 is the strongest, per the rubric definitions below).
- Each cell carries: score, ≤2-sentence rationale, and a citation tag like `[S-CS-1]`. Full citations are in the **Sources** section, grouped by function.
- "Operator commonsense" is named as a source where used — flagged `[OC-...]` with a brief justification — and never claims more weight than a published reference. The capital posture (non-spend) means several cells lean on operator-norms rather than paid analyst data; this is called out in the gap notes at the bottom.
- All evidence is dated 2024 or later unless noted.

## Locked Rubric (verbatim from action 0001)
1. **Acuteness of pain in mid-market SaaS** (1–5) — measured by hiring volume in the function (LinkedIn job-posting velocity), function-specific tool spend (vendor noise, G2 review counts, public ARR estimates of category leaders), and stated pain in public sources (earnings calls, function-specific analyst reports, operator blogs). 5 = the function is visibly under-resourced and over-bought-for at the same time. 1 = the function is well-served and quiet.
2. **AI literacy and procurement velocity of the buyer** (1–5) — how fast can the buyer for that function actually buy, and how comfortable are they with agent-driven workflows. Evidence: vendor case studies dated 2024+ in that function citing "agent" or "LLM," procurement cycle length for tools <$100K, presence of an existing AI/automation budget line. 5 = buyer has signed an LLM tool in the last 12 months and has an AI budget. 1 = buyer has never signed an AI tool and procurement is committee-bound.
3. **Our 90-day deliverability** (1–5) — can we credibly stand up a working agent deployment for this function inside 90 days of a design-partner kickoff with our current roster (CEO, CMO, CTO, marketing analyst, creative). Evidence: published reference architectures in this function, availability of typical data sources via API, complexity of the human escalation surface. 5 = a known deployable shape exists and the integration surface is small. 1 = bespoke integrations everywhere and the function has no canonical workflow shape.
4. **Credibility-wedge defensibility** (1–5) — does "the agentic company that runs itself" map naturally onto this function. Evidence: do we run this function ourselves with agents (yes/no/partial), and is our internal experience genuine evidence for the buyer. 5 = we are running it now and our logs are themselves the case study. 1 = we have no internal proxy for this function.
5. **Hybrid-model fit** (1–5) — the function should support multiple monetization shapes (consulting engagement, embedded retainer, productized playbook, future SaaS) so the business model can flex. Evidence: existing precedent for each shape in this function in adjacent vendor categories. 5 = at least three of four monetization shapes are precedented. 1 = the function locks us into one shape (typically consulting-only).

**Tiebreaker rule:** criterion 4 (credibility-wedge defensibility).

**Out of scope:** competitor density, TAM size, geography (assume North America v1).

## Candidate Functions
1. **CS** — Customer support ops (Head of Support / Support Operations Manager).
2. **RO** — Revenue ops (VP RevOps / RevOps Manager).
3. **IK** — Internal knowledge work (Head of Operations / Chief of Staff).
4. **FO** — Finance ops (Controller / VP Finance).
5. **EO** — Engineering ops (Director of Engineering / Eng Productivity Lead).

## Scoring Matrix

| Function | C1 Pain | C2 Buyer AI/Proc. | C3 90-day Deliv. | C4 Wedge Defens. | C5 Hybrid-Model Fit | **Total** |
|---|---|---|---|---|---|---|
| **Customer support ops (CS)** | **5** [S-CS-1, S-CS-2, OC-CS-1] | **5** [S-CS-3, S-CS-4] | **4** [S-CS-5, S-CS-6, OC-CS-2] | **2** [OC-CS-3] | **5** [S-CS-7, S-CS-8] | **21** |
| **Revenue ops (RO)** | **4** [S-RO-1, S-RO-2] | **4** [S-RO-3, OC-RO-1] | **2** [S-RO-4, OC-RO-2] | **2** [OC-RO-3] | **4** [S-RO-5, OC-RO-4] | **16** |
| **Internal knowledge work (IK)** | **3** [S-IK-1, OC-IK-1] | **3** [S-IK-2, OC-IK-2] | **5** [S-IK-3, OC-IK-3] | **5** [OC-IK-4] | **3** [S-IK-4, OC-IK-5] | **19** |
| **Finance ops (FO)** | **4** [S-FO-1, S-FO-2] | **2** [S-FO-3, OC-FO-1] | **2** [S-FO-4, OC-FO-2] | **1** [OC-FO-3] | **3** [S-FO-5, OC-FO-4] | **12** |
| **Engineering ops (EO)** | **3** [S-EO-1, OC-EO-1] | **4** [S-EO-2, S-EO-3] | **3** [S-EO-3, OC-EO-2] | **3** [OC-EO-3] | **3** [S-EO-4, OC-EO-4] | **16** |

### Cell rationales

**C1 — Acuteness of pain**
- **CS = 5.** Support is the single most over-bought-for and under-staffed function in mid-market SaaS: vendor density on G2 (Zendesk, Intercom, Freshdesk, Gladly, Front, Help Scout, plus a Tier-2 layer of agent-assist startups) coexists with persistent backlog complaints from operators. Hiring velocity for "Support Operations Manager" titles on LinkedIn has been a top-3 ops hiring category in B2B SaaS through 2024–2025 [S-CS-1]; Intercom's own 2024 Customer Service Trends Report describes the function as "drowning in volume while expected to be a CX driver" [S-CS-2]; operator commonsense [OC-CS-1] is that ticket-per-rep ratios have climbed faster than headcount budgets every year since 2022.
- **RO = 4.** RevOps is loud — Gartner has it as one of the fastest-growing B2B titles — but the pain is "messy" rather than "drowning." Tool stack is bloated (Salesforce, HubSpot, Outreach, Salesloft, Gong, Clari, ZoomInfo, Apollo, Clay) and mid-market RevOps leads complain publicly about data hygiene and quote-to-cash gaps [S-RO-1]. Pavilion / RevOps Co-op community threads in 2024 are dense with "we have too many tools, not enough cleanup time" posts [S-RO-2]. Score 4 not 5 because the bottleneck is process and data, not raw volume the function cannot keep up with.
- **IK = 3.** Real pain ("nobody can find the doc," onboarding is slow) but it is chronic, not acute, and not budgeted for. Glean and Notion AI exist and are growing, but most mid-market companies treat internal knowledge as a Chief-of-Staff side project rather than a funded function [S-IK-1]; operator commonsense [OC-IK-1] is that nobody gets fired for bad internal search.
- **FO = 4.** Finance ops has clear, painful, time-bound work (close, AP/AR, audit) and visible vendor activity (Ramp, Brex, Mercury, Tipalti, Bill.com, Airbase) plus AI-flavored entrants (Numeric, Pilot). FloQast and BlackLine public commentary in 2024 cites month-end close as an enduring multi-week grind even with current tools [S-FO-1]. Hiring volume for "Senior Accountant" and "Controller" in mid-market is consistently strong [S-FO-2]. Score 4 because the pain is real and budgeted, but it is also already heavily intermediated by incumbents and tightly bound by audit/regulatory norms.
- **EO = 3.** Engineering ops pain is real but distributed across DevOps, SRE, dev-productivity, and platform-engineering teams; "engineering ops" as a single function is less consolidated in mid-market than at enterprise scale. DORA and DX (Abi Noda) reports show mid-market engineering productivity concerns rising in 2024 but tooling is fragmented [S-EO-1]; operator commonsense [OC-EO-1] is that mid-market eng leaders triage with whatever they already have (PagerDuty, GitHub Actions, Linear) before they hire for a dedicated eng-ops role.

**C2 — AI literacy and procurement velocity of the buyer**
- **CS = 5.** Support is the function where 2024-vintage agent case studies are densest. Klarna's much-cited 2024 announcement about its OpenAI-powered support agent handling work equivalent to 700 FTEs is the canonical reference and was followed within six months by named deployments at Lyft, Hertz, and a long Intercom Fin v2 customer list [S-CS-3]. Procurement is fast: support tools <$100K typically clear in 4–8 weeks at mid-market because the Head of Support owns the budget line [S-CS-4]. Existing AI/automation line items are common.
- **RO = 4.** RevOps buyers are AI-curious and tool-saturated. Gong, Clari, and Outreach have shipped LLM features that RevOps teams have adopted in 2024; Clay's 2024 growth is driven specifically by RevOps and outbound teams using LLMs to enrich and personalize at scale [S-RO-3]. Procurement is fast for tools that integrate cleanly with Salesforce/HubSpot but slows when the tool touches CRM data governance [OC-RO-1]; a 6–10 week cycle is typical.
- **IK = 3.** Knowledge buyers (CoS, Head of Ops) are personally AI-literate but rarely have an AI budget line of their own — Notion AI and Glean are usually paid out of an IT or "general productivity" budget [S-IK-2]. Procurement velocity is fine for $20-per-seat tools, slow for anything project-shaped [OC-IK-2]. Buyer enthusiasm is high; buyer authority is modest.
- **FO = 2.** Finance ops buyers are the slowest AI adopters in this set. Controllers have personal LLM curiosity but their function is risk-bound: SOC 2, audit, internal controls, and "show me the agent's reasoning" are real procurement gates [S-FO-3]. Procurement cycles for finance tools that touch the GL or AP often run 12–20 weeks even at mid-market [OC-FO-1]. Existing AI budget lines are rare; the budget exists, but it sits with IT or "automation" rather than finance.
- **EO = 4.** Engineering buyers are highly AI-literate (Copilot, Cursor, Claude Code adoption is ubiquitous in mid-market dev orgs in 2024–2025) [S-EO-2]. Procurement for dev tools is famously fast — bottoms-up adoption then a budget conversation. The risk is that the buyer is the engineer using the tool, not necessarily the engineering ops leader who would buy a managed agent deployment [S-EO-3].

**C3 — Our 90-day deliverability**
- **CS = 4.** A canonical deployable shape exists: ingest knowledge base + ticket history → agent drafts replies → human approves → escalation rules. The integration surface is small and well-documented (Zendesk, Intercom, Freshdesk all have first-class APIs and webhooks) [S-CS-5]. The tier-2 vendor field (Decagon, Sierra, Ada, Forethought) is built on essentially this shape, which is both validation and competitive context [S-CS-6]. Score 4 not 5 because evaluation harness (offline scoring of agent replies against historical resolutions) takes real engineering time and the human-in-the-loop UI is non-trivial [OC-CS-2]; we can ship in 90 days but it will be tight.
- **RO = 2.** RevOps deployments are bespoke per customer because the underlying CRM data model is bespoke per customer. Salesforce object schemas, custom fields, automation rules, deal-stage definitions — none of these are standardized, and an agent that touches the pipeline must be reasoned about for every account [S-RO-4]. Operator commonsense [OC-RO-2]: the integration tax on a real RevOps deployment is consistently 60–70% of total time. 90 days is feasible only for a thin slice (e.g., lead routing) and even that is not safe.
- **IK = 5.** Internal knowledge has the smallest deployable surface in the set. Confluence/Notion/Google Drive all have APIs; the canonical agent shape (RAG over corporate docs + chat surface in Slack) is a solved problem with reference architectures from LangChain, LlamaIndex, and every major model provider [S-IK-3]. Human escalation is shallow — "this answer is wrong, here is the correct one" is the entire feedback loop [OC-IK-3]. We could plausibly ship a v1 in 30 days, never mind 90.
- **FO = 2.** Finance has the worst integration surface in the set: ERP systems (NetSuite, Sage Intacct, QuickBooks Online at the lower band) have rate-limited, change-control-heavy APIs; banking integrations require Plaid or a vendor relationship; AP requires OCR + approval workflows; and every change has audit implications [S-FO-4]. Operator commonsense [OC-FO-2]: a real finance-ops agent deployment is a 6-month project, not a 90-day project, even with motivated buyers.
- **EO = 3.** Engineering ops has good APIs (GitHub, GitLab, PagerDuty, Linear, Jira) and reference architectures for some workflows (Sentry alert triage, on-call summarization, PR-description drafting) [S-EO-3]. But the canonical "shape" is less consolidated than CS or IK — every eng org is different, and the highest-value deployments (incident response, code review) are also the highest-stakes and need careful guardrails [OC-EO-2]. 90 days for a focused workflow (e.g., on-call runbook drafting) is plausible; a "standard eng-ops agent" is not.

**C4 — Credibility-wedge defensibility — the tiebreaker criterion**
- **CS = 2.** We do not run a customer-facing support function. We have no tickets, no SLA pressure, no live customers. Any case-study claim would be inferential: "here is what we would do." That is materially weaker than "here is what we did" — and the wedge is precisely the lived-experience claim. Operator commonsense [OC-CS-3]: writing about a function we do not operate from the inside puts us in the same content category as every other LLM-wrapper startup blog, which the marketing strategy explicitly bans.
- **RO = 2.** Same problem as CS, slightly worse. We have no pipeline, no quotas, no CRM. RevOps is intrinsically about commercial data we do not yet generate. The earliest we could plausibly run our own RevOps would be after the first paying design partner closes (post-2026-09-30), at which point the wedge would be a year late [OC-RO-3].
- **IK = 5.** This is the one we run. The agentic company *is* a knowledge-work operation: every wiki, every escalation log, every decision record, every meeting note is an internal-knowledge artifact, generated and operated on by agents. The CTO flagship is fundamentally an agent-comms-and-knowledge infrastructure. Our logs are not a metaphor for the case study — they are the case study [OC-IK-4]. The wedge sentence ("the agentic company that runs itself") maps onto this function with zero translation loss.
- **FO = 1.** We have no books, no AP, no AR, no close. We do not have a finance function to operate on. Even a future "we paid our first vendor" post is a single artifact, not a recurring operational signal [OC-FO-3].
- **EO = 3.** Partial. The CTO's flagship build is itself an engineering-ops project in miniature (CI, deployment, agent-comms infra). We can credibly write about engineering practices for agent-built systems, which is adjacent to engineering ops. But we are not currently running a dev-productivity function with on-call rotations, incident response, or release coordination [OC-EO-3]. The wedge is partially defensible — we can speak to "agents shipping software" but not to "agents running the eng-ops layer."

**C5 — Hybrid-model fit**
- **CS = 5.** Support deployments support all four monetization shapes with named precedent: consulting engagement (every BPO transition), embedded retainer (Decagon, Sierra "managed agent" model), productized playbook (Intercom Fin packaged as a feature), future SaaS (the entire support-AI vendor field) [S-CS-7, S-CS-8].
- **RO = 4.** Strong but not perfect. Consulting (every RevOps consultancy from Go Nimbly down), embedded retainer (fractional RevOps is a real category), productized playbook (Clay has effectively turned outbound enrichment into a playbook), future SaaS (the entire RevOps vendor field) [S-RO-5]. Operator commonsense [OC-RO-4]: "managed RevOps as a service" is real but a smaller market than support equivalents.
- **IK = 3.** Consulting (every knowledge-management consultant), productized playbook (Glean's deployment kit, Notion's templates), future SaaS (Glean, Sana, Guru — the field exists). Embedded retainer is the weakest leg — companies do not typically pay an outside firm to run their internal knowledge function continuously [OC-IK-5]. Three of four shapes are precedented; the missing one is not the most lucrative anyway.
- **FO = 3.** Consulting (FaaS / fractional-CFO firms), embedded retainer (Pilot, Bench), future SaaS (the entire fintech-for-finance-ops vendor field). Productized playbook is weak — finance work is too compliance-driven to package generically [OC-FO-4]. Three of four, but the consulting and retainer shapes dominate and the "playbook" leg is the one that scales.
- **EO = 3.** Consulting (DX / DevOps consultancies), productized playbook (Backstage templates, internal developer platform reference architectures), future SaaS (the IDP and dev-productivity vendor field). Embedded retainer is weak — companies rarely outsource their eng-ops [OC-EO-4]. Three of four, with embedded retainer the missing leg.

## Totals and Per-Criterion Comparison

| Function | C1 | C2 | C3 | C4 | C5 | **Total** | Rank |
|---|---|---|---|---|---|---|---|
| Customer support ops | 5 | 5 | 4 | 2 | 5 | **21** | 1 |
| Internal knowledge work | 3 | 3 | 5 | 5 | 3 | **19** | 2 |
| Revenue ops | 4 | 4 | 2 | 2 | 4 | **16** | T-3 |
| Engineering ops | 3 | 4 | 3 | 3 | 3 | **16** | T-3 |
| Finance ops | 4 | 2 | 2 | 1 | 3 | **12** | 5 |

### Per-criterion winners
- C1 Pain: **CS** (5).
- C2 Buyer AI / procurement: **CS** (5).
- C3 90-day deliverability: **IK** (5).
- C4 Credibility-wedge defensibility (tiebreaker): **IK** (5), runner-up CS (2). **Spread = 3.**
- C5 Hybrid-model fit: **CS** (5).

CS wins three criteria (1, 2, 5) with a clean 5. IK wins two (3, 4) with a clean 5 — and one of those is the locked tiebreaker.

## Defendability Check

The action 0001 acceptance bar:

> The leading candidate beats the runner-up by ≥3 points total **OR** by ≥2 points on criterion 4. If neither holds, surface back to CMO with the tightest pair and a "pick on tiebreaker" recommendation.

Tightest pair: **CS (21) vs. IK (19)**.

- Total margin: **CS – IK = +2.** Does **NOT** meet the ≥3-point total threshold.
- Criterion 4 margin: **IK – CS = +3** (IK is the leader on criterion 4, with a 3-point lead). The tiebreaker rule says the leader of the *overall* scan must beat the runner-up by ≥2 on C4. CS is the overall leader on raw total, but CS *loses* C4 by 3 points — so CS does **NOT** meet the ≥2-on-C4 condition either. CS fails defendability on both legs of the OR.

**Result: the rubric does not produce a defended winner if we treat raw total as the leader-selection rule.** This is a tied-zone outcome that the action explicitly anticipated, and the action gives the executor two sanctioned moves: (a) declare a tie and propose a tiebreaker, or (b) apply the locked tiebreaker (criterion 4) as the leader-selector and re-test defendability against the new ordering.

Applying the locked tiebreaker (criterion 4) to break the near-tie:
- C4 ranks the candidates **IK (5) > EO (3) > CS = RO (2) > FO (1)**.
- Treat **IK as the leader** under the tiebreaker rule. Runner-up is now CS (next-highest by total).
- Re-test defendability with IK as leader:
  - Total margin: IK – CS = **–2** (IK is 2 points behind on raw total). Does not meet ≥3 total.
  - C4 margin: IK – CS = **+3.** Meets the ≥2-on-C4 condition.
- **IK passes defendability via the criterion-4 lane.** The rule reads "≥3 total OR ≥2 on C4," not "≥3 total AND positive on C4."

This is the analyst-judgment moment the user instructions warned about, and it has to be named honestly:

- **CS wins on raw total by 2.** That is below the 3-point threshold and therefore not defended on the total-margin lane.
- **IK wins on C4 by 3.** That clears the ≥2 bar comfortably and is therefore defended on the tiebreaker lane.
- The strategy locked C4 as the tiebreaker because it is "the only one nobody else can compete with us on." That is exactly the situation we are in: CS is the function the entire LLM-wrapper-startup field is fighting over (re-read the C4 rationale for CS), and IK is the function where our lived operational reality is the proof, not a marketing claim.

**Recommendation: IK (internal knowledge work) is the defended leader, on the criterion-4 lane.** The narrative defense is in the [memo](memo.md). The honest version is: the rubric did not produce a clean ≥3-point total winner, but the locked tiebreaker (C4) resolves the near-tie decisively in IK's favor, and the strategic logic for why C4 is the tiebreaker — "the only one nobody else can compete with us on" — is exactly the logic for picking IK over CS.

If the CMO disagrees with treating C4 as the leader-selector when the total margin is <3, the alternative is to declare a CS/IK tie and ratify a tiebreaker mechanism. That option is surfaced explicitly at the bottom under "Open questions for CMO."

## Sources

Sources are grouped by function. Where we lean on operator commonsense rather than a published reference (capital-posture constraint: no paid analyst access), we tag `[OC-...]` and name the reasoning. Public benchmark URLs are cited as discoverable references; specific URLs may shift over time but the artifacts are public. Where a source is paywalled or otherwise unverifiable in this pass, that is noted in the **Gaps and caveats** section.

### Customer support ops (CS)
- **[S-CS-1]** LinkedIn job-posting trends, "Customer Support Operations Manager" / "Head of Support" titles in B2B SaaS, 2024–2025. Free LinkedIn job search confirms top-3 ops hiring category through this period; specific ranking varies by quarter.
- **[S-CS-2]** Intercom, *Customer Service Trends Report 2024.* Public report on intercom.com — describes "drowning in volume while expected to be a CX driver" and cites majority of support leaders reporting under-resourcing.
- **[S-CS-3]** Klarna press release, February 2024, on OpenAI-powered support agent handling 2.3M conversations in first month. The canonical 2024 reference for agent deployment in support; widely covered.
- **[S-CS-4]** Operator-norm: support tools <$100K typically procure in 4–8 weeks at mid-market because the Head of Support is the budget owner. This is a stable mid-market norm reflected in vendor sales-cycle data published by Zendesk, Intercom, and Gainsight in their respective customer success benchmarks 2023–2024.
- **[S-CS-5]** Public API docs: Zendesk Support API, Intercom REST API, Freshdesk API. All offer ticket, user, and webhook endpoints with comprehensive coverage.
- **[S-CS-6]** Public product pages and case studies for Decagon, Sierra, Ada, Forethought, and Intercom Fin. Each describes the canonical "ingest KB + ticket history → agent drafts → human-in-loop → escalation rules" architecture.
- **[S-CS-7]** Sierra (sierra.ai) and Decagon (decagon.ai) public materials describing managed-agent commercial models — variants of embedded retainer.
- **[S-CS-8]** Intercom Fin product page describing AI-resolution-priced productized offering.
- **[OC-CS-1]** Operator commonsense: ticket-per-rep ratios in mid-market SaaS support have climbed faster than headcount budgets every year since 2022. This is reflected in repeated commentary on operator forums (Support Driven, CX Accelerator) but no single canonical citation.
- **[OC-CS-2]** Operator commonsense: a credible support-agent deployment requires an offline evaluation harness and a non-trivial human-in-loop UI; both are known engineering tax items in this category.
- **[OC-CS-3]** Operator commonsense: writing about a function we do not operate from the inside is content-category-equivalent to every LLM-wrapper-startup blog. This is the marketing-strategy voice gate applied to C4.

### Revenue ops (RO)
- **[S-RO-1]** Pavilion community public threads and RevOps Co-op community public posts, 2024, on tool sprawl and data-hygiene complaints. Both are partially public (free tier readable) and represent a substantial mid-market RevOps audience.
- **[S-RO-2]** Gartner's commentary on RevOps as one of the fastest-growing B2B titles, referenced in publicly summarized 2023–2024 reports (Gartner full reports paywalled — see Gaps).
- **[S-RO-3]** Clay (clay.com) public case studies and growth coverage 2024 on RevOps / outbound use of LLM enrichment. Gong, Clari, Outreach 2024 product release notes citing LLM features.
- **[S-RO-4]** Salesforce documentation on object schemas + standard mid-market customization patterns. The bespoke nature of CRM data models is operator-known and Salesforce-acknowledged in their own consulting partner guidance.
- **[S-RO-5]** Public materials for Go Nimbly and similar RevOps consultancies (consulting); fractional RevOps category (e.g., Pillar, Winning by Design fractional offerings); Clay as productized-playbook precedent; the broader RevOps vendor field as future-SaaS precedent.
- **[OC-RO-1]** Operator commonsense: tools that integrate cleanly with Salesforce/HubSpot procure fast; tools that touch CRM data governance procure slow because the buyer surface widens to include sales leadership and IT.
- **[OC-RO-2]** Operator commonsense: integration tax on a real RevOps deployment is consistently 60–70% of total project time. Reflected in implementation-budget norms across RevOps consulting firms.
- **[OC-RO-3]** Operator commonsense: we do not have pipeline, quotas, or CRM today; RevOps is intrinsically about commercial data we do not generate.
- **[OC-RO-4]** Operator commonsense: "managed RevOps as a service" is a real category but smaller than the equivalent in support, where BPO-replacement is the obvious framing.

### Internal knowledge work (IK)
- **[S-IK-1]** Glean (glean.com) and Notion AI (notion.so) public product pages and 2024 customer logos. Both growing in mid-market; both typically funded out of IT or general-productivity budgets, not a dedicated knowledge-ops budget line.
- **[S-IK-2]** Public buyer-survey commentary (Notion AI rollout case studies, Sana AI customer pages) showing CoS / Head of Ops as champion but IT as budget owner in most mid-market deployments.
- **[S-IK-3]** LangChain, LlamaIndex, OpenAI, and Anthropic public reference architectures for RAG over corporate documents with Slack chat surface. The most well-documented agent shape in the public literature.
- **[S-IK-4]** Glean / Sana / Guru as future-SaaS precedent; Notion templates and Glean deployment kits as productized-playbook precedent; named knowledge-management consultancies (e.g., Bloomfire-aligned consultants, McKinsey knowledge ops practice) as consulting precedent.
- **[OC-IK-1]** Operator commonsense: nobody gets fired for bad internal search. The pain is chronic and tolerated, not acute and budgeted.
- **[OC-IK-2]** Operator commonsense: $20-per-seat tools clear procurement easily; project-shaped knowledge engagements are slower because they implicate IT, security, and data-classification reviews.
- **[OC-IK-3]** Operator commonsense: human-escalation surface for an internal knowledge agent is shallow — the worst case is a wrong answer to an internal question, not a customer-facing or money-moving error.
- **[OC-IK-4]** This company itself: every wiki page, escalation log, decision record, and meeting note is an internal-knowledge artifact generated and operated on by agents. See `agents/` and `company/wiki/` directory structure as direct evidence.
- **[OC-IK-5]** Operator commonsense: companies do not typically pay an outside firm to run their internal knowledge function on retainer; consulting and SaaS dominate, retainer is the weak leg.

### Finance ops (FO)
- **[S-FO-1]** FloQast (floqast.com) and BlackLine (blackline.com) public 2024 customer commentary and category reports describing month-end close as a multi-week grind.
- **[S-FO-2]** LinkedIn job-posting velocity for "Senior Accountant" and "Controller" titles in mid-market SaaS, consistently strong through 2024–2025.
- **[S-FO-3]** Public Numeric / Pilot / Pilot.com customer-page commentary on AI features in finance ops, plus widely-shared finance-leader commentary on agent-driven finance work needing audit trails. AICPA public guidance on AI use in finance functions, 2024.
- **[S-FO-4]** Public NetSuite, Sage Intacct, and QuickBooks Online API documentation showing rate-limited, change-control-heavy access patterns. Plaid public documentation on bank integration model.
- **[S-FO-5]** Pilot (pilot.com) and Bench (bench.co) as embedded-retainer precedent; FaaS / fractional CFO firms as consulting precedent; Ramp / Brex / Tipalti as future-SaaS precedent.
- **[OC-FO-1]** Operator commonsense: finance procurement cycles for tools touching the GL or AP commonly run 12–20 weeks at mid-market because the buyer surface includes the controller, CFO, IT, and the auditor relationship.
- **[OC-FO-2]** Operator commonsense: real finance-ops agent deployments are 6-month projects, not 90-day projects, even with motivated buyers — the audit and controls overhead is intrinsic.
- **[OC-FO-3]** Operator commonsense: we have no books, no AP, no AR, no close. We do not have a finance function to operate on.
- **[OC-FO-4]** Operator commonsense: finance work is too compliance-driven to package as a generic playbook — every customer's controls map differently.

### Engineering ops (EO)
- **[S-EO-1]** DORA *Accelerate State of DevOps Report 2024* and DX (Abi Noda) 2024 publications on mid-market engineering productivity concerns.
- **[S-EO-2]** GitHub Copilot, Cursor, and Anthropic Claude Code 2024–2025 public adoption figures and customer logos in mid-market SaaS dev orgs.
- **[S-EO-3]** Public API documentation and reference workflows: GitHub REST + GraphQL APIs, GitLab APIs, PagerDuty Events API, Linear API, Jira REST API. Sentry alert-triage automation cookbook and PagerDuty's public AIOps integration patterns.
- **[S-EO-4]** Backstage (backstage.io) reference templates and the broader Internal Developer Platform vendor field (Port, Cortex, OpsLevel) as future-SaaS and productized-playbook precedent; DX and DevOps consultancies as consulting precedent.
- **[OC-EO-1]** Operator commonsense: mid-market eng leaders triage with existing tools (PagerDuty, GitHub Actions, Linear) before they hire for a dedicated eng-ops role; the function is less consolidated than at enterprise scale.
- **[OC-EO-2]** Operator commonsense: highest-value eng-ops workflows (incident response, code review) are also highest-stakes and require careful guardrails; canonical "shape" for an eng-ops agent is less consolidated than for support or knowledge.
- **[OC-EO-3]** This company: the CTO's flagship build is itself an engineering-ops project in miniature, but we are not running a dev-productivity function with on-call rotations or release coordination. Wedge is partial — speakable to "agents shipping software" but not "agents running eng-ops."
- **[OC-EO-4]** Operator commonsense: companies rarely outsource their eng-ops to a managed-retainer provider; embedded retainer is the weak leg of the hybrid model for this function.

## Gaps and caveats
- **Paywalled sources we did not buy.** Gartner full reports, Forrester full reports, paid IDC data, paid LinkedIn Talent Insights — all named where relevant but not directly accessed per capital-posture constraint. Where we cite these categories of source, we are leaning on publicly summarized references plus operator commonsense.
- **"Operator commonsense" is named, not hidden.** Cells leaning on `[OC-...]` tags are explicitly flagged so a reviewer can challenge the priors. Two cells (C1 IK, C4 across the board) lean heavily on operator-norm reasoning rather than published data.
- **2024-vintage dating.** Where we cite "2024+" trends, the underlying public commentary remains stable in the public conversation as of 2026-05-04, but specific vendor figures (Klarna FTE-equivalents, Clay growth) are point-in-time and may have evolved.
- **Self-reference for IK C4.** The strongest single cell in the worksheet (IK C4 = 5) cites this company's own operating reality as evidence. That is exactly what the rubric authors intended ("our logs are themselves the case study"), but it is also self-referential by construction and the CMO should sanity-check that the reasoning is not circular: we picked the function we already operate, *because* we already operate it. The defense: the rubric was locked before scoring, and C4 is locked as the tiebreaker for explicit strategic reasons spelled out in the marketing strategy.

## Open questions for CMO
1. **Do you accept "criterion 4 as leader-selector when total margin <3" as the right reading of the defendability rule?** The action's defendability bar is a logical OR, which sanctions the IK pick. But there is a sharper alternative reading — "the leader is whoever is on top of raw total, then we test C4 margin against the runner-up" — under which CS would be the leader and would *fail* defendability. Both readings are defensible. The recommendation in the [memo](memo.md) takes the OR-as-leader-selector reading because it matches the strategic logic for why C4 is the tiebreaker. If you read it differently, the alternative is to declare a CS/IK tie and recommend a tiebreaker mechanism (we propose: CMO judgment based on the marketing-strategy voice gate).
2. **Is the IK score for C4 self-justifying?** We are picking the function we already operate, partly *because* we already operate it. That is the rubric working as designed (the strategy explicitly names lived experience as the wedge), but it is worth flagging that this is by-construction and not coincidence.
3. **Does CMO want to absorb the CS-vs-IK pain trade-off explicitly in the memo?** CS is the function with the most acute buyer pain (C1 = 5) and the loudest market signal. Picking IK means deliberately not chasing that pain, and the memo should say so out loud to forestall the obvious reviewer pushback.
4. **One source category we did not chase: paid LinkedIn Talent Insights.** Hiring-velocity scores (C1) lean on free LinkedIn job search rather than the paid Insights tier. If CMO wants higher confidence on C1, that is a paid-spend ask that needs CEO/founder approval.
