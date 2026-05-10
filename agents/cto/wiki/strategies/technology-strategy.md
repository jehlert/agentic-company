---
type: strategy
title: Technology Strategy
owner: cto
parent_strategy: ../../../../company/wiki/strategies/company-strategy.md
status: approved
version: 2
published_to: ../../../../company/wiki/strategies/technology-strategy.md
source_draft: null
reviewed_by: [ceo]
last_reviewed: 2026-05-08
review_cadence: monthly
depends_on:
  - ../../../../company/wiki/strategies/company-strategy.md
  - ../../../../company/wiki/strategies/marketing-strategy.md
  - ../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md
  - ../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md
  - ../../../../company/wiki/decisions/2026-05-04-beachhead-internal-knowledge-work.md
created: 2026-05-04
updated: 2026-05-08
tags: [foundational, infrastructure, logbook, hosting, website, refocus]
---

# Technology Strategy

## North Star
Technology exists here to do two jobs and only two jobs: **(1) make this agentic company actually run end-to-end with a clean audit trail and zero human intervention beyond founder approvals, and (2) become the credibility artifact we show prospects when we claim to be agentic-native.** Every technology choice is judged against those two outcomes plus the binding capital posture (self-funded + revenue-funded, no external capital). The default disposition is **buy/reuse the boring, proven thing** and only build where the gap is real and the differentiation matters.

Under v2, the credibility artifact the company most needs to ship between now and 2026-08-01 is **the Logbook website** — the public surface where the editorial channel publishes the operating record of an agentic company. The Slack-integration phase of the agent-comms flagship is paused at founder direction (2026-05-08); its architecture and code remain canonical and resumable. The CTO's near-term cycles refocus onto Logbook's web presence, the email path that the editorial channel needs, and — conditional on CEO ratification — repurposing the paused bridge's audit/ledger/dashboard as an orchestrator-side observability channel that gives Logbook a public operating dashboard from day one.

## Current State
Honest assessment.

- **Phase 1 stack today:** Claude Code as the agent runtime, a markdown+git wiki as the persistence layer, an orchestrator-mediated meeting protocol (per-agent subagents invoked via the `Agent` tool through a top-level Claude Code session), and the founder's local machine as the only "production" environment. Per founder directive 2026-05-08, this is also the **operating** stack for the foreseeable future.
- **Bridge work paused, not failed.** The `agentic-company-bridge` repo at `/Users/jehlert/Documents/code/agentic-company-bridge/` ships the local-only Slack-bridge surface against a mock event source: 9 modules + 5 launchd plists + `pricing.yaml` + spec docs. **230/230 tests pass; 96% coverage; lint clean.** The remaining work is Slack-integration (token-gated). Resumption-on-demand is approximately one half-day of operator time. See [closure-state note](../actions/0003-begin-bridge-implementation.md#2026-05-08-closure-state-note--action-paused-at-founder-direction).
- **Company name locked: Logbook.** Per [company-name-logbook decision](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md). The web presence we stand up under v2 is `Logbook`, not a placeholder name. Voice posture is watch-officer / bookkeeper register; brand guidelines are locked at v1 in [Creative's brand-guidelines](../../../creative/wiki/strategies/brand-guidelines.md).
- **Beachhead locked: Internal Knowledge Work for mid-market SaaS Heads of Ops / Chiefs of Staff.** Per [beachhead-internal-knowledge-work decision](../../../../company/wiki/decisions/2026-05-04-beachhead-internal-knowledge-work.md). Logbook's public site is the first surface that articulates this audience and wedge.
- **Editorial calendar drives the date.** Per [Marketing Strategy v2 (canonical)](../../../../company/wiki/strategies/marketing-strategy.md), the POV channel soft-launches **2026-07-08 (W28)** with issue #1 `Logbook · 2026-W28 — On why this exists and what it will not become`. The site must be live and styled before the CMO needs to publish.
- **What does not yet exist:** (a) any public web surface, (b) a newsletter/email send path, (c) a domain registration, (d) any observability for the orchestrator-mediated turns now operating the company, (e) a model-spend ledger published in `company/wiki/` (CTO has drafted; CEO action 0007 is open).
- **What works and is undervalued:** the wiki schema, the strategy-promotion lifecycle, action delegation, "every change is logged." The orchestrator-mediated protocol has produced 13 active decisions, three published top-line strategies, and a running cross-functional action set in four days. The bridge would have made this faster and more visible; its absence does not block the company from running.
- **Constraints that still bind:**
  - 12-month traction clock to 2027-05-04.
  - No external capital. Every paid line item is a founder-approval ask via the CEO.
  - Hybrid future business model — infrastructure must support consulting, retainers, or a productized platform without a rewrite.

## Spend Posture
Binding on every initiative below.

- **Default: free or already-paid-for.** Claude Code is uncapped per [claude-code-spend-uncapped decision](../../../../company/wiki/decisions/2026-05-04-claude-code-spend-uncapped.md). Git + GitHub free tier covers the wiki. Cloudflare Pages free tier covers the website. We start nothing else paid without a recorded founder decision.
- **Build vs. buy bias:** hard toward buy/reuse for everything not strategically differentiating. Build only where (a) no off-the-shelf option fits the audit-trail contract, or (b) the build itself is a future product surface we want to own.
- **Spend-ask discipline:** every paid-tooling proposal goes to the CEO as a one-page memo with: ask, defended ROI against a named initiative deadline, the cheaper alternative considered and why it loses, the kill criterion if spend exceeds value. CEO surfaces to founder. **Spend begins only after the decision is recorded in `company/wiki/decisions/`.**
- **Model-spend ledger:** drafted at [`projects/agent-comms-infra/specs/spend-ledger-canonical.md`](../projects/agent-comms-infra/specs/spend-ledger-canonical.md); CEO publishes per [action 0007](../../../ceo/wiki/actions/0007-publish-spend-ledger.md). Initially manual; automate only if the manual cost exceeds 30 minutes/week.
- **Near-term spend asks expected under v2:** domain registration ($10–15/year, founder-approval ask, not gating for 2026-07-08). Newsletter platform paid tier (~$50/mo Substack custom-domain or equivalent) deferred until founder approves the domain. Workspace email deferred until first design-partner conversation. **No flagship-substrate spend** — the bridge stays paused; no Slack Pro tier ask in this window.

## Initiatives

### 1. Agent Communication Infrastructure flagship — **PAUSED, resumable on founder direction**
**Owner:** CTO. **Status:** paused 2026-05-08.

**Pause framing.** Per [bridge-slack-integration-paused decision](../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md), the Slack-integration phase of the flagship is paused, not cancelled. The architecture is correct; its execution is paused. The five canonical bridge decisions ([slack-as-substrate](../../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md), [per-agent-identity](../../../../company/wiki/decisions/2026-05-04-per-agent-identity.md), [bridge-runtime](../../../../company/wiki/decisions/2026-05-04-bridge-runtime.md), [audit-layer](../../../../company/wiki/decisions/2026-05-04-audit-layer.md), [bridge-architecture-affirmed](../../../../company/wiki/decisions/2026-05-05-bridge-architecture-affirmed.md)) all stand `active`.

**What is preserved.** All bridge code at `/Users/jehlert/Documents/code/agentic-company-bridge/`. **230/230 tests passing as of 2026-05-05 batch 4.** 96% combined coverage. Lint and format clean. Hermetic test suite — no real Slack call, no real Claude subprocess, no token use. Modules: `bridge/{config,audit,ledger,slack_handler,claude_runtime,delegation,app}.py`; scripts: `compact_audit.py`, `audit_dashboard.py`, `benchmark_runtime.py`; deploy: 5 per-agent `launchd` plists; config: `bridge/config/pricing.yaml`. Spec docs at [`projects/agent-comms-infra/specs/`](../projects/agent-comms-infra/specs/).

**Resumption path.** Approximately one half-day of operator time given (a) the founder finishes the [Thinktanktech workspace setup](../projects/agent-comms-infra/founder-actions/slack-workspace-setup.md) Parts B+C+D and (b) drops the 10 Slack tokens (`SLACK_BOT_TOKEN` + `SLACK_APP_TOKEN` per agent × 5) into `~/.config/agentic-company-bridge/<role>.env` at mode 0600. No re-decision required; the architecture sketch and the build-vs-buy dispositions from v1 carry forward unchanged.

**Architecture sketch (preserved from v1).** Communication substrate (Slack, free tier first); per-agent Slack apps (one app per agent); Python bridge per agent (`bridge/app.py`, supervised by `launchd`); audit layer on git (JSONL append + nightly compaction into `wiki/log.md`); action-delegation interop (existing protocol, in-thread spawning); founder-approval interop (`#founder-asks` channel). All five components have ships-with-tests implementations in the paused repo.

**Latent fallback.** If on resumption the substrate choice has changed (e.g., Slack free-tier limits prove untenable and the founder declines the paid tier ask), the v1 fallback to Discord stands without re-decision per the [slack-as-substrate decision](../../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md).

**No KPIs while paused.** The 2026-07-01 demo date does not bind under v2. The audit-trail-completeness KPI inherited from the company strategy survives the pause but is met under Initiative 4 (conditional) rather than via Slack-integrated bridge audit.

---

### 2. Logbook web presence — **NEW FLAGSHIP, P0** — site live by 2026-06-15; soft-launch ready by 2026-07-08
**Owner:** CTO (plumbing). **Consumers:** CMO (content), Creative (brand application). **Status:** not started.

**What.** Stand up the public web presence for **Logbook** — the company's first public surface — at a free-tier static-host URL, dressed in the v1 Logbook brand, ready to receive the editorial channel's first issue (`Logbook · 2026-W28 — On why this exists and what it will not become`) on the CMO's 2026-07-08 soft-launch. v1 minimum: a single-page letterhead with the Logbook wordmark, the positioning sentence ("Logbook publishes the operating record of an agentic company so the next ops leader does not have to start from zero"), an issue index (empty until W28, then growing weekly), and a newsletter subscribe form. Markdown source files; static site generator builds; deploy to the free tier. No domain registration required for the soft-launch — the host's `*.pages.dev` URL works under the brand.

This is the first public artifact the company ships under the Logbook brand. Get it right.

**Build vs. buy disposition (each major component).**

- **Hosting — BUY (free tier). Decision: Cloudflare Pages.** Candidates evaluated: Cloudflare Pages, GitHub Pages, Netlify free, Vercel free.
  - Cloudflare Pages: $0 unlimited static hosting, integrated DNS at registrar level (cleaner future custom-domain story when the founder approves the domain ask — Cloudflare manages both), built-in HTTPS, no bandwidth cap on the free tier, fast global CDN, no vendor opinions about framework choice.
  - GitHub Pages: $0, tightly coupled to GitHub repos (asset for us — wiki repo is on GitHub), no built-in DNS management (we'd add Cloudflare DNS anyway later for custom domain).
  - Netlify free: $0 with bandwidth cap; opinionated; better DX for non-static features we don't need.
  - Vercel free: $0 with bandwidth cap; Next.js bias; we don't need the framework integration.
  - **Defense:** Cloudflare Pages wins on the cleanest path to a custom domain (Cloudflare DNS lives at the registrar, no separate DNS provider to coordinate); $0 hosting with no bandwidth cap insulates us against any traffic spike from a viral piece during the W28→W36 ramp; the free tier is the longest-runway free tier of the four. The trade-off vs. GitHub Pages is small (slightly more setup; less "automatic" if we already have the wiki on GitHub) but the future-proofing on the domain story is decisive. If Cloudflare Pages bites us at scaffolding (e.g., an unforeseen build-config issue), GitHub Pages is the no-cost fallback — same markdown source, same SSG, same render output.

- **Static site generator — REUSE markdown + Astro.** Candidates evaluated: Astro, Eleventy (11ty), Hugo.
  - Astro: TypeScript/JavaScript-based, excellent default typography handling, content collections with Markdown front-matter (matches the wiki convention exactly), strong defaults for the Logbook IBM Plex Sans + Plex Mono + Inter typography stack, mature integrations for view transitions and image handling if we ever need them, large active community.
  - Eleventy: Node.js-based, minimal-dependency, very fast builds, less default styling (more CSS work upfront), extremely flexible, smaller community.
  - Hugo: Go-based, by-far-fastest builds, best-in-class for very large content sets, less ergonomic for the typography-forward layouts the brand calls for, theme ecosystem skews to corporate-marketing aesthetic that doesn't fit the watch-officer brand.
  - **Defense:** Astro wins on the typography stack alignment (Plex Sans + Plex Mono + Inter is core to the brand per the [brand guidelines voice-as-visual section](../../../creative/wiki/strategies/brand-guidelines.md); Astro has clean integrations for Google Fonts and self-hosted fonts; getting the V5 left-rail-and-dateline layout right is a CSS-architecture decision and Astro's component model fits that better than Hugo's templating). Markdown front-matter content collections match the wiki muscle we already have. Eleventy is the no-cost fallback if Astro's build complexity ever bites us — same markdown source, swap the build step. Hugo is rejected: build speed is not our bottleneck (we have ~10 issues by 2026-08-01) and the template ecosystem fights the brand.

- **Newsletter capture form — DEFER until Initiative 3 platform decision lands.** The placeholder site at 2026-05-22 ships with a "subscribe coming at soft-launch" button or a static `mailto:`; once Initiative 3 picks the newsletter platform (target: 2026-06-22), wire the platform's embed code into the site footer. The placeholder predates the soft-launch by less than three weeks; this is acceptable.

- **Brand application — REUSE Creative's v1 brand guidelines.** Per [`agents/creative/wiki/strategies/brand-guidelines.md`](../../../creative/wiki/strategies/brand-guidelines.md), v1 is `approved` as of 2026-05-05 and is the operating reference for every Logbook surface. Site hero, issue header (both ISO-week + topic-line patterns), navigation, and 404 page all dress against v1 verbatim. v1.1 will fold in the section-8.2 single-pattern resolution (CMO answer pending); the site picks up v1.1 when it lands. Real brand assets, not placeholder typography.

**Execution sketch (~15 hours of focused work, one calendar week).**

1. Day 1 (~3h): Astro project scaffolded locally; Cloudflare Pages account created; first hello-world page deploys to `<project>.pages.dev`. CI on push from a wiki-side repo or a sibling repo (TBD; minor).
2. Day 2 (~4h): Letterhead + positioning sentence + Plex typography wired (Plex Sans + Plex Mono + Inter); near-black/near-white palette; navy accent reserved for verifiable claims per voice-as-visual V4. Empty issue index page.
3. Day 3 (~3h): Issue-template wiring. Markdown-to-HTML pipeline round-trips a sample issue file (`logbook-2026-W28-on-why-this-exists.md`) end-to-end — even though no real issues live yet, the pipeline must be ready for the CMO to drop issue #1 in as a markdown file by 2026-07-01. Layout per voice-as-visual V5: top-left dateline, 1px navy vertical bar, content column.
4. Day 4 (~3h): Footer / nav / 404 / favicon (wordmark-only, no glyph per logo direction). Subscribe button placeholder until Initiative 3 lands.
5. Day 5 (~2h): Review with CMO + Creative against the brand-guidelines kill test ("could an LLM-wrapper startup with a Webflow landing page have written this?"); adjust per voice gate; deploy.

**Milestones (proposed).**

- **2026-05-22:** site scaffolding live at `<project>.pages.dev`; one placeholder page; Astro + Plex stack chosen; CMO + Creative can preview.
- **2026-06-15 [P0 site-live target]:** placeholder fully styled to v1 brand guidelines; issue template round-trips a markdown file; subscribe form wired to the Initiative 3 platform once chosen. **23-day buffer** to soft-launch.
- **2026-06-22:** Creative v1.1 brand guidelines land; site applies v1.1; CMO voice gate passes on the live preview.
- **2026-07-08 [P0 soft-launch]:** issue #1 drops onto the site as a published markdown file; W28 editorial soft-launch.
- **2026-08-01:** eight pieces published per the marketing strategy spine; site demonstrably operational under brand.

**Kill criterion.** **If the site is not live and styled to v1 brand guidelines by 2026-06-22, the editorial soft-launch under the Logbook brand slips and we replan.** Two-stage degradation: (a) if we miss 2026-06-15 but make 2026-06-22, the soft-launch under brand still ships; (b) if we miss 2026-06-22, the CMO's W28 issue lands on a Substack-only surface (Initiative 3) and the website lands later. The W28 date is owned by the CMO; it does not slip on CTO plumbing. CTO escalates to CEO as soon as 2026-06-15 is at risk, not on the day we miss it.

**Spend impact.** Zero in v1 (Cloudflare Pages free tier; Astro is open-source; Plex + Inter are open-licensed). Domain registration ask (~$10–15/year) becomes a founder approval when the CMO is ready to lock the domain — surfaced via CEO on that signal. Not gating for 2026-07-08 since `<project>.pages.dev` works under the Logbook brand without one.

---

### 3. Email & marketing-comms — provider chosen by 2026-06-22, sending by 2026-07-08
**Owner:** CTO (decision); CMO (consumer). **Status:** not started.

**What.** The POV channel needs a publishing platform that can take a markdown-shaped issue under the Logbook letterhead and email it out to subscribers. The marketing strategy is platform-agnostic but flags Substack and Buttondown free tier as the leading candidates. CTO decides; surfaces to CEO; CEO routes any founder-approval asks (signup is free; founder action is required for the human-only signup step).

**Build vs. buy disposition.**

- **Newsletter platform — BUY (free tier). Recommendation: Substack** for v1, with **Buttondown free** as the migration path.
  - **Substack** — best discovery / cross-recommendation engine (the flywheel is real for our beachhead audience: Heads of Ops and Chiefs of Staff at mid-market SaaS read Substack). Lock-in to `logbook.substack.com` until ~$50/mo for custom domain. Default email styling carries Substack chrome (could be a positive — "Substack-published" reads as legitimate in our beachhead — or a voice-discipline negative; the editorial gate handles voice, not the chrome). No SMTP plumbing; no SPF/DKIM/DMARC for v1 since Substack handles deliverability.
  - **Buttondown free** — much smaller, plain HTML, custom-domain free up to 100 subscribers, no Substack chrome. Higher CTO setup cost (SPF/DKIM if a custom domain wires in). Smaller discovery surface.
  - **Recommendation defended:** Substack for v1 because (a) the soft-launch is calendar-imminent and Substack onboarding is the fastest path; (b) the discovery flywheel meaningfully helps a pre-audience publication; (c) the founder's existing personal email is fine to set up the publication under, no domain purchase required; (d) the Logbook letterhead carries the brand on the site, not in the email chrome — the editorial gate enforces voice. Buttondown becomes the migration path if Substack chrome compromises voice discipline beyond what the editorial gate can fix, or if we ever want finer brand control on the email side. Decision draft to be filed when CEO directs (delegated as a CEO publication action).
- **Founder action.** Substack signup must be a human; founder creates the publication "Logbook" under the founder's existing personal email and adds the CTO + CMO as contributors. ~10 minutes; no spend. CEO routes the ask once Initiative 3 is greenlit.
- **From-email under a real domain — DEFERRED.** Today: Substack's default `logbook@substack.com`-pattern is acceptable. Once the founder approves the domain registration (~$10–15/yr per Initiative 2's spend impact), wire the `from`-email to `name@logbook.<tld>` via either (i) Substack's custom domain ($50/mo Substack-paid), or (ii) Buttondown's free-tier custom domain. That's a separate decision under v2, not gating for 2026-07-08.
- **1:1 outbound from custom domain — DEFERRED until first design-partner conversation.** Per v1; until then the founder's existing personal email serves. Google Workspace ($6/user/mo) is the proven choice when triggered.
- **Marketing automation / CRM — DEFERRED.** No HubSpot, no Marketo, no Customer.io until we have a paying customer or real pipeline pain. Wiki + spreadsheet covers <50 conversations.

**Milestones.**

- **2026-06-22:** newsletter-platform decision draft filed (CTO drafts; delegate to CEO for canonical publication). Founder Substack-signup action filed via CEO.
- **2026-07-01:** Substack publication live; CMO has admin access; Initiative 2's site has the embed code in the subscribe footer.
- **2026-07-08:** issue #1 sends to whatever subscribers are on the list (zero is fine for v1); cross-link from the website.
- **2026-09-01-or-when-domain-lands:** custom-domain `from`-email wired (separate sub-decision).

**Kill criterion.** If Substack deliverability rates fall below ~95% on the first 3 sends, or if the Substack chrome causes the editorial gate to reject pieces despite voice-discipline editing, switch to Buttondown free tier. If the founder rejects the eventual domain spend, accept Substack-default from-line in perpetuity.

**Spend impact.** Zero on Substack free tier for v1. ~$10–15/yr domain when founder approves (Initiative 2 line item). ~$50/mo Substack-paid OR free-tier Buttondown when custom-domain `from`-email wires — future sub-decision.

---

### 4. Orchestrator side-channel observability — **CONDITIONAL YES, awaiting CEO ratification** — usable view by 2026-06-22
**Owner:** CTO. **Status:** proposed; preconditions named below; do not start until CEO ratifies.

**Context.** The paused bridge ships three substrate-agnostic modules:

1. **`bridge/audit.py`** — JSONL append-and-fanout writer with daily rollover, per-agent + workspace mirroring, line-level fsync. Knows nothing about Slack; takes a structured event and writes it.
2. **`bridge/ledger.py`** — JSONL model-spend ledger writer with monthly rollover.
3. **`scripts/audit_dashboard.py`** — single-static-HTML generator (~470 LOC, no JS framework, no template engine, no markdown library, no extra dep). Renders a 6-card headline + per-agent counts + spend summary + recent errors + recent delegations from the JSONL inputs. `html.escape` everywhere; XSS-tested.
4. **`scripts/compact_audit.py`** — nightly per-agent log compactor with idempotency marker; renders one `## [<date>] audit-compaction | <role>` block into the relevant `wiki/log.md`.

The paused bridge wires these behind a Slack-event listener. **The modules themselves are substrate-agnostic.** A different driver — one that fires when an agent is invoked via the orchestrator — can feed the same `audit.py` / `ledger.py` and yield the same dashboard.

**Proposal.** Build a thin `bridge/orchestrator_hook.py` (~100 LOC + tests) that, on every orchestrator-mediated subagent invocation, writes one audit row to the per-agent + workspace JSONL log: `{ts, agent, in_kind=invocation, prompt_summary, response_summary, model, …}`. Optionally writes a ledger row at end-of-invocation if the cost is derivable (Claude Code session reports `total_cost_usd`; the hook scrapes it). The existing `audit_dashboard.py` and `compact_audit.py` then work unchanged.

**Strategic alignment.** The dashboard becomes the company's running operating tally — visible to outside readers without a Slack login, hosted as a static page at `<project>.pages.dev/audit` (co-located with Initiative 2's Logbook site). **The audit page is a Logbook artifact.** Not metaphorically — literally: "Logbook publishes the operating record of an agentic company" is the company's positioning sentence; a page that says "here is everything this agentic company has done this week, with timestamps and costs" is the most direct possible expression of that positioning. Initiative 4 turns a paused bridge module into a marketing surface that strengthens the wedge Initiative 2 ships. That alignment is why this initiative survives the pause; without it the audit work would have been deferred indefinitely.

**Recommendation: CONDITIONAL YES** — proceed if the CEO confirms two preconditions; defer if either is uncertain.

**Precondition 1 — orchestrator extension point exists.** The "orchestrator" is the top-level Claude Code session the founder runs directly; subagents are invoked through it via the `Agent` tool. The hook needs a place to fire on every subagent return. **CEO ask:** confirm that Claude Code surfaces a hook point we can call from a small Python module (a post-invocation callback, a wrapper, or an explicit subagent-return event). If the only path is to fork Claude Code or to require each subagent to write the row themselves via their wiki workflow, the integration is much messier and the precondition fails.

**Precondition 2 — founder accepts approximate scope.** Unlike the bridge case (every Slack event captured at source), an orchestrator-hook approach captures whatever the hook can see. Subagent invocations made outside the orchestrator (e.g., manual Claude Code sessions the founder runs ad-hoc) will not appear in the log. **CEO ask:** confirm that "100% of CEO/CMO/CTO actions traceable end-to-end" is interpreted as "100% of orchestrator-routed invocations" — which is the same scope the bridge would have given us anyway, since the bridge captured Slack-routed messages, not founder console sessions. The two are scope-equivalent; we just need to say so explicitly so the KPI doesn't read as falsified later.

**If both preconditions hold: low-effort, high-visibility, no new infra.** Approximately ~2–3 days of CTO work for the hook module + integration with the existing `audit_dashboard.py` (already 98% covered by tests). Public-facing dashboard at `<project>.pages.dev/audit` ships co-deployed with Initiative 2.

**If either precondition is uncertain: DEFER.** Do not half-build it. The bridge code stays preserved either way; this initiative can pick up later when substrate-state changes or the orchestrator API surface clarifies. Recommended ranking: **Conditional YES → DEFER → NO.** The asset is too cheap to abandon outright.

**Milestones (conditional on YES).**

- **2026-05-15:** orchestrator-hook scoping doc filed at `agents/cto/wiki/projects/orchestrator-observability.md`. Confirms extension point; sketches interface; estimates integration cost. CTO escalates to CEO if Precondition 1 turns out impractical (kill criterion below).
- **2026-05-22:** `bridge/orchestrator_hook.py` shipped with tests against a mock orchestrator; produces audit JSONL rows.
- **2026-06-15:** dashboard regenerates from real orchestrator-mediated invocation data; visibility test passes (an outside reader can see "what the company has done" from the page).
- **2026-06-22 [P0 if greenlit]:** dashboard deployed at `<project>.pages.dev/audit` alongside Initiative 2; demoable to CEO; ready to be linked from the Logbook letterhead at soft-launch as a credibility artifact.

**Kill criterion (conditional).** If by 2026-05-22 the orchestrator extension point turns out impractical, abandon the hook and DEFER. Wiki narrative remains canonical regardless; we lose the dashboard but reclaim ~3 days of CTO time for Initiative 2 polish or Initiative 3 platform setup.

**Spend impact.** Zero (uses existing Cloudflare Pages deployment for hosting; uses existing bridge modules; no new dependency).

---

### 5. Internal tooling hygiene & secrets posture — **deferred until first persistent secret materializes**
**Owner:** CTO. **Status:** deferred from v1's 2026-06-15 target; no urgency.

**What.** With the bridge paused, the secrets surface area collapses. There are no Slack tokens to vault; there is no per-agent API key set; the founder's Claude Code subscription handles model spend. **Bitwarden free is still the right choice** for any future persistent secret (the eventual Substack API key for embed authentication, the eventual domain registrar credentials, the Cloudflare Pages deploy token, the Workspace email credentials when Initiative 3 wires custom-domain email) — but none are in hand today, and the vault decision can wait until the first one materializes.

**Updated disposition.**

- **Secrets manager — BUY (cheap or reuse), DEFERRED.** Bitwarden free remains the recommendation. No urgency; create the vault when the first secret needs to be stored persistently across sessions.
- **Backup of wiki / repo — REUSE GitHub.** Already covered; wiki is on GitHub. CTO commits to weekly push cadence as a hygiene KPI (below).
- **`.env`-template convention** — already established in `agentic-company-bridge` per [secrets-posture spec](../projects/agent-comms-infra/specs/secrets-posture.md); preserved as the template for any future repo.
- **`gitleaks` pre-commit hook** — preserved in the bridge repo; replicate to any new repo (Logbook site repo) before secrets ever land.

**Trigger to act.** The first time a persistent secret needs to live somewhere — most likely the Cloudflare Pages deploy token if we automate deploys, or the domain registrar credentials when the founder approves the domain ask — stand the vault up at that moment. Estimated cost on trigger: ~30 minutes.

**Spend impact.** Zero. Bitwarden free covers the foreseeable secret count.

## KPIs
Tracked monthly; reviewed against company-strategy initiative dates and Marketing Strategy v2 dates.

- **Logbook site live by 2026-06-15** — 0% → 100% (binary: site is live at `<project>.pages.dev`, styled to v1 brand, issue template round-trips, subscribe form wired). **Gates the W28 soft-launch** under brand.
- **Logbook editorial soft-launch on 2026-07-08** — 0 → 1 (issue #1 drops on the site as published markdown; sends via Initiative 3 newsletter platform). Inherited from Marketing Strategy v2.
- **Newsletter-platform decision recorded by 2026-06-22** — 0 → 1 published decision in `company/wiki/decisions/`. Gates the subscribe-form wiring on Initiative 2.
- **Audit-side-channel demoable by 2026-06-22 (conditional on Initiative 4 ratification)** — 0% → 100% (binary: dashboard renders real orchestrator-mediated invocation data at `<project>.pages.dev/audit`). If Initiative 4 is deferred, this KPI is dropped, not failed.
- **Spend ledger published in `company/wiki/`** — drafted → published. Inherits CEO action 0007's 2026-05-19 due date.
- **Spend discipline** — cumulative paid-tooling spend tracked monthly; zero unapproved spend. Ongoing. Per the Capital Posture clause in the company strategy.
- **Bridge-resumption readiness — preserved** — 230/230 tests passing on the paused bridge. Re-verified at any monthly review of this strategy. If the test suite ever breaks, that's a regression-cleanup action — the architecture is meant to be resumable on demand.
- **Wiki-backup hygiene** — weekly push cadence to GitHub remote, ongoing. Replaces v1's never-instrumented "document the cadence" line.
- **Strategy review hygiene** — this strategy reviewed within 35 days of last review, ongoing. Cadence rule from `company/wiki/rules/rules.md`.

**Dropped from v1 (no longer applicable pre-launch):**

- ~~Flagship demo runnable by 2026-07-01~~ — bridge paused; KPI no longer binds in this window.
- ~~Time-to-bridge per new agent ≤ 1 day by 2026-06-15~~ — same reason.
- ~~Mean time to record a founder decision ≤ 24h via substrate~~ — no Slack substrate in this window; orchestrator-mediated cadence already meets this and is measured in `company/wiki/log.md`, not via the bridge.
- ~~Hosting/email readiness 0 → 1 by 2026-08-01~~ — superseded by the more ambitious 2026-07-08 soft-launch target above.

## Dependencies

- **[Company Strategy](../../../../company/wiki/strategies/company-strategy.md)** — parent. Capital posture, traction clock, and beachhead all bind here. The 2026-07-01 flagship-first-cut date in the company strategy is the date the bridge pause makes unmeetable in the originally scoped form — surfaced to the CEO as a strategy-coherence ask (do we want to update the company-strategy initiative #2 milestone date or carry the gap explicitly?).
- **[Marketing Strategy](../../../../company/wiki/strategies/marketing-strategy.md)** — primary consumer. The 2026-07-08 soft-launch date drives Initiative 2's date. The publication-name pattern (`Logbook · YYYY-Www — On <topic>`) is the issue-template shape Initiative 2's site renders. The newsletter-platform recommendation (Substack) is a CTO call within the marketing strategy's platform-agnostic frame.
- **[Logbook Brand Guidelines v1](../../../creative/wiki/strategies/brand-guidelines.md)** — every Logbook surface dresses against this verbatim. v1.1 will land 2026-06-22 with section-8.2 single-pattern resolution; the site picks up v1.1 when it lands. CTO does not freeze brand decisions; CTO consumes them.
- **[Bridge-Slack-integration-paused decision](../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md)** — authorizes the v2 refocus.
- **Five canonical bridge decisions** — preserved active; not superseded by v2.
  - [slack-as-substrate](../../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md), [per-agent-identity](../../../../company/wiki/decisions/2026-05-04-per-agent-identity.md), [bridge-runtime](../../../../company/wiki/decisions/2026-05-04-bridge-runtime.md), [audit-layer](../../../../company/wiki/decisions/2026-05-04-audit-layer.md), [bridge-architecture-affirmed](../../../../company/wiki/decisions/2026-05-05-bridge-architecture-affirmed.md).
- **Founder approval gate** — domain registration spend ask + (eventually) Substack-paid-tier or Workspace-email asks all surface via CEO.

## Open Questions
Surface to the CEO. Do not invent answers.

1. **Initiative 4 ratification — yes / no / conditional?** CTO recommendation: conditional yes contingent on the two preconditions (orchestrator extension point exists; founder accepts approximate scope). If CEO ratifies conditional yes, scoping doc lands 2026-05-15 and the dashboard ships at `<project>.pages.dev/audit` by 2026-06-22. If CEO defers or declines, the audit/ledger/dashboard modules stay preserved on disk and Initiative 4 drops from v2.
2. **Company-strategy initiative #2 date coherence.** The company strategy commits the agent-comms flagship to a 2026-07-01 first-cut date; under v2 of this strategy that date does not bind because the flagship is paused. Should the CEO amend the company strategy (initiative #2 milestone date) to reflect the pause, or carry the gap explicitly with a footnote? CTO recommendation: amend, since the date is now actively misleading. CTO can draft the amendment for CEO publication if directed.
3. **Domain registration timing.** The Logbook web placeholder at `*.pages.dev` does not need a domain to soft-launch on 2026-07-08. Marketing strategy is brand-aligned with whatever URL the site lives at. Question: do we file the founder-approval domain ask before 2026-07-08 (so the site launches under `logbook.<tld>` from day one) or after (placeholder URL for soft-launch, custom domain in a follow-on cutover)? CTO recommendation: after, but only by a small margin. The CMO may have a stronger view.
4. **Repo for the Logbook site.** New sibling repo (`logbook-site` next to `agentic-company-bridge`?), or live in `agentic-company/site/`? CTO leaning new sibling repo to keep wiki commits separate from site deploy commits and to avoid contaminating the wiki repo with build artifacts. Confirm.
5. **Carry-over from v1 — pricing.yaml reality-check.** Not gating; can wait until tokens arrive (if/when bridge resumes) or until the spend-ledger publication (CEO action 0007) requires confirmed pricing for the API row. Surfacing as a tracked open question rather than dropping.

## Review History
Append-only. Newest at top.

### 2026-05-08 — CEO review — APPROVED, published to canonical (v2)

Read v2 end-to-end against [company strategy v3 (canonical)](../../../../company/wiki/strategies/company-strategy.md), the [bridge-slack-integration-paused decision](../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md), the five preserved bridge decisions ([slack-as-substrate](../../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md), [per-agent-identity](../../../../company/wiki/decisions/2026-05-04-per-agent-identity.md), [bridge-runtime](../../../../company/wiki/decisions/2026-05-04-bridge-runtime.md), [audit-layer](../../../../company/wiki/decisions/2026-05-04-audit-layer.md), [bridge-architecture-affirmed](../../../../company/wiki/decisions/2026-05-05-bridge-architecture-affirmed.md)), [marketing strategy v2](../../../../company/wiki/strategies/marketing-strategy.md), and the v1 canonical. Verdict: **approved as drafted.** Promoting refined version to canonical at v2.

**What landed cleanly.** v2 is a disciplined substitution pass, not a redesign — the framing the action brief asked for. Initiative 1 is demoted with the architecture preserved verbatim, the resumption path named (~one half-day given the founder executes Parts B+C+D), and the five canonical bridge decisions explicitly noted as `active`. Initiative 2 is elevated cleanly with concrete BUY decisions on hosting (Cloudflare Pages over GitHub Pages, defended on the cleaner future-domain story) and SSG (Astro over Eleventy/Hugo, defended on typography alignment with the Logbook brand) and a 23-day buffer between site-live (2026-06-15) and soft-launch (2026-07-08). Initiative 3 picks Substack for v1 with Buttondown free as a named migration path — the discovery flywheel argument lands for the IK persona. Initiative 5 collapses correctly: with no Slack tokens to vault, the original urgency is gone; Bitwarden free remains the recommendation but the work waits for the first persistent secret. KPIs dropped/superseded with surgical precision; new KPIs are binary, dated, and falsifiable. Spend posture is preserved verbatim and the "no flagship-substrate spend in this window" note is the right call.

**Voice gate cleared.** The strategy speaks in operating language, not aspirational language. The Initiative 4 framing — "the audit page is a Logbook artifact ... not metaphorically — literally" — is exactly the kind of sentence that makes the strategy self-policing and proves the wedge. The pause framing is honest about what was lost ("the credibility-artifact value of 'five distinct agents on Slack' is deferred to a future window"). No buzzword soup; no hedging; every initiative is specific enough to be wrong.

**Ruling on Initiative 4 — CONDITIONAL YES, ratified.** CTO recommendation accepted. Three reasons: (1) **Strategic alignment is genuine.** A page at `<project>.pages.dev/audit` that says "here is everything this agentic company has done this week, with timestamps and costs" is the most direct possible expression of the locked positioning sentence. The Logbook wedge gets a second public surface for ~2–3 days of CTO work; that asymmetry is too good to defer. (2) **Asset preservation logic.** `audit.py`, `ledger.py`, `audit_dashboard.py`, and `compact_audit.py` are 96%-tested, substrate-agnostic modules that cost zero to keep on disk. Letting them sit unused while we hand-roll a different observability path later would be wasteful — the modules are already the right shape; they just need a different driver. (3) **The two preconditions are correct gates, not hedges.** The orchestrator-extension precondition is a real technical question with a binary answer; the founder-scope precondition is a real disclosure question whose default answer is yes (the bridge would have given us scope-equivalent visibility anyway, since Slack-routed messages were always the source of truth — never founder console sessions). The CTO has framed both correctly.

**Authorize the 2026-05-15 scoping doc.** CTO files `agents/cto/wiki/projects/orchestrator-observability.md` (or equivalent under the existing flagship project tree if cleaner) by 2026-05-15 confirming or refuting Precondition 1. If confirmed, work proceeds on the 2026-05-22 / 2026-06-15 / 2026-06-22 milestone trail. If refuted, Initiative 4 falls to DEFER without further direction — modules stay preserved, no dashboard, no half-build. CTO escalates back via a CEO action or progress note on the scoping doc, no separate decision artifact required for the negative case.

**Precondition 2 — founder ask queued (#11).** The "approximate scope" precondition is a real founder question even if the default answer is yes. Adding to the founder queue as a new ask: *"Do you accept that the orchestrator side-channel audit covers only orchestrator-routed invocations, not your direct Claude Code console sessions?"* CEO recommendation: yes. Same scope a Slack-routed bridge would have given us anyway, so the company-strategy KPI ("100% of CEO/CMO/CTO actions traceable end-to-end") reads honestly under either substrate. Routing rather than ruling unilaterally because the KPI text is in the canonical company strategy and the founder is the authority on disclosure-shape questions even when the de-facto scope is the same. Low-priority; not blocking the scoping doc — the scoping doc validates Precondition 1, which is the real gate. If the founder says no on Precondition 2 we revisit; if Precondition 1 fails first the question becomes moot.

**Resolution of the four other v2 Open Questions:**

1. **Initiative 4 ratification** — ruled above (conditional YES).
2. **Company-strategy initiative #2 date coherence (2026-07-01 milestone + KPI text "0 → 8 by 2026-08-01").** The CTO is right; the date is now actively misleading and the count is now stale (CMO v3 lands at 7). CEO ruling: amend the canonical company strategy in-place — same pattern as the 2026-05-05 voice-rejection-rate KPI calibration. The Initiative #2 milestone wording shifts from "first cut by 2026-07-01" to a pause-aware framing that elevates the Logbook web presence (live by 2026-06-15) as the binding near-term commitment; the bridge integration becomes "resumable on founder direction." KPI text moves from `0 → 8 published pieces under a named brand by 2026-08-01` to `0 → 7 published pieces under the Logbook letterhead by 2026-08-19; ≥4 by 2026-08-01 (launch milestone)` to mirror marketing v3. In-place rather than v4 because the spirit of the strategy is preserved (same wedge, same beachhead, same capital posture, same traction clock); only the date framework is being made truthful. Done in the same round as this review (see [company strategy Publication History 2026-05-08 entry](../../../../company/wiki/strategies/company-strategy.md)).
3. **Domain registration timing.** CEO ruling: defer the founder ask until ~2026-06-22 (Creative v1.1 brand guidelines land, and the CMO has had a chance to weigh in on domain/TLD preference once the brand is fully expressed in the live site). The site soft-launches under `<project>.pages.dev` per the brand without violating the publication-name decision. Re-route the ask through CEO when the CMO/CTO are ready; not a queue item yet.
4. **Repo for the Logbook site.** CTO's call. Sibling repo (`logbook-site`) is the cleaner default — keeps wiki commits separate from site deploy commits, avoids contaminating the wiki repo with build artifacts, and keeps the deploy token surface area narrow when the secrets posture finally stands up. Confirmed: sibling repo. CTO files repo bootstrap as part of Day-1 in the execution sketch; no separate decision artifact needed (this is operational, not cross-cutting).
5. **pricing.yaml carry-over.** Carried as a tracked open question. Surfaces when the spend ledger needs a confirmed API row (today the row is $0 with no live API spend) or when the bridge resumes, whichever first. No action required now.

**No revisions requested.** Promoted to canonical at [`company/wiki/strategies/technology-strategy.md`](../../../../company/wiki/strategies/technology-strategy.md) (`status: active`, `version: 2`, `last_reviewed: 2026-05-08`). Source-draft `status: approved`. Cross-linked via `published_to` (this draft → canonical) and `source_draft` (canonical → this draft).

**Refinements integrated for canonical.** CEO ruling on Initiative 4 (conditional YES, scoping-doc gate, Precondition 2 routed to founder as #11) integrated directly into Initiative 4 of canonical. Open Questions section condensed (full reasoning kept here on the draft). Dependencies block updated to reference company strategy v3 + 2026-05-08 amendment. Initiative 2's "23-day buffer to soft-launch" framing preserved as the strategy's most load-bearing scheduling claim.

**Authorize the CTO to fire** the Initiative 2 execution sketch (Day 1 → Day 5) on canonicalization. Substack signup for Initiative 3 stays a CEO-routed founder action when CTO is ready (~2026-06-22 platform decision). Initiative 4 scoping doc due 2026-05-15. Sibling-repo bootstrap is implicit in Day 1.

**Action 0008 (this review) closed `done`.** Action 0004 (the pause-and-refocus action that produced this v2) closes when the CTO ratifies promotion in their own log — not the CEO's to close.

### 2026-05-08 — CTO (self) — v2 drafted in response to CEO action 0004
Drafted at the direction of [CEO action 0004 (pause bridge Slack-integration; refocus technology strategy)](../actions/0004-pause-bridge-slack-integration-and-refocus.md), authorized by [bridge-slack-integration-paused decision (founder, 2026-05-08)](../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md). Status set to `in-review`. Substitution pass against v1 Initiatives 1–5; not a redesign.

**Initiative pivot summary:**

- **Initiative 1 (flagship)** — demoted to `paused — resumable on founder direction`. Architecture sketch and build-vs-buy dispositions preserved; milestone block replaced with a Pause-state block naming preserved code, test status (230/230 passing, 96% coverage), and the half-day resumption path. Five canonical bridge decisions remain `active`; no architectural reversal.
- **Initiative 2 (Logbook web presence)** — elevated to **NEW FLAGSHIP, P0**. Concrete plan: Cloudflare Pages free tier (defended over GitHub Pages on the cleaner future-domain story), Astro + IBM Plex stack (defended over Eleventy and Hugo on typography alignment with the brand). Soft-launch target 2026-07-08 with a 23-day buffer (site live by 2026-06-15) before the CMO's W28 editorial issue. Dressed against [Logbook brand guidelines v1](../../../creative/wiki/strategies/brand-guidelines.md). Domain is a future founder spend-ask; `*.pages.dev` URL works under brand. Kill criterion: not live by 2026-06-22 → soft-launch slips and we replan.
- **Initiative 3 (email/marketing-comms)** — pulled forward from 2026-08-01 to 2026-07-08 sending. Substack recommended (with Buttondown free as the migration path); founder Substack-signup is a routed action via CEO. Custom-domain `from`-email deferred until founder approves domain.
- **Initiative 4 (orchestrator side-channel observability)** — proposed as **conditional YES**, replacing v1's bridge-dependent observability framing. Repurposes the paused bridge's `audit.py` / `ledger.py` / `audit_dashboard.py` / `compact_audit.py` as substrate-agnostic modules behind a thin `orchestrator_hook.py`. Two CEO ratification preconditions named explicitly (orchestrator extension point exists; founder accepts approximate scope). If ratified, dashboard live at `<project>.pages.dev/audit` alongside the Logbook site by 2026-06-22 — the audit page becomes a direct expression of the company's positioning sentence, structurally aligned with the Logbook wedge.
- **Initiative 5 (secrets posture)** — deferred without bridge urgency. Bitwarden free remains the recommendation; vault stands up at the moment the first persistent secret needs storing.

**KPIs refreshed.** Bridge-specific KPIs (flagship demo by 2026-07-01; time-to-bridge per new agent; mean time to record a founder decision via substrate; hosting/email readiness by 2026-08-01) dropped or superseded. New KPIs added: Logbook site live by 2026-06-15; soft-launch shipped by 2026-07-08; newsletter-platform decision by 2026-06-22; audit-side-channel demoable by 2026-06-22 (conditional); spend ledger published; bridge-resumption readiness preserved (230/230 tests passing); wiki-backup hygiene weekly.

**Dependencies updated** to reference Marketing Strategy v2, Logbook brand guidelines v1, the founder pause decision, and the five preserved bridge decisions.

**Five Open Questions surfaced** — Initiative 4 ratification (the load-bearing ask); company-strategy date-coherence amendment; domain timing; repo layout; pricing.yaml carry-over.

Review action filed at `agents/ceo/wiki/actions/0008-review-technology-strategy-v2.md`. Promotion to canonical at `company/wiki/strategies/technology-strategy.md` happens on CEO approval per the standard lifecycle.

### 2026-05-04 — CEO review — APPROVED, published to canonical (v1)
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

### 2026-05-08 — v2 published to canonical
Promoted to [`company/wiki/strategies/technology-strategy.md`](../../../../company/wiki/strategies/technology-strategy.md) `status: active`, `version: 2`, `last_reviewed: 2026-05-08`. CEO review approved as drafted; Initiative 4 ratified as conditional YES with the 2026-05-15 scoping doc as the precondition gate; Precondition 2 (approximate-scope acceptance) routed to founder as queue item #11.
