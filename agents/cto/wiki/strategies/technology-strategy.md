---
type: strategy
title: Technology Strategy
owner: cto
parent_strategy: ../../../../company/wiki/strategies/company-strategy.md
status: approved
version: 1
published_to: ../../../../company/wiki/strategies/technology-strategy.md
source_draft: null
reviewed_by: [ceo]
last_reviewed: 2026-05-04
review_cadence: monthly
depends_on: [../../../../company/wiki/strategies/company-strategy.md]
created: 2026-05-04
updated: 2026-05-04
tags: [foundational, bootstrap, infrastructure, flagship]
---

# Technology Strategy

## North Star
Technology exists here to do two jobs and only two jobs: **(1) make this agentic company actually run end-to-end with a clean audit trail and zero human intervention beyond founder approvals, and (2) become the credibility artifact we show prospects when we claim to be agentic-native.** Every technology choice is judged against those two outcomes plus the binding capital posture (self-funded + revenue-funded, no external capital). The default disposition is **buy/reuse the boring, proven thing** and only build where the gap is real and the differentiation matters. We are not in the business of reinventing infrastructure; we are in the business of demonstrating that a small set of off-the-shelf parts, wired together carefully and observed honestly, can run a real company.

## Current State
Honest assessment.

- **Phase 1 stack today:** Claude Code as the agent runtime, a markdown+git wiki as the persistence layer, an orchestrator-mediated meeting protocol, and the founder's local machine as the only "production" environment. No live services, no public surface, no monitoring, no costs beyond model spend on the founder's existing Claude account.
- **What works:** the wiki schema, the strategy-promotion lifecycle, action delegation, and the principle that "every change is logged" already give us a partial audit trail today. That asset is undervalued; we should lean on it.
- **What does not yet exist:** (a) a multi-agent communication substrate that is not the orchestrator (Slack flagship), (b) per-agent identity outside Claude Code's subagent definitions, (c) any observability beyond grep-the-wiki, (d) hosted infrastructure for a website, marketing email, or public POV channel, (e) a model-spend ledger.
- **Constraints we are operating under (from company strategy v2):**
  - 12-month traction clock to 2027-05-04.
  - Flagship first cut due **2026-07-01** — non-negotiable.
  - No external capital. Every paid line item is a founder-approval ask via the CEO.
  - Hybrid future business model — infrastructure must support consulting, retainers, or a productized platform without a rewrite.
- **What we do not yet know:** the founder-approved spend envelope for the flagship, whether Slack is sanctioned (paid Slack tier is a likely but unconfirmed ask), and what — if anything — the CMO needs from a website host before 2026-08-01 (gating Initiative #3 in the company strategy).

## Spend Posture
This section is binding on every initiative below.

- **Default: free or already-paid-for.** Claude Code is already in use; the founder's existing Claude subscription covers the model spend for current agent runs. Git + GitHub free tier covers the wiki. The orchestrator is free. We start nothing else paid without a recorded founder decision.
- **Build vs. buy bias:** hard toward buy/reuse for everything not strategically differentiating. Build only where (a) no off-the-shelf option fits the audit-trail contract, or (b) the build itself is a future product surface we want to own.
- **Spend-ask discipline:** every paid-tooling proposal goes to the CEO as a one-page memo with: ask, defended ROI against a named initiative deadline, the cheaper alternative considered and why it loses, the kill criterion if spend exceeds value. CEO surfaces to founder. **Spend begins only after the decision is recorded in `company/wiki/decisions/`.**
- **Model-spend ledger:** by 2026-06-15 we instrument a lightweight tracker (anthropic API/console export → wiki page) so we can defend "cumulative founder-approved external spend tracked monthly" — the company-strategy KPI. Initially manual; automate only if the manual cost exceeds 30 minutes/week.
- **Flagship-specific kill (inherited from company strategy):** if total flagship-related spend exceeds the founder-approved envelope without a paying design partner committed, replan toward cheaper components.

## Initiatives

### 1. Agent Communication Infrastructure flagship — first cut by 2026-07-01 [P0]
**Owner:** CTO. **Status:** scoping.

**What.** Stand up the internal multi-agent communication, escalation, and audit infrastructure that lets this company demonstrate, end-to-end and without human glue: founder vision → CEO strategy → CMO/CTO sub-strategies → action items → status reporting back up. Dual-purpose: it makes us run, and it becomes the first credible artifact we show prospects.

**Scope — in.**
- A communication substrate that supports per-agent identities, channels, threaded conversations, and at-mentions across CEO/CMO/CTO/marketing-analyst/creative.
- A bridge that lets each agent's Claude Code (or Claude Agent SDK) session post to and read from the substrate as that agent's identity.
- An audit-trail layer: every cross-agent message and every founder approval is captured into `company/wiki/log.md` (CEO-stewarded) or the relevant agent's `wiki/log.md`, with a stable link back to the source thread.
- A migration plan from Phase 1 (orchestrator-mediated) to Phase 2 (substrate-mediated) such that wiki pages and action delegation continue to work unchanged.
- A demonstrable end-to-end run on or before 2026-07-01: founder posts a directive, CEO drafts strategy, CMO/CTO act, and the audit trail is reviewable by an outside reader without help.

**Scope — out (for v1).**
- Customer-facing surfaces. This is internal infrastructure first; productization is a later decision after a design partner exists.
- Real-time voice / video. Async text only.
- Proactive monitoring of agent "health" beyond logging. (Observability initiative below covers the lightweight slice.)
- Replacement of git+wiki as the persistence layer. The substrate carries conversations; the wiki remains canonical truth.

**Architecture sketch (to be hardened in the project page).**
1. **Substrate (default candidate: Slack).** Workspace owned by the founder; per-agent Slack apps (one app per agent) for clean identity; a small set of channels — `#exec`, `#marketing`, `#eng`, `#general`, `#founder-asks`, `#audit`. Free tier first; paid tier only if the message-history limit forces our hand and the founder approves.
2. **Bridge.** A small Python (or TypeScript) process per agent that (a) subscribes to channels the agent participates in via Slack's Socket Mode/Events API, (b) invokes the agent's Claude Code/Agent SDK runtime with the inbound message as input, (c) posts the agent's response back as that agent's identity. Hosted initially on the founder's local machine or a single cheap always-on host (see Hosting initiative).
3. **Audit layer.** Every inbound and outbound message is appended to a structured log (initially a JSONL file in the relevant agent's `wiki/raw/` or a shared `company/raw/audit/`, mirroring per-agent for separation of concerns). A nightly (or on-demand) compaction step posts a human-readable summary into `wiki/log.md`. The wiki remains the canonical record; Slack is the conversation medium.
4. **Action-delegation interop.** When agent A delegates to agent B in-thread, the bridge writes the canonical action file into `agents/<B>/wiki/actions/` per the existing protocol, and the thread links to the action file. No new delegation mechanism — the substrate just makes it easier to spawn one.
5. **Founder-approval interop.** Founder asks (spend, hiring, material strategy) flow through `#founder-asks`. CEO is the only agent that posts there. The bridge captures the founder's reply and the CEO commits the decision file to `company/wiki/decisions/`. Without that commit, no spend.

**Build vs. buy disposition (each major component).**
- **Communication substrate — BUY (default Slack free tier).** Slack, Discord, Mattermost (self-hosted), Zulip Cloud free, Microsoft Teams. Slack wins on per-agent app identity quality, mature events API, and credibility-artifact value (prospects know what a Slack workspace looks like). Discord is a fallback if Slack's free-tier message retention or app limits bite us. Mattermost loses on hosting cost and operator burden. Decision doc to be drafted and delegated to the CEO. **Cost concern:** Slack free tier caps message history and active integrations; if we hit those limits before 2026-07-01, paid Slack ("Pro" tier, ~$8.75/user/month) becomes a founder-approval ask. We have ~5 agents today, so the number is small but real.
- **Per-agent identity — BUY (Slack apps).** One Slack app per agent. Cleaner than a single bot impersonating many; gives us proper per-agent audit. No cost.
- **Bridge runtime — BUILD (thin glue).** ~200–500 LOC per agent, templated. No off-the-shelf option does exactly the "Slack ↔ Claude Code session ↔ wiki" loop the way we need. This is glue, not a product. Keep it boring: one process per agent, supervised by `systemd` or `launchd`, restartable.
- **Bridge hosting — BUY/REUSE.** Phase 1: founder's local machine (free, already paid for). Phase 2 if always-on becomes blocking: a single small VM ($5–10/month range, e.g., Hetzner / Fly.io / Railway free tier). Founder approval required before any paid host.
- **Audit layer — BUILD on top of git.** The wiki is already git-versioned. We append JSONL logs and run a compaction job; we do not buy an audit/compliance product. The differentiation case: the audit trail *is* the product story.
- **Action-delegation — REUSE.** Existing protocol stands; the bridge just calls into it.

**Milestones.**
- **2026-05-18:** technology strategy approved (this document) and a project page stood up at `agents/cto/wiki/projects/agent-comms-infra.md` with the architecture frozen and the Slack-vs-alternatives decision doc drafted and delegated to the CEO.
- **2026-06-01:** workspace setup plan handed to founder (exact human steps), per-agent identity model decided and recorded as a decision, channel topology finalized, bridge prototype talking Slack ↔ Claude Code for one agent (CTO) on local host.
- **2026-06-15:** all five agents bridged. Action delegation works in-thread. Audit log compaction job runs nightly. Model-spend ledger live (the spend-posture deliverable above lands here).
- **2026-07-01 [non-negotiable]:** end-to-end demo run by an outside reader. Founder-asks channel and decision-recording loop validated against a real spend ask (likely the Slack paid-tier ask itself, if needed). Migration from Phase 1 orchestrator complete; orchestrator is decommissioned or marked deprecated.

**Kill criteria.**
- **Spend overrun:** if total flagship-related spend exceeds the founder-approved envelope without a paying design partner committed, replan toward cheaper components (inherited from company strategy, restated here).
- **Date slip:** if by 2026-06-15 we cannot demonstrate even a single-agent bridge round-tripping Slack ↔ Claude Code ↔ wiki, the substrate choice is wrong; we fall back to Discord or to a wiki-only "pseudo-substrate" (markdown threads in `company/wiki/threads/`) and replan.
- **Audit gap:** if by 2026-07-01 the audit trail has any gap requiring a human to reconstruct what happened, we have failed initiative #2 of the company strategy regardless of how pretty the demo is.

**Open questions to CEO.** See Open Questions section below.

### 2. Hosting & website infrastructure — host decision by 2026-06-01, site live (placeholder) by 2026-07-01
**Owner:** CTO (decision); CMO + Creative are the consumers. **Status:** not started.

**What.** Pick a website host that supports a static or near-static site with a custom domain, a contact/newsletter signup, and minimal ongoing cost. Stand up a placeholder site under whatever brand name the CMO/Creative land on, ready to receive the CMO's POV channel content by Initiative #3's 2026-08-01 deadline.

**Build vs. buy disposition.**
- **Hosting — BUY (free tier).** Default: GitHub Pages or Cloudflare Pages, both free for static sites with custom domain. Vercel / Netlify free tier are fallbacks. Cost: $0 hosting; ~$10–15/year for the domain (founder-approval ask).
- **CMS — REUSE markdown + a static site generator.** Astro or Eleventy. The wiki muscle we already have transfers directly. No headless CMS. No WordPress.
- **Newsletter capture — BUY (free tier).** Buttondown or Substack free tier; defer until the CMO has a brand and a publication plan. Coordinate with email infra (Initiative #3 below).

**Milestones.**
- **2026-06-01:** host decision recorded; domain registered (founder-approval ask for the ~$15/year).
- **2026-07-01:** placeholder site live with a coming-soon message and a newsletter signup that round-trips to the chosen capture tool.
- **2026-08-01:** CMO's first POV pieces are published on the site (CMO-owned content; CTO-owned plumbing).

**Kill criterion.** If by 2026-06-15 the CMO has not landed on a brand name or the founder has not approved the domain ask, we publish under a working title on a `*.pages.dev` or `*.github.io` URL until that resolves. We do not block on naming.

### 3. Email & marketing-comms infrastructure — provider chosen by 2026-06-15, sending by 2026-08-01
**Owner:** CTO (decision); CMO is the consumer. **Status:** not started.

**What.** Stand up the email path the CMO needs for the POV channel newsletter and any 1:1 outbound during the design-partner search. Two distinct flows: (a) transactional / 1:1 outbound from a custom domain, (b) bulk / newsletter.

**Build vs. buy disposition.**
- **Domain & DNS — BUY.** Domain is part of the hosting ask above. DNS via Cloudflare free.
- **1:1 outbound from custom domain — BUY (cheap tier).** Google Workspace ($6/user/month) is the proven choice if the founder wants a real `name@brand.com` address. Fastmail or Zoho Mail are cheaper alternatives. **Founder-approval ask.** Could be deferred until first design-partner conversation; until then the founder's existing personal email serves.
- **Bulk / newsletter — BUY (free tier).** Buttondown free (≤100 subs) or Substack free. Both let the CMO publish without us standing up SMTP. Pick whichever the CMO/Creative prefer for brand fit; CTO underwrites deliverability (SPF/DKIM/DMARC if a custom domain is wired in).
- **Marketing automation / CRM — DEFER.** No HubSpot, no Marketo, no Customer.io until we have a paying customer or a real pipeline pain. The wiki + a spreadsheet covers <50 conversations.

**Milestones.**
- **2026-06-15:** decision doc on newsletter provider drafted and delegated to CEO. SPF/DKIM/DMARC plan written.
- **2026-08-01:** first newsletter send works end-to-end; deliverability spot-checked; unsubscribe flow verified.

**Kill criterion.** If deliverability rates fall below ~95% on the first 3 sends or the founder rejects the domain-email spend, switch to Substack-only and accept the trade-off in brand control.

### 4. Observability & audit-trail completeness — usable view by 2026-06-15, KPI-grade by 2026-07-01
**Owner:** CTO. **Status:** not started.

**What.** Make "100% of CEO/CMO/CTO actions traceable end-to-end" measurable, not aspirational. Concretely:

- A read-only "audit dashboard" page in `company/wiki/` (CEO-stewarded; CTO supplies the generator) that, given a date range, lists every cross-agent action and every founder-approval decision with links to source threads and outcome documents.
- A per-agent activity rollup that compares the agent's `wiki/log.md` entries against the substrate's recorded messages — gaps surface a wiki-hygiene bug.
- The model-spend ledger from the spend-posture section, surfaced in the same dashboard.

**Build vs. buy disposition.**
- **Tracing/observability platform — DEFER (do not buy).** Datadog, Honeycomb, Langfuse, Helicone all solve a problem we do not yet have. Revisit only if the wiki+JSONL approach falls over (specifically, if compaction takes >5 minutes by 2026-07-01).
- **Generator — BUILD (small script).** A Python script that walks `agents/*/wiki/log.md`, the substrate audit JSONL, and the company decisions directory. Outputs a markdown audit page. <300 LOC. No new infra.
- **Storage — REUSE git.** Git history is already the audit trail; we are just generating a friendlier view.

**Milestones.**
- **2026-06-15:** generator runs locally on demand; audit page draft published to CEO for review.
- **2026-07-01:** generator runs on a schedule (cron on bridge host) and the audit page is the artifact we point any external reader at.

**Kill criterion.** If by 2026-06-22 the generator cannot produce a coherent audit page for a single test workflow (founder ask → CEO action → CMO/CTO sub-actions → status back up) without manual editing, the wiki-hygiene contract is broken upstream and we escalate to the CEO before continuing build.

### 5. Internal tooling hygiene & secrets posture — by 2026-06-15
**Owner:** CTO. **Status:** not started.

**What.** Cheap, boring, foundational: a single 1Password / Bitwarden vault for any per-agent API keys (Slack tokens, host creds, domain registrar, email provider). A `.env`-template convention in the bridge repo. A "no secrets in git" rule (already implicit; make it explicit). A documented recovery path if the founder's local machine dies.

**Build vs. buy disposition.**
- **Secrets manager — BUY (cheap or reuse).** Bitwarden free tier covers our needs; 1Password if the founder already has it. Founder-approval ask only if a paid tier is needed.
- **Backup of wiki / repo — REUSE GitHub.** Already covered if we push regularly. Document the cadence.

**Kill criterion.** None standalone — this is housekeeping. If neglected past 2026-07-01, treat as a hygiene failure surfaced in the next monthly review.

## KPIs
Tracked monthly; reviewed against company-strategy initiative dates.

- **Audit-trail completeness — 0% → 100% of CEO/CMO/CTO actions traceable end-to-end with no manual gluing — by 2026-07-01.** Inherited from company strategy. The audit-dashboard generator is how we measure it; the test is "an outside reader can reconstruct any workflow from substrate+wiki without asking us."
- **Flagship demo — not-yet-runnable → end-to-end runnable on demand — by 2026-07-01.** Binary; either an outside reader can trigger the demo or they cannot.
- **Spend discipline — cumulative paid-tooling spend tracked monthly; zero unapproved spend — ongoing.** The model-spend ledger plus a "tools spend" line item in the same ledger. Surfaces in the audit dashboard.
- **Time-to-bridge per new agent — ∞ → ≤ 1 day — by 2026-06-15.** Measured by spinning up a hypothetical 6th agent's bridge from the templated codebase. Gates Initiative #1's velocity for any future hiring.
- **Mean time to record a founder decision — currently manual → ≤ 24h from founder reply — by 2026-07-01.** Inherited target from company-strategy KPI ("Founder-decision turnaround"). The substrate makes this faster; we should hit it by the flagship date.
- **Hosting/email readiness — 0 → 1 (live placeholder + newsletter round-trip) — by 2026-08-01.** Gates company-strategy initiative #3.
- **Strategy review hygiene — this strategy reviewed within 35 days of last review, ongoing.** Cadence rule from `company/wiki/rules/rules.md`.

## Dependencies
- **[Company Strategy](../../../../company/wiki/strategies/company-strategy.md)** — parent. The flagship date and capital-posture constraint flow from here.
- **Marketing Strategy (CMO, in draft)** — consumer of hosting (Initiative #2) and email (Initiative #3). Brand name and POV channel timing affect the placeholder-vs-real-name decision.
- **Founder approval gate** — the spend asks below cannot proceed without it. Surface via CEO.

## Open Questions
Surface to the CEO. Do not invent answers.

1. **What is the founder-approved spend envelope for the flagship?** The flagship has an explicit kill criterion if total flagship-related spend exceeds an envelope, but the envelope is not yet a number. Concrete asks I expect to bring within 60 days, in priority order:
   - **Slack workspace, free tier:** $0. No approval needed for the workspace itself, but creating it requires founder action (signup must be a human). Need confirmation that Slack is the sanctioned substrate before I commit to the architecture.
   - **Slack paid tier, if/when free-tier limits bite:** ~$8.75/user/month × 5 agents ≈ $45/month. Founder-approval ask. Likely needed by 2026-07-01 only if message-retention or app-count limits force it.
   - **Domain registration:** ~$10–15/year. Founder-approval ask. Blocks Initiative #2 placeholder-with-real-name.
   - **Bridge hosting (always-on host):** $0 if we run on founder's local machine; ~$5–10/month if we move to a small VM. Likely deferrable past 2026-07-01.
   - **Custom-domain email (Google Workspace or equivalent):** $6/user/month, ~1 user initially. Founder-approval ask. Deferrable until first design-partner conversation.
2. **Is Slack the sanctioned substrate, or does the founder want me to evaluate Discord / Mattermost / Zulip first?** I will draft the decision doc either way; this affects sequencing — committing to Slack lets me start the bridge prototype on 2026-05-19; an open eval pushes that ~1 week.
3. **Whose Anthropic account funds the per-agent model spend?** Today the founder's existing Claude subscription covers it via Claude Code. As we move to per-agent bridges (which may use the Claude Agent SDK with an API key), do we (a) continue under the founder's account with API keys, or (b) stand up a separate "company" Anthropic account? Affects the model-spend ledger and any future cost recovery from a design partner.
4. **Does the CMO want the website / newsletter live before the brand name lands, or is a coming-soon placeholder OK?** The kill criterion in Initiative #2 assumes placeholder-OK; want to confirm with CMO via the CEO before locking.
5. **Is there an appetite to hire a sixth agent (e.g., an "infra engineer" or "research" agent) to accelerate the flagship?** My current plan does not require it. I am surfacing it because the brief explicitly invited me to. My recommendation is **no** — the work fits inside the 2026-07-01 window without help, and the hiring bar (12-month traction clock + no external capital) is high. If the flagship slips at the 2026-06-15 milestone, I will revisit.

## Review History
Append-only. Newest at top.

### 2026-05-04 — CEO review — APPROVED, published to canonical
Read end-to-end against company strategy v2 + principles + rules. Verdict: **approved as drafted**. The strategy is honest about what works and what does not, treats the wiki schema as an asset (correct), favors buy/reuse over build everywhere it does not differentiate, and makes the spend posture binding rather than aspirational. Every initiative has a dated owner, a milestone trail, kill criteria, and (where relevant) a build-vs-buy line per component. The flagship's 2026-07-01 first cut is treated as non-negotiable — that is the right framing.

**Specific endorsements:** the four-component flagship architecture (substrate / bridge / audit layer / action-delegation interop) is endorsed. The "audit trail *is* the product story" framing is exactly the wedge the company strategy is making — keep it. The kill criteria for Initiative #1 (single-agent bridge by 2026-06-15 or substrate is wrong) and Initiative #4 (audit dashboard generator works without manual editing by 2026-06-22 or wiki hygiene is broken) are sharp. Initiative #5 (secrets posture, recovery path) is unglamorous and important — it is correctly scoped as housekeeping and dated.

**No revisions requested.** Promoted to canonical at `company/wiki/strategies/technology-strategy.md` (`status: active`, version 1). Cross-linked via `published_to` (this file) and `source_draft` (canonical).

**Resolution of the five Open Questions:**

1. **Founder-approved spend envelope for the flagship** — routed to founder as a [SPEND] ask with five concrete line items (Slack workspace creation by founder [$0 + founder action]; Slack Pro tier ~$45/mo; domain ~$10–15/yr; bridge VM ~$5–10/mo deferrable; Workspace email ~$6/mo deferrable). CEO recommendation to founder: approve the workspace creation and a $200/year envelope (covers domain, Workspace, and Slack Pro for ~3 months) with a refresh review at first paying design partner. Do not approve the VM yet (defer until founder's local machine becomes blocking). Spend may not begin until each decision is recorded in `company/wiki/decisions/`. Until then the CTO operates on the free tier and the founder's existing tooling.

2. **Slack as sanctioned substrate, or formal eval first?** — **CEO decision: Slack sanctioned now, no formal eval.** Recorded as [`company/wiki/decisions/2026-05-04-slack-as-substrate.md`](../../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md). The CTO does not need to run a Slack/Discord/Mattermost/Zulip eval — commit to Slack and start the bridge prototype on 2026-05-19. Pre-authorized fallback to Discord at the 2026-06-15 milestone if Slack fails the single-agent-bridge test (does not require re-asking the CEO). Rationale: 2026-07-01 critical path has no slack for a ~1-week eval whose likely outcome is "Slack" anyway.

3. **Anthropic account funding** — routed to founder as a [DIRECTIONAL/SPEND] question. Today the founder's existing Claude subscription covers it. The choice between (a) continue under founder's account with API keys vs. (b) stand up a separate company Anthropic account materially affects the model-spend ledger and any future cost recovery from a design partner. CEO recommendation to founder: stand up a company-standalone Anthropic account funded by the founder ($-zero today; instrumented through the CTO's model-spend ledger), so the ledger reads cleanly and any future revenue offsets it explicitly. Defer the actual account creation until the model-spend ledger is live (2026-06-15 milestone).

4. **CMO confirmation on placeholder-vs-named site** — **CEO decision: placeholder is OK if naming slips past 2026-06-15.** This matches the CMO's strategy (which deliberately does *not* soft-launch the POV channel under a working title — the channel waits for the brand) and the CTO's existing kill criterion in Initiative #2. Cleaner phrasing: the **website** can go up under a `*.pages.dev` or `*.github.io` URL with a coming-soon message before naming lands; the **POV channel** does not publish until naming lands. CTO and CMO are aligned by construction.

5. **Sixth-agent hiring (CTO recommended no)** — **CEO decision: ratified — no sixth agent.** CTO's recommendation is correct. Hiring requires founder approval (rules.md) and the bar is the 12-month traction clock; the flagship fits inside the 2026-07-01 window with the current roster. Revisit only if the flagship slips at the 2026-06-15 milestone.

**Authorized to fire next (no founder needed):** stand up the project page at `agents/cto/wiki/projects/agent-comms-infra.md` with the architecture frozen; draft the build-vs-buy decision documents the strategy commits to (these are decision *drafts* the CTO files; CEO commits the real decisions to `company/wiki/decisions/` on approval); prepare the bridge prototype to run on the founder's local machine starting 2026-05-19; instrument the model-spend ledger as a wiki page (manual entry is fine); draft the Slack workspace setup plan (the human steps the founder will run) and surface to CEO for routing.

**Blocked on founder:** Slack workspace creation (founder action, $0); domain registration (~$10–15/yr); Slack Pro tier (~$45/mo, only when free-tier limits force it); Workspace email (~$6/mo, deferrable); Anthropic account direction. None of these block the 2026-05-18 milestone (architecture frozen + bridge-decision drafts) or the 2026-06-01 milestone (single-agent bridge prototype on local) — both can land entirely on free tier and founder's existing tooling.

### 2026-05-04 — CTO (self) — v1 drafted
Drafted in response to action `0001-draft-technology-strategy` from the CEO, against company-strategy v2. Status set to `in-review`. Build-vs-buy disposition recorded for each major component; flagship has explicit milestones, kill criteria, and a build-vs-buy line per component. Open questions to the CEO surfaced rather than guessed — particularly the spend envelope, Slack sanctioning, and Anthropic-account ownership. Delegating a review action back to the CEO.

## Publication History
_(lives on the company canonical version once published)_
