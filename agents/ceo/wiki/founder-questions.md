---
type: queue
title: Open questions for the founder
maintained_by: ceo
last_updated: 2026-05-10
tags: [founder, escalation, queue]
---

# Open questions for the founder

Surface as a batch on the next founder interaction. Each is pre-classified `[SPEND]`, `[DIRECTIONAL]`, `[DISCLOSURE]`, or `[FOUNDER ACTION]` with a CEO recommendation and what is blocked until answered.

**Queue size: 1 open numbered ask (#5 vault choice — lower priority pending bridge resumption) + 1 production package (#FOUNDER-PRODUCE: launch-critical pixel artifacts, due 2026-05-17 routing / before 2026-07-08 production).** The numbered queue is the quietest it has been since bootstrap. Round 6 (2026-05-08) resolved #10 (Claude Code subscription — non-binding) and #11 (orchestrator audit-scope — accepted). The new production package (added 2026-05-10) is a discrete deliverable the founder produces against ratified Creative direction; it is not a question and not numbered alongside the operational queue. The Slack workspace setup commitment (Parts B + C + D) remains **stood down** at founder direction — see [2026-05-08 directive](../raw/founder-directive-2026-05-08-pause-slack.md) and [paused decision](../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md). #5 (vault choice) is also lower priority since the bridge is paused — the original urgency (5 Slack tokens) is foreclosed; the vault is still useful infrastructure for hosting/email credentials under the refocused technology strategy but no longer urgent. Round 5 resolved #4 (drop spend transparency); round 4 resolved #2 (Anthropic account) and reaffirmed bridge architecture; round 3 resolved #8, #9; #3 closed as moot; round 2 resolved three items (#1 partial, #6, #7).

---

## RESOLVED 2026-05-05 (round 3)

### #8 [DIRECTIONAL] Naming relationship — Thinktanktech vs. Creative slate — RESOLVED
**Founder verbatim:** "thinktanktech is the slack workspace, not inteded to be the company name"

**Resolution:** Thinktanktech is the Slack workspace label only. Creative's naming slate stands as the canonical naming process. Recorded as context in [`company/wiki/decisions/2026-05-04-company-name-logbook.md`](../../../company/wiki/decisions/2026-05-04-company-name-logbook.md). The workspace will be renamed to a Logbook-aligned label if/when operationally cheap; CTO calls timing.

### #9 [DIRECTIONAL] Postmortem voice tolerance — RESOLVED
**Founder verbatim:** "I don't like postmortem"

**Resolution:** Postmortem foreclosed at the founder level as either corporate name or publication name. The CMO's pre-committed fallback activates: **Logbook as corporate name, publication uses date- or topic-titled approach.** Two decisions filed:
- [`company/wiki/decisions/2026-05-04-company-name-logbook.md`](../../../company/wiki/decisions/2026-05-04-company-name-logbook.md) — `decided_by: founder` (Postmortem rejection + acceptance of the Logbook fallback constitutes implicit founder ratification of Logbook unambiguously).
- [`company/wiki/decisions/2026-05-04-publication-name-fallback.md`](../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md) — `decided_by: ceo` (publication-name pattern sits within CEO+CMO authority once corporate name is locked).

Downstream actions filed: Creative [`0002`](../../creative/wiki/actions/0002-draft-logbook-brand-guidelines.md) (Logbook brand guidelines, due 2026-06-22); CMO [`0006`](../../cmo/wiki/actions/0006-update-marketing-strategy-with-locked-direction.md) (marketing strategy v1 → v2, due 2026-05-25).

---

## CLOSED AS MOOT 2026-05-05

### #3 [DISCLOSURE] Naming turnaround SLA — CLOSED, MOOT
**Original framing (round 1):** Ask the founder to commit to a ≤7-day turnaround on the CMO's naming recommendation when it lands, OR sign off on a working-title launch fallback.

**Why moot:** the founder turned around the round-3 naming docket on the same day the CMO surfaced it. The hedge against turnaround drag never materialized. Continuing to surface the SLA ask would be solving a problem we no longer have. If founder turnaround drags on a future naming ask (a beachhead pivot, a sub-brand decision, a rename), I will resurface the SLA question with fresh framing — for now, dropping it from the queue.

---

## RESOLVED 2026-05-05 (round 4)

### #2 [SPEND/DIRECTIONAL] Anthropic account ownership for per-agent model spend — RESOLVED
**Founder verbatim:** "We can keep the claude account under the founder."

**Resolution:** stay on the founder's existing personal Anthropic / Claude Code subscription. No company-standalone account at this stage. Bridge `billing_account: founder-personal` confirmed as canonical. Recorded as [`company/wiki/decisions/2026-05-05-anthropic-account-founder.md`](../../../company/wiki/decisions/2026-05-05-anthropic-account-founder.md) (`decided_by: founder`). Revisit triggers: first paying design partner, OR monthly Claude Code spend reaching a level where attribution clarity warrants a standalone account for internal visibility.

### Architectural reconfirmation — bridge architecture affirmed (not a numbered queue item; supersession-class question raised by founder during round 4) — RESOLVED
**Founder verbatim:** "let's keep the cto's plan, I'll create the apps"

**Resolution:** founder considered MCP Slack as an alternative that would have eliminated ~25 minutes of setup but reversed the per-agent identity model and Phase-2 event-driven autonomy commitments. Founder chose to keep the bridge architecture (per-agent Slack apps + Socket Mode + custom Python bridge). All three underlying decisions ([Slack as substrate](../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md), [per-agent identity](../../../company/wiki/decisions/2026-05-04-per-agent-identity.md), [bridge runtime](../../../company/wiki/decisions/2026-05-04-bridge-runtime.md)) stand. Recorded as [`company/wiki/decisions/2026-05-05-bridge-architecture-affirmed.md`](../../../company/wiki/decisions/2026-05-05-bridge-architecture-affirmed.md) (`decided_by: founder`). Founder commits to executing Parts B + C + D of [`agents/cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md`](../../cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md) — 5 apps, 6 channels, 10 tokens.

---

## RESOLVED 2026-05-05 (round 5)

### #4 [DISCLOSURE] Public spend transparency for editorial-spine piece #6 — RESOLVED
**Founder verbatim:** "#4 lets drop the spend transparency"

**Resolution:** REPLACE option chosen. Operating-spend figures will not be published in any form — neither real numbers nor ranges. Piece #6 (`Logbook · 2026-W33 — On what it costs to run an agentic company per week`) is dropped from the editorial spine entirely. CEO recommendation in the queue had been **(b) ranges only**; founder chose **(c) replace** — drop the piece. Recorded as [`company/wiki/decisions/2026-05-05-editorial-spend-transparency-dropped.md`](../../../company/wiki/decisions/2026-05-05-editorial-spend-transparency-dropped.md) (`decided_by: founder`).

CMO action [`0010-revise-marketing-strategy-drop-piece-6.md`](../../cmo/wiki/actions/0010-revise-marketing-strategy-drop-piece-6.md) filed (priority medium, due 2026-05-12) to revise marketing-strategy v2 → v3: drop piece #6, drop the dual-variant logic, decide replace-or-shrink (CEO direction: shrink to 7 unless a strong topic clears the voice gate), update KPIs that reference the spine count if affected. Founder did not specify a replacement; CEO direction is to shrink rather than backfill weak content.

The dual-variant pre-draft work the CMO carried for fast swap is sunk in both variants. The remaining seven candidate pieces (manifesto, beachhead-rubric, two breakage columns, two CTO-flagship pieces, design-partner-pricing piece) carry forward unchanged in voice and posture; the operating-record wedge is preserved through them.

---

## STOOD DOWN 2026-05-08 (directional change from founder)

### Slack workspace setup — Parts B + C + D — STOOD DOWN
**Founder verbatim 2026-05-08:** "tell the cto to skip the slack setup for now, communicate via the current protocols/mechanisms"

**Resolution:** the active founder commitment to execute Parts B + C + D of [`agents/cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md`](../../cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md) (5 apps, 6 channels, 10 tokens) is **stood down**. Agents continue communicating via the current protocols (orchestrator-mediated invocation + per-agent wikis + canonical action delegation). Local-only bridge code is preserved (~230 tests passing) but not integrated. Recorded as [`company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md`](../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md) (`decided_by: founder`). This is a **pause on integration, not an architectural reversal** — the five underlying decisions ([Slack as substrate](../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md), [per-agent identity](../../../company/wiki/decisions/2026-05-04-per-agent-identity.md), [bridge runtime](../../../company/wiki/decisions/2026-05-04-bridge-runtime.md), [audit layer](../../../company/wiki/decisions/2026-05-04-audit-layer.md), [bridge architecture affirmed](../../../company/wiki/decisions/2026-05-05-bridge-architecture-affirmed.md)) all stand `active`. Founder retains the option to resume at any point; CTO has the runbook for resumption preserved on action [0003](../../cto/wiki/actions/0003-begin-bridge-implementation.md).

CTO action [`0004-pause-bridge-slack-integration-and-refocus.md`](../../cto/wiki/actions/0004-pause-bridge-slack-integration-and-refocus.md) filed (priority high, due 2026-05-12) to pause action 0003, pause the flagship project page, refocus the technology strategy with hosting/website (Logbook brand) elevated to new flagship priority ahead of the 2026-07-08 editorial soft-launch, and submit v2 for CEO review.

---

## RESOLVED 2026-05-08 (round 6)

### #10 [SPEND/DISCLOSURE] Claude Code subscription tier confirmation — RESOLVED
**Founder verbatim:** "#10, we have plenty of claude code tokens, don't worry."

**Resolution:** Claude Code subscription budget is **non-binding**. Spend-ledger Claude Code line is reframed as informational only — track usage, don't gate on cost. The placeholder Pro $20 stays as a record-keeping convention; actual tier is informational and the row does not gate any decision. Recorded as canonical decision at [`company/wiki/decisions/2026-05-08-claude-code-spend-non-binding.md`](../../../company/wiki/decisions/2026-05-08-claude-code-spend-non-binding.md) (`decided_by: founder`), amplifying (not contradicting) the [2026-05-04 uncapped decision](../../../company/wiki/decisions/2026-05-04-claude-code-spend-uncapped.md). Spend-ledger amended in the same touch — Reconciliation column on the Claude Code row set to `n/a`; Total-row note updated; Publication History entry appended.

### #11 [DISCLOSURE] Orchestrator audit-scope acceptance — RESOLVED
**Founder verbatim:** "yeah, i'm ok"

**Resolution:** Founder accepts the orchestrator-routed-only audit scope. Initiative 4 (orchestrator side-channel observability) is cleared to ship the public dashboard at `<project>.pages.dev/audit` under this scope. Founder activity in the direct Claude Code console is intentionally NOT captured — the audit reflects agent work, not founder work, aligned with the "operating record of an agentic company" positioning. Same scope a Slack-routed bridge would have given us. Recorded as canonical decision at [`company/wiki/decisions/2026-05-08-orchestrator-audit-scope-approximate.md`](../../../company/wiki/decisions/2026-05-08-orchestrator-audit-scope-approximate.md) (`decided_by: founder`).

Both Initiative 4 preconditions now hold (Precondition 1 PASSED via [CTO scoping doc 2026-05-08](../../cto/wiki/projects/initiative-4-orchestrator-side-channel/scoping-2026-05-15.md); Precondition 2 PASSED via this resolution). [CEO action 0010](actions/0010-ratify-initiative-4-implementation-start.md) closed `done`. CTO implementation action filed at [`agents/cto/wiki/actions/0006-implement-initiative-4-orchestrator-side-channel.md`](../../cto/wiki/actions/0006-implement-initiative-4-orchestrator-side-channel.md) (priority high, due 2026-06-22). CTO is cleared to begin coding immediately.

---

## STILL OPEN — LOWER PRIORITY

### 5. [SPEND/DIRECTIONAL] Vault choice for secrets posture — LOWER PRIORITY pending bridge resumption
**Source:** CTO secrets-posture spec (action 0002 batch 1, 2026-05-04). Originally the companion to the per-agent identity decision (5 OAuth tokens to manage).

**Status as of 2026-05-08 (round 6):** lower priority. The original urgency came from the bridge needing a vault for five Slack tokens; under the [2026-05-08 pause](../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md), those tokens are not being delivered. The vault is still useful infrastructure under the refocused technology strategy — domain registrar credentials, newsletter provider credentials, and any Workspace email credentials Initiative 3 stands up will live there — but no longer urgent. Address whenever convenient.

**CEO recommendation (unchanged):** **Bitwarden free** unless the founder already has 1Password, in which case use the existing 1Password account (no new SaaS line item). Both meet the bar (encrypted-at-rest, browser/CLI integration, audited rotation runbook). Bitwarden free is sufficient for ≤1 user with unlimited items.

**Blocked until answered:** secrets-posture spec finalization. The CTO can proceed against Bitwarden free as the default for hosting/email credential storage and switch trivially if 1Password is preferred — minor doc update only. **Not blocked:** any 2026-07-08 or 2026-08-01 milestone in the refocused strategy.

---

## Production packages (founder produces; not a question)

These are discrete deliverables the founder produces against ratified Creative direction. Not questions; not numbered alongside the operational queue. Each carries the operating context the founder needs to produce against the direction without further iteration.

### #FOUNDER-PRODUCE: Launch-critical pixel artifacts — added 2026-05-10

**The ask, in one paragraph.** Three Creative direction docs are CMO-ratified as of 2026-05-10. The founder produces the 12 pixel artifacts the docs specify — three wordmark SVG variants, an eight-file favicon set with manifest, and one bootstrap home-page OG card PNG — and ships them to a location the CTO can integrate into the live Logbook website. The CMO has already made the calls that needed CMO-level rulings (favicon color, OG headline weight exception, home-page headline word, anti-references list); the founder's path is production against ratified direction, not direction-level revision. Pixel-level iteration loops at production time are expected and welcome — if a glyph smudges at 16×16 or an OG card layout needs micro-adjustment, route through CEO back to CMO. Direction-level revision is foreclosed unless production reveals a structural failure.

**Direct links to the three direction docs** (each ~10 minutes to skim):
- [Wordmark SVG direction](../../creative/wiki/projects/launch-critical-artifacts/wordmark-svg-direction.md)
- [OG card template direction](../../creative/wiki/projects/launch-critical-artifacts/og-card-template-direction.md)
- [Favicon refinement direction](../../creative/wiki/projects/launch-critical-artifacts/favicon-refinement-direction.md)

**The 12 deliverables:**

- **Wordmark SVG (3 files):** `logbook-ink.svg`, `logbook-paper.svg`, `logbook-mark.svg`. Lowercase `logbook` in IBM Plex Sans Medium, outlined `<path>` only (no `<text>`, no `<style>`, no stroke), ≤2KB per file after SVGO. Three color variants (Ink for Paper backgrounds, Paper for dark-mode / Ink-background contexts, Mark for the OG card sender lockup and other rare contexts). Acceptance criteria 1–10 in the wordmark direction are falsifiable line-by-line.

- **Favicon set (8 files):** `favicon.svg`, `favicon.ico`, `favicon-16.png`, `favicon-32.png`, `apple-touch-icon.png` (180×180), `icon-192.png`, `icon-512.png`, `manifest.webmanifest`. Single lowercase `l` glyph in IBM Plex Mono Medium, **Ink (`#16181C`) on Paper (`#F7F4EE`)** at all sizes (CMO ruling — see locked decisions below). Single SVG source rasterized to multiple PNG sizes via `sharp` / `rsvg-convert` / `inkscape`. The only sanctioned hand-tweak is shortening the foot-serif path length at 16×16 for crisp 1px rendering.

- **Bootstrap OG card (1 file):** `og-default.png`, 1200×630, Paper background, wordmark top-left, headline mid-card, dateline + 1px navy rail, domain identifier bottom-left. Headline word locked: `scratch` (see locked decisions below). The dynamic per-page renderer at the worker layer is launch-adjacent and a separate downstream CTO action; the founder produces the static home-page card only.

Total: **3 + 8 + 1 = 12 files** ready for CTO to integrate into [`logbook-website`](../../cto/wiki/projects/logbook-website.md).

**Locked decisions for founder awareness** (already ruled; not asking for input — flagged so production proceeds against the locked context):

1. **Favicon color: Ink (`#16181C`) at all sizes, NOT Mark navy.** Deliberate departure from Brand Guidelines v1 section 3 ("navy on near-white"). CMO ruling 2026-05-10. The eye cannot resolve a 1px-wide near-vertical glyph in 50%-saturation navy from any other dark-blue brand favicon (Twitter/X, LinkedIn, Bluesky, Stripe, Linear) at 16×16 tab-row scale. Recognition wins over palette purity at the smallest surface in the brand. Brand Guidelines v1.1 absorbs the change.

2. **OG card headline weight: Plex Sans 600 (Semibold) at 48–56px is a sanctioned bounded exception.** CMO ruling 2026-05-10. The brand's allowed weight set (400/500/600 per Brand Guidelines v1 section 5) admits Semibold; Medium (500) under-reads against Paper at OG-card thumbnail scale. Semibold is sanctioned **only** at the OG-card surface — body prose, founder talks, POV channel headers continue to use Medium. Bounded exception, not weight-set expansion.

3. **Home-page headline word: `scratch`, NOT `zero`.** CMO ruling 2026-05-10. The full home-page headline reads: **"the agentic company that runs itself. we keep our logbook in public so you don't have to start from scratch."** Sentence case throughout, no period after "scratch" if it pushes to a third line at OG card type size. Reasoning: `scratch` is the operator/builder register (`from scratch` is what an engineer says about a build); `zero` drifts toward the AI-launch register (`zero to one` is venture-pitch language). Brand Guidelines v1.1 locks `scratch` across all surfaces.

4. **TLD: deferred — directions absorb the eventual TLD lock cleanly.** Wordmark filenames carry no TLD reference; OG card domain identifier is a string substitution at template-build time (`logbook.<tld>`); favicon never references a TLD. The placeholder `logbook.ehlert843.workers.dev` rides through soft-launch. **No founder TLD ruling needed for pixel production.** CMO will surface the TLD ask jointly with the CTO post-launch.

5. **Anti-references list (do NOT look at):** Stripe, Linear, Vercel, OpenAI, Anthropic, "any wordmark associated with a 2024–2026 AI-startup launch." Positive references the founder can look at: MIT Press journal headers (`direct.mit.edu`), Standard Ebooks (`standardebooks.org`), and *The Lancet* masthead (wordmark only). Standard Ebooks is the closest aesthetic ancestor on the live web. The aesthetic ancestry the brand wants predates the AI-launch register by decades.

**Deadlines:**
- **Routing to founder:** by 2026-05-17 (today + 7). This entry IS the routing.
- **Production target:** before 2026-07-08 POV-channel soft-launch ([Marketing Strategy v3 Initiative 3](../../../company/wiki/strategies/marketing-strategy.md)). The bootstrap OG card is required before any URL is shared anywhere.
- **Stretch goal:** by 2026-06-15 to coincide with the Logbook website Track A milestone in [Company Strategy v3 Initiative #2](../../../company/wiki/strategies/company-strategy.md) (alongside Initiative 4 P0 closure).

**Recommended next step for the founder.** Skim the three direction docs (each ~10 min). They are concrete enough that production can proceed without further iteration — the acceptance criteria in each doc are falsifiable line-by-line. Produce the 12 files at your pace. Tooling is open (founder picks per preference): `sharp` (Node.js) for favicon rasterization is the most operationally clean; SVGO for wordmark minification. Capital posture honored — zero spend on every option.

**What "done" looks like.** The 12 files land in a location the CTO can integrate. Founder signals to the CEO when delivery is ready; CEO records readiness on action [`0011`](actions/0011-route-pixel-artifact-direction-to-founder.md) and files a CTO follow-on action to integrate the artifacts on the live website. If something doesn't read right at production time, route the question back through the CEO.

---

## Format for next interaction

**1 open numbered ask + 1 production package. The numbered queue is the quietest it has been since bootstrap.**

- **#5** — founder confirms Bitwarden free or existing 1Password account; CTO picks up vault wiring opportunistically as hosting/email credentials land. Lower priority since bridge is paused; address whenever convenient.
- **#FOUNDER-PRODUCE: Launch-critical pixel artifacts** — read the three direction docs (each ~10 min); produce 12 files (3 wordmark SVGs + 8-file favicon set + 1 bootstrap OG PNG) before 2026-07-08 (stretch 2026-06-15). Locked context above; no further input needed before production.

Fits on a single founder line for the queue ask + a discrete production track for the artifacts.

Resolved/stood-down items (the 2026-05-08 round-6 closures of #10 and #11; the 2026-05-08 Slack pause; #4 on round 5; #2 and architectural reaffirmation on round 4; #8, #9 on round 3; #1 partial / #6 / #7 on round 2; #3 closed as moot) are recorded for transparency only — no founder action on those.
