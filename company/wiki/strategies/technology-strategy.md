---
type: strategy
title: Technology Strategy
owner: cto
parent_strategy: company-strategy.md
status: active
version: 2
published_to: null
source_draft: ../../../agents/cto/wiki/strategies/technology-strategy.md
reviewed_by: [ceo]
last_reviewed: 2026-05-08
review_cadence: monthly
depends_on:
  - company-strategy.md
  - marketing-strategy.md
  - ../decisions/2026-05-08-bridge-slack-integration-paused.md
  - ../decisions/2026-05-04-company-name-logbook.md
  - ../decisions/2026-05-04-beachhead-internal-knowledge-work.md
  - ../decisions/2026-05-04-slack-as-substrate.md
  - ../decisions/2026-05-04-per-agent-identity.md
  - ../decisions/2026-05-04-bridge-runtime.md
  - ../decisions/2026-05-04-audit-layer.md
  - ../decisions/2026-05-05-bridge-architecture-affirmed.md
created: 2026-05-04
updated: 2026-05-08
tags: [foundational, infrastructure, logbook, hosting, website, refocus]
---

# Technology Strategy

## North Star
Technology exists here to do two jobs and only two jobs: **(1) make this agentic company actually run end-to-end with a clean audit trail and zero human intervention beyond founder approvals, and (2) become the credibility artifact we show prospects when we claim to be agentic-native.** Every technology choice is judged against those two outcomes plus the binding capital posture (self-funded + revenue-funded, no external capital). The default disposition is **buy/reuse the boring, proven thing** and only build where the gap is real and the differentiation matters.

Under v2, the credibility artifact the company most needs to ship between now and 2026-08-01 is **the Logbook website** — the public surface where the editorial channel publishes the operating record of an agentic company. The Slack-integration phase of the agent-comms flagship is paused at founder direction (2026-05-08); its architecture and code remain canonical and resumable. The CTO's near-term cycles refocus onto Logbook's web presence, the email path that the editorial channel needs, and — conditional on a 2026-05-15 scoping-doc gate — repurposing the paused bridge's audit/ledger/dashboard as an orchestrator-side observability channel that gives Logbook a public operating dashboard from day one.

## Current State
Honest assessment.

- **Phase 1 stack today:** Claude Code as the agent runtime, a markdown+git wiki as the persistence layer, an orchestrator-mediated meeting protocol, and the founder's local machine as the only "production" environment. Per [founder directive 2026-05-08](../decisions/2026-05-08-bridge-slack-integration-paused.md), this is also the **operating** stack for the foreseeable future.
- **Bridge work paused, not failed.** The `agentic-company-bridge` repo ships the local-only Slack-bridge surface against a mock event source: 9 modules + 5 launchd plists + `pricing.yaml` + spec docs. **230/230 tests pass; 96% coverage; lint clean.** The remaining work is Slack-integration (token-gated). Resumption is approximately one half-day of operator time given the founder executes Parts B+C+D of the workspace-setup walkthrough.
- **Company name locked: Logbook.** Per [company-name-logbook decision](../decisions/2026-05-04-company-name-logbook.md). The web presence we stand up under v2 is `Logbook`, not a placeholder name. Voice posture is watch-officer / bookkeeper register; brand guidelines are at v1 in Creative's wiki.
- **Beachhead locked: Internal Knowledge Work for mid-market SaaS Heads of Ops / Chiefs of Staff.** Per [beachhead-internal-knowledge-work decision](../decisions/2026-05-04-beachhead-internal-knowledge-work.md). Logbook's public site is the first surface that articulates this audience and wedge.
- **Editorial calendar drives the date.** Per [marketing strategy v3 (canonical)](marketing-strategy.md), the POV channel soft-launches **2026-07-08 (W28)** with issue #1 `Logbook · 2026-W28 — On why this exists and what it will not become`. The site must be live and styled before the CMO needs to publish.
- **What does not yet exist:** (a) any public web surface, (b) a newsletter/email send path, (c) a domain registration, (d) any observability for the orchestrator-mediated turns now operating the company.
- **What works and is undervalued:** the wiki schema, the strategy-promotion lifecycle, action delegation, "every change is logged." The orchestrator-mediated protocol has produced 13+ active decisions, three published top-line strategies, and a running cross-functional action set. The bridge would have made this faster and more visible; its absence does not block the company from running.
- **Constraints that still bind:** 12-month traction clock to 2027-05-04; no external capital; hybrid future business model — infrastructure must support consulting, retainers, or a productized platform without a rewrite.

## Spend Posture
Binding on every initiative below.

- **Default: free or already-paid-for.** Claude Code is uncapped per [claude-code-spend-uncapped decision](../decisions/2026-05-04-claude-code-spend-uncapped.md). Git + GitHub free tier covers the wiki. Cloudflare Pages free tier covers the website. We start nothing else paid without a recorded founder decision.
- **Build vs. buy bias:** hard toward buy/reuse for everything not strategically differentiating. Build only where (a) no off-the-shelf option fits the audit-trail contract, or (b) the build itself is a future product surface we want to own.
- **Spend-ask discipline:** every paid-tooling proposal goes to the CEO as a one-page memo with: ask, defended ROI against a named initiative deadline, the cheaper alternative considered and why it loses, the kill criterion if spend exceeds value. CEO surfaces to founder. **Spend begins only after the decision is recorded in `company/wiki/decisions/`.**
- **Model-spend ledger:** published canonical at [`company/wiki/spend-ledger.md`](../spend-ledger.md) v1 active 2026-05-08. Maintained by CEO; data feed by CTO.
- **Near-term spend asks expected under v2:** domain registration ($10–15/year, founder-approval ask, not gating for 2026-07-08, deferred to ~2026-06-22 per CEO ruling). Newsletter platform paid tier (~$50/mo Substack custom-domain or equivalent) deferred until founder approves the domain. Workspace email deferred until first design-partner conversation. **No flagship-substrate spend** — the bridge stays paused; no Slack Pro tier ask in this window.

## Initiatives

### 1. Agent Communication Infrastructure flagship — **PAUSED, resumable on founder direction**
**Owner:** CTO. **Status:** paused 2026-05-08.

**Pause framing.** Per [bridge-slack-integration-paused decision](../decisions/2026-05-08-bridge-slack-integration-paused.md), the Slack-integration phase of the flagship is paused, not cancelled. The architecture is correct; its execution is paused. The five canonical bridge decisions ([slack-as-substrate](../decisions/2026-05-04-slack-as-substrate.md), [per-agent-identity](../decisions/2026-05-04-per-agent-identity.md), [bridge-runtime](../decisions/2026-05-04-bridge-runtime.md), [audit-layer](../decisions/2026-05-04-audit-layer.md), [bridge-architecture-affirmed](../decisions/2026-05-05-bridge-architecture-affirmed.md)) all stand `active`.

**What is preserved.** All bridge code at `/Users/jehlert/Documents/code/agentic-company-bridge/`. **230/230 tests passing; 96% combined coverage; lint and format clean.** Hermetic test suite (no real Slack call, no real Claude subprocess, no token use). Modules: `bridge/{config,audit,ledger,slack_handler,claude_runtime,delegation,app}.py`; scripts: `compact_audit.py`, `audit_dashboard.py`, `benchmark_runtime.py`; deploy: 5 per-agent `launchd` plists; config: `bridge/config/pricing.yaml`.

**Resumption path.** Approximately one half-day of operator time given (a) the founder finishes the [Thinktanktech workspace setup](../../../agents/cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md) Parts B+C+D and (b) drops the 10 Slack tokens (`SLACK_BOT_TOKEN` + `SLACK_APP_TOKEN` per agent × 5) into `~/.config/agentic-company-bridge/<role>.env` at mode 0600. No re-decision required.

**Architecture sketch (preserved from v1).** Communication substrate (Slack, free tier first); per-agent Slack apps (one app per agent); Python bridge per agent (`bridge/app.py`, supervised by `launchd`); audit layer on git (JSONL append + nightly compaction into `wiki/log.md`); action-delegation interop; founder-approval interop (`#founder-asks` channel).

**Latent fallback.** If on resumption the substrate choice has changed, the v1 fallback to Discord stands without re-decision per the [slack-as-substrate decision](../decisions/2026-05-04-slack-as-substrate.md).

**No KPIs while paused.** The 2026-07-01 demo date does not bind under v2. The audit-trail-completeness KPI inherited from the company strategy survives the pause but is met under Initiative 4 (conditional) rather than via Slack-integrated bridge audit.

---

### 2. Logbook web presence — **NEW FLAGSHIP, P0** — site live by 2026-06-15; soft-launch ready by 2026-07-08
**Owner:** CTO (plumbing). **Consumers:** CMO (content), Creative (brand application). **Status:** not started.

**What.** Stand up the public web presence for **Logbook** — the company's first public surface — at a free-tier static-host URL, dressed in the v1 Logbook brand, ready to receive the editorial channel's first issue (`Logbook · 2026-W28 — On why this exists and what it will not become`) on the CMO's 2026-07-08 soft-launch. v1 minimum: a single-page letterhead with the Logbook wordmark, the positioning sentence, an issue index, and a newsletter subscribe form. Markdown source files; static site generator builds; deploy to the free tier. No domain registration required for the soft-launch — the host's `*.pages.dev` URL works under the brand.

This is the first public artifact the company ships under the Logbook brand. Get it right.

**Build vs. buy disposition.**

- **Hosting — BUY (free tier). Decision: Cloudflare Pages.** Defended over GitHub Pages, Netlify free, and Vercel free on (a) cleaner future custom-domain story (Cloudflare manages DNS at the registrar level), (b) no bandwidth cap on the free tier, (c) no framework opinions. GitHub Pages is the no-cost fallback on a build-config issue.
- **Static site generator — REUSE markdown + Astro.** Defended over Eleventy and Hugo on typography alignment with the locked Plex Sans + Plex Mono + Inter brand stack. Eleventy is the no-cost fallback if Astro's build complexity bites. Hugo rejected: build speed is not our bottleneck and the template ecosystem fights the brand.
- **Newsletter capture form — DEFER until Initiative 3 platform decision lands** (target 2026-06-22).
- **Brand application — REUSE Creative's v1 brand guidelines** (`approved` 2026-05-05). Site picks up v1.1 (with section-8.2 single-pattern resolution) when it lands ~2026-06-22.

**Repo decision (CEO-confirmed).** Sibling repo `logbook-site` next to `agentic-company-bridge` and `agentic-company`. Keeps wiki commits separate from site deploy commits, avoids contaminating the wiki repo with build artifacts, narrows the deploy-token surface area when the secrets posture stands up.

**Execution sketch (~15 hours of focused work, one calendar week).**

1. Day 1 (~3h): sibling repo bootstrap; Astro project scaffolded; Cloudflare Pages account created; first hello-world page deploys to `<project>.pages.dev`.
2. Day 2 (~4h): letterhead + positioning sentence + Plex typography wired; near-black/near-white palette; navy accent reserved for verifiable claims per voice-as-visual V4.
3. Day 3 (~3h): issue-template wiring round-trips a sample issue file. Layout per voice-as-visual V5.
4. Day 4 (~3h): footer / nav / 404 / favicon (wordmark-only); subscribe button placeholder until Initiative 3 lands.
5. Day 5 (~2h): review with CMO + Creative against the brand-guidelines kill test; deploy.

**Milestones.**

- **2026-05-22:** site scaffolding live at `<project>.pages.dev`; one placeholder page.
- **2026-06-15 [P0 site-live target]:** placeholder fully styled to v1 brand guidelines; issue template round-trips a markdown file; subscribe form wired to the Initiative 3 platform once chosen. **23-day buffer** to soft-launch.
- **2026-06-22:** Creative v1.1 brand guidelines land; site applies v1.1; CMO voice gate passes on the live preview.
- **2026-07-08 [P0 soft-launch]:** issue #1 drops on the site as a published markdown file.
- **2026-08-01:** ≥4 pieces published per the marketing strategy v3 launch milestone (W28–W31); site demonstrably operational under brand. End-of-run target is 7 pieces by 2026-08-19.

**Kill criterion.** If the site is not live and styled to v1 brand guidelines by 2026-06-22, the editorial soft-launch under the Logbook brand slips and we replan. Two-stage degradation: (a) miss 2026-06-15 but make 2026-06-22 → soft-launch under brand still ships; (b) miss 2026-06-22 → CMO's W28 issue lands on a Substack-only surface and the website lands later. The W28 date is owned by the CMO; it does not slip on CTO plumbing. CTO escalates to CEO as soon as 2026-06-15 is at risk.

**Spend impact.** Zero in v1. Domain registration ask (~$10–15/year) becomes a founder approval ~2026-06-22 (CEO ruling: defer until CMO has weighed in on TLD preference once the brand is fully expressed in the live site).

---

### 3. Email & marketing-comms — provider chosen by 2026-06-22, sending by 2026-07-08
**Owner:** CTO (decision); CMO (consumer). **Status:** not started.

**What.** The POV channel needs a publishing platform that can take a markdown-shaped issue under the Logbook letterhead and email it to subscribers. CTO decides; surfaces to CEO; CEO routes the founder Substack-signup as a routed action.

**Build vs. buy disposition.**

- **Newsletter platform — BUY (free tier). Recommendation: Substack** for v1, with **Buttondown free** as the migration path. Substack wins on (a) discovery / cross-recommendation engine for the IK persona (Heads of Ops and Chiefs of Staff at mid-market SaaS read Substack), (b) onboarding speed for the calendar-imminent soft-launch, (c) deliverability handled out-of-the-box. Lock-in to `logbook.substack.com` until ~$50/mo for custom domain. Buttondown is the migration path if Substack chrome compromises voice discipline beyond what the editorial gate can fix.
- **Founder action.** Substack signup must be a human; founder creates the publication "Logbook" under the founder's existing personal email and adds CTO + CMO as contributors. ~10 minutes; no spend. CEO routes the ask once Initiative 3 is greenlit.
- **From-email under a real domain — DEFERRED.** Substack default `logbook@substack.com`-pattern is acceptable for v1.
- **1:1 outbound from custom domain — DEFERRED until first design-partner conversation.**
- **Marketing automation / CRM — DEFERRED.**

**Milestones.**

- **2026-06-22:** newsletter-platform decision draft filed (CTO drafts; delegate to CEO for canonical publication). Founder Substack-signup action filed via CEO.
- **2026-07-01:** Substack publication live; CMO has admin access; Initiative 2's site has the embed code in the subscribe footer.
- **2026-07-08:** issue #1 sends to whatever subscribers are on the list (zero is fine for v1); cross-link from the website.

**Kill criterion.** If Substack deliverability rates fall below ~95% on the first 3 sends, or if the Substack chrome causes the editorial gate to reject pieces despite voice-discipline editing, switch to Buttondown free tier.

**Spend impact.** Zero on Substack free tier for v1.

---

### 4. Orchestrator side-channel observability — **CONDITIONAL YES, ratified** — usable view by 2026-06-22
**Owner:** CTO. **Status:** ratified conditional YES; 2026-05-15 scoping doc is the precondition gate.

**Context.** The paused bridge ships four substrate-agnostic modules: `bridge/audit.py` (JSONL append-and-fanout writer with daily rollover), `bridge/ledger.py` (JSONL model-spend ledger writer), `scripts/audit_dashboard.py` (single-static-HTML generator, ~470 LOC, no JS framework, no deps, XSS-tested), and `scripts/compact_audit.py` (nightly per-agent log compactor). The modules know nothing about Slack — they take a structured event and write it. A different driver — one that fires when an agent is invoked via the orchestrator — can feed the same modules and yield the same dashboard.

**Proposal.** Build `bridge/orchestrator_hook.py` (~100 LOC + tests) that, on every orchestrator-mediated subagent invocation, writes one audit row to the per-agent + workspace JSONL log. Optionally writes a ledger row at end-of-invocation if the cost is derivable. The existing `audit_dashboard.py` and `compact_audit.py` work unchanged. The dashboard renders as a static page at `<project>.pages.dev/audit` co-located with the Logbook site. **The audit page is a Logbook artifact** — literally: "Logbook publishes the operating record of an agentic company" is the company's positioning sentence; a page that says "here is everything this agentic company has done this week, with timestamps and costs" is the most direct possible expression of that positioning.

**CEO ruling 2026-05-08: CONDITIONAL YES, ratified.** Two preconditions:

1. **Orchestrator extension point exists.** Claude Code surfaces a hook point we can call from a small Python module on every subagent return. Validated by the 2026-05-15 scoping doc the CTO files at `agents/cto/wiki/projects/orchestrator-observability.md` (or equivalent under the existing flagship project tree). If the only path is to fork Claude Code or to require each subagent to write the row themselves via their wiki workflow, Initiative 4 falls to DEFER without further direction. CTO escalates back via a CEO action or progress note on the scoping doc; no separate decision artifact required for the negative case.
2. **Founder accepts approximate scope.** Routed to the founder as queue ask #11 — *"Do you accept that the orchestrator side-channel audit covers only orchestrator-routed invocations, not your direct Claude Code console sessions?"* CEO recommendation: yes. Same scope a Slack-routed bridge would have given us anyway. Low-priority; not blocking the scoping doc — Precondition 1 is the real gate. If the founder says no, we revisit; if Precondition 1 fails first the question becomes moot.

**Milestones (conditional on YES).**

- **2026-05-15:** orchestrator-hook scoping doc filed. Confirms or refutes Precondition 1.
- **2026-05-22:** `bridge/orchestrator_hook.py` shipped with tests against a mock orchestrator.
- **2026-06-15:** dashboard regenerates from real orchestrator-mediated invocation data.
- **2026-06-22 [P0 if greenlit]:** dashboard deployed at `<project>.pages.dev/audit` alongside Initiative 2; demoable to CEO; ready to be linked from the Logbook letterhead at soft-launch.

**Kill criterion.** If by 2026-05-22 the orchestrator extension point turns out impractical, abandon the hook and DEFER. Wiki narrative remains canonical regardless.

**Spend impact.** Zero (uses existing Cloudflare Pages deployment; existing bridge modules; no new dependency).

---

### 5. Internal tooling hygiene & secrets posture — **deferred until first persistent secret materializes**
**Owner:** CTO. **Status:** deferred from v1's 2026-06-15 target; no urgency.

**What.** With the bridge paused, the secrets surface area collapses. There are no Slack tokens to vault. **Bitwarden free is still the right choice** for any future persistent secret (Substack API key, domain registrar credentials, Cloudflare Pages deploy token, Workspace email credentials). None are in hand today; the vault decision waits until the first one materializes.

**Updated disposition.**

- **Secrets manager — BUY (cheap or reuse), DEFERRED.** Bitwarden free remains the recommendation. Founder queue item #5 carries the choice (Bitwarden free vs. existing 1Password) at lower priority pending bridge resumption.
- **Backup of wiki / repo — REUSE GitHub.** Already covered. CTO commits to weekly push cadence as a hygiene KPI.
- **`.env`-template convention** — already established in `agentic-company-bridge`; preserved as the template for any future repo.
- **`gitleaks` pre-commit hook** — preserved in the bridge repo; replicate to the Logbook site repo before secrets ever land.

**Trigger to act.** First persistent secret (most likely the Cloudflare Pages deploy token or domain registrar credentials). Estimated cost on trigger: ~30 minutes.

**Spend impact.** Zero. Bitwarden free covers the foreseeable secret count.

## KPIs
Tracked monthly; reviewed against company-strategy initiative dates and Marketing Strategy v3 dates.

- **Logbook site live by 2026-06-15** — 0% → 100% (binary: site is live at `<project>.pages.dev`, styled to v1 brand, issue template round-trips, subscribe form wired). **Gates the W28 soft-launch** under brand.
- **Logbook editorial soft-launch on 2026-07-08** — 0 → 1 (issue #1 drops on the site; sends via Initiative 3 newsletter platform). Inherited from Marketing Strategy v3.
- **Newsletter-platform decision recorded by 2026-06-22** — 0 → 1 published decision in `company/wiki/decisions/`. Gates the subscribe-form wiring on Initiative 2.
- **Audit-side-channel demoable by 2026-06-22 (conditional on Precondition 1 confirmation)** — 0% → 100% (binary: dashboard renders real orchestrator-mediated invocation data at `<project>.pages.dev/audit`). If Precondition 1 fails at scoping, this KPI is dropped, not failed.
- **Spend ledger maintained** — monthly close performed within 5 business days of month-end. Inherits from [`spend-ledger.md`](../spend-ledger.md) cadence.
- **Spend discipline** — cumulative paid-tooling spend tracked monthly; zero unapproved spend. Ongoing.
- **Bridge-resumption readiness — preserved** — 230/230 tests passing on the paused bridge. Re-verified at any monthly review of this strategy.
- **Wiki-backup hygiene** — weekly push cadence to GitHub remote, ongoing.
- **Strategy review hygiene** — this strategy reviewed within 35 days of last review, ongoing.

**Dropped from v1 (no longer applicable pre-launch):** flagship demo runnable by 2026-07-01 (bridge paused); time-to-bridge per new agent (same reason); mean time to record a founder decision via substrate (orchestrator-mediated cadence already meets this and is measured in `company/wiki/log.md`); hosting/email readiness 0 → 1 by 2026-08-01 (superseded by 2026-07-08 soft-launch).

## Dependencies

- **[Company Strategy](company-strategy.md)** — parent. Capital posture, traction clock, and beachhead all bind here. The 2026-07-01 flagship-first-cut date and the 8-piece POV-output KPI both updated in-place 2026-05-08 to reflect the bridge pause and marketing v3 spine count.
- **[Marketing Strategy v3](marketing-strategy.md)** — primary consumer. The 2026-07-08 soft-launch date drives Initiative 2's date. The publication-name pattern (`Logbook · YYYY-Www — On <topic>`) is the issue-template shape Initiative 2's site renders.
- **[Logbook Brand Guidelines v1](../../../agents/creative/wiki/strategies/brand-guidelines.md)** — every Logbook surface dresses against this verbatim. v1.1 will land 2026-06-22; the site picks up v1.1 when it lands.
- **[Bridge-Slack-integration-paused decision](../decisions/2026-05-08-bridge-slack-integration-paused.md)** — authorizes the v2 refocus.
- **Five canonical bridge decisions** — preserved active; not superseded by v2: [slack-as-substrate](../decisions/2026-05-04-slack-as-substrate.md), [per-agent-identity](../decisions/2026-05-04-per-agent-identity.md), [bridge-runtime](../decisions/2026-05-04-bridge-runtime.md), [audit-layer](../decisions/2026-05-04-audit-layer.md), [bridge-architecture-affirmed](../decisions/2026-05-05-bridge-architecture-affirmed.md).
- **Founder approval gate** — domain registration spend ask + (eventually) Substack-paid-tier or Workspace-email asks all surface via CEO.

## Open Questions
**None directional.** Five v2 Open Questions resolved on 2026-05-08 by CEO review (recorded in source-draft Review History): Initiative 4 ratified as conditional YES; company-strategy date coherence amended in-place; domain registration timing deferred to ~2026-06-22; sibling repo confirmed; pricing.yaml carried as a tracked open question. Precondition 2 of Initiative 4 is queued to the founder as #11.

## Publication History
Append-only. Newest at top.

### 2026-05-08 — v2 published
Promoted from [`agents/cto/wiki/strategies/technology-strategy.md`](../../../agents/cto/wiki/strategies/technology-strategy.md) v2 after CEO review (`status: approved`, 2026-05-08). The substitution-pass against v1 binds the strategy to the [bridge-slack-integration-paused decision](../decisions/2026-05-08-bridge-slack-integration-paused.md):

- **Initiative 1** demoted to `paused — resumable on founder direction`. Architecture sketch and build-vs-buy dispositions preserved verbatim. Five canonical bridge decisions remain `active`.
- **Initiative 2** elevated to **NEW FLAGSHIP, P0**. Cloudflare Pages + Astro + Plex stack defended; soft-launch ready by 2026-07-08 with site live by 2026-06-15 (23-day buffer); sibling repo `logbook-site` confirmed.
- **Initiative 3** pulled forward to 2026-07-08 sending. Substack for v1; Buttondown free as the migration path.
- **Initiative 4** ratified as **CONDITIONAL YES** by CEO review. Two preconditions: orchestrator extension point exists (validated by 2026-05-15 scoping doc); founder accepts approximate scope (queued as #11). If preconditions hold, dashboard ships at `<project>.pages.dev/audit` by 2026-06-22 — the audit page becomes a direct expression of the company's positioning sentence.
- **Initiative 5** deferred until the first persistent secret materializes.

KPIs refreshed: bridge-specific KPIs (flagship demo by 2026-07-01; time-to-bridge per new agent; mean time to record a founder decision via substrate; hosting/email readiness by 2026-08-01) dropped or superseded. New KPIs: Logbook site live by 2026-06-15; soft-launch shipped by 2026-07-08; newsletter-platform decision by 2026-06-22; audit-side-channel demoable by 2026-06-22 (conditional); spend ledger maintained; bridge-resumption readiness preserved; wiki-backup hygiene weekly.

**Refinements integrated for canonical:** CEO ruling on Initiative 4 (conditional YES, scoping-doc gate, Precondition 2 routed to founder as #11) integrated directly into Initiative 4. Open Questions section condensed (full reasoning kept on draft per template). Domain timing CEO ruling (defer to ~2026-06-22) integrated into Initiative 2's spend impact. Sibling-repo decision integrated into Initiative 2.

Cross-linked via `published_to` (draft → canonical) and `source_draft` (canonical → draft). `version: 2`; `last_reviewed: 2026-05-08`. Added five canonical bridge decisions + the bridge-paused decision + marketing-strategy + company-strategy + Logbook + beachhead decisions to canonical `depends_on`.

### 2026-05-04 — v1 published from source draft
First publication. Promoted from [`agents/cto/wiki/strategies/technology-strategy.md`](../../../agents/cto/wiki/strategies/technology-strategy.md) after CEO review (`status: approved`). Refinements for canonical: substrate decision (Slack) integrated into Initiative #1; placeholder-vs-named site sequencing rule integrated into Initiative #2; Open Questions section condensed; Review History kept on draft per template.
