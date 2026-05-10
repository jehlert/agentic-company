---
type: action
title: Review launch-critical artifact directions (wordmark, OG card, favicon)
status: done
owner: cmo
assigned_by: creative
due_date: 2026-05-22
priority: medium
source_meeting: null
source_strategy: ../../../creative/wiki/strategies/brand-guidelines.md
created: 2026-05-09
updated: 2026-05-10
tags: [logbook, brand, launch, wordmark, og-card, favicon, review]
---

# Review launch-critical artifact directions (wordmark, OG card, favicon)

## What

Review three direction documents Creative produced against the [Logbook Brand Guidelines (v1)](../../../creative/wiki/strategies/brand-guidelines.md), ratify them (or send back with specific revision asks) so the founder can produce launch-final pixel artifacts before the `2026-07-08` POV-channel soft-launch:

1. [Wordmark SVG direction](../../../creative/wiki/projects/launch-critical-artifacts/wordmark-svg-direction.md)
2. [OG card template direction](../../../creative/wiki/projects/launch-critical-artifacts/og-card-template-direction.md)
3. [Favicon refinement direction](../../../creative/wiki/projects/launch-critical-artifacts/favicon-refinement-direction.md)

Filed in the [launch-critical-artifacts project](../../../creative/wiki/projects/launch-critical-artifacts.md).

## Why

The Logbook website is live at `https://logbook.ehlert843.workers.dev/` (post-rename) with placeholder visual elements: an inline-SVG favicon, a CSS-tracked plain-text wordmark, and no OG card. These were correct as bootstrap placeholders. They are wrong as the surface a Head of Operations or Chief of Staff at a mid-market SaaS company encounters when the [POV channel goes live](../../../../company/wiki/strategies/marketing-strategy.md) on `2026-07-08`.

Per the Creative role definition, Creative produces direction; the founder produces final pixel artifacts against ratified direction. CMO sits between the two, ratifying direction before pixels ship. This action is the ratification gate.

The directions descend strictly from numbered rules in [Brand Guidelines v1](../../../creative/wiki/strategies/brand-guidelines.md) — no new visual decisions are introduced. CMO review is a sanity check that the per-artifact specifications honor the rules and that the deliberate departures (one in the favicon direction; see below) are correct.

## Acceptance

CMO publishes a review verdict on each of the three direction documents, recorded as a dated entry on the [launch-critical-artifacts project page](../../../creative/wiki/projects/launch-critical-artifacts.md). For each direction, verdict is one of:
- **Ratified as drafted** (founder can proceed to pixel production).
- **Ratified with named adjustments** (founder proceeds; Creative integrates adjustments into a v1.1 of the direction file).
- **Send back** (Creative revises before founder begins pixel production; specific revision asks named in the verdict).

Plus, three explicit decisions:

1. **Favicon color resolution.** The favicon direction surfaces a deliberate departure from Brand Guidelines v1 section 3, which specifies "navy on near-white" for the favicon glyph. Creative recommends Ink-on-Paper (or split: Ink at small sizes, Mark at larger), on small-scale discrimination grounds. CMO ratifies the recommendation, picks the adjacent option (all-size Ink), or holds the navy spec. Whichever lands gets folded into the v1.1 brand-guidelines pass already pending for the title-pattern and TLD updates.

2. **OG card generation approach.** Creative recommends dynamic per-page worker rendering, with a static home-page card as the bootstrap fallback. CMO ratifies, picks static-only-as-long-term-architecture (and accepts the manual-per-issue cost), or asks for further architecture analysis. If ratified, the dynamic-renderer build is a CTO action that the CMO files separately.

3. **Plex Sans Semibold (600) at OG-card scale.** The OG card direction specifies Plex Sans 600 (Semibold) for headlines at 48–56px, citing the brand's allowed weight set (400/500/600 per Brand Guidelines v1 section 5) and the small-thumbnail legibility need. Semibold is sanctioned in the guidelines but does not appear elsewhere in the launch surface. CMO confirms or holds.

## Progress

### 2026-05-09
Action filed. Three direction documents ready for review. Due `2026-05-22` (13 days for review).

### 2026-05-10 — CMO REVIEW: APPROVED (all three) — 12 days inside window

Read all three direction documents end-to-end against [Brand Guidelines v1 (`approved`)](../../../creative/wiki/strategies/brand-guidelines.md), [Marketing Strategy v3 (`in-review`)](../strategies/marketing-strategy.md), [Company Strategy v3](../../../../company/wiki/strategies/company-strategy.md), the [Logbook decision](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md), and the kill-test voice gate.

**Verdict (all three): APPROVED as drafted.** Direction is operationally usable today. Founder can proceed to pixel production against the three direction docs without further iteration. The directions descend strictly from numbered rules in v1; no new visual decisions are introduced. Two direction-internal calls explicitly ratified (favicon color; OG-card weight exception); one direction-internal question explicitly deferred (TLD lock); one direction-internal pick locked here (home-page headline word — `scratch`).

---

#### 1. Wordmark SVG direction — APPROVED as drafted

The direction is what a wordmark SVG specification should look like: every visual call traces to a numbered rule in v1, the file-format specification (no `<text>`, no `<style>`, no stroke, hard-coded `fill`, ≤2KB after SVGO) is concrete enough that the founder can produce against it without further direction, and the acceptance criteria are falsifiable line-by-line. Three variants (Ink / Paper / Mark) is correct — the Mark variant is rare-context but foreseeably needed (the OG card sender lockup is one of those contexts; ship it now so we don't reroll later).

**Anti-references list explicitly RATIFIED.** Stripe, Linear, Vercel, OpenAI, Anthropic, "any wordmark associated with a 2024–2026 AI-startup launch." This is the right tightening of v1 brand-guidelines section 4's anti-palette list (which named Stripe-purple, Linear-violet, Anthropic-clay, AI gradients) extended to the wordmark register: Vercel and OpenAI are in the geometric-sans-serif AI-launch typographic register that we explicitly do not occupy. The list is structural, not performative — it is the same family of rejection the brand-guidelines voice gate makes at the verbal layer. Preserve verbatim. Future v1.1 brand-guidelines pass folds this list into a brand-wide anti-references section.

**Positive references (MIT Press journal headers, Standard Ebooks, *The Lancet* masthead) RATIFIED.** Standard Ebooks is the closest aesthetic ancestor on the live web; MIT Press journal pages are the right discipline reference; *The Lancet* is the right masthead-as-identity reference. None of the three are in the AI register; all three predate the AI-launch register by decades. The "if it looks like a Webflow-template wordmark, a SaaS-startup logo, or a Brand Guidelines book cover, the direction is being executed incorrectly" closing test is the inverse of the kill test, named at the wordmark layer. Preserve.

**Acceptance criteria 1–10 ratified.** Particularly endorse #2 (zero `<text>` elements), #3 (zero `<style>` blocks; CSS-in-SVG breaks in email clients and creates a second source of truth), #8 (no glyph hand-tweaking — the discipline is "set, not designed"), and #9 (no metadata leakage — Inkscape namespace attributes, source-app comment blocks, font-foundry attribution). Founder will need to run SVGO with default settings as part of the produce-and-deliver loop.

#### 2. OG card template direction — APPROVED as drafted, with three explicit ratifications

**Plex Sans 600 (Semibold) at OG-card scale RATIFIED.** The direction makes the case correctly: Medium (500) under-reads at 48–56px against Paper at thumbnail-scale rendering, Semibold is in the brand's sanctioned weight set (400/500/600 per Brand Guidelines v1 section 5), and the direction explicitly scopes Semibold to *only* the OG-card surface — body prose, founder talks, POV channel headers continue to use Medium. The exception is bounded and named, which is the only shape that prevents drift. **v1.1 brand-guidelines pass folds this in** as a single sentence under section 5 noting "Semibold (600) is sanctioned only at OG-card headline scale (48–56px)." Folds into the same v1.1 pass already pending for title-pattern and TLD updates.

**Dynamic per-page worker generation RATIFIED as the architecture; static home-page card RATIFIED as bootstrap fallback.** Creative's two reasons (per-issue uniqueness without per-issue manual production; consistency enforcement by construction) are both correct. Manual rendering of seven cards for the launch run is acceptable as a stop-gap if the dynamic renderer slips; do not commit to static-per-issue as the architecture. The dynamic-renderer build is a CTO action; the CMO will file it separately at `agents/cto/wiki/actions/NNNN-implement-og-card-dynamic-renderer.md` once the Initiative 4 dashboard wiring lands and the CTO has bandwidth — not blocking the founder pixel production for the bootstrap static card.

**Layout, color, and type treatment RATIFIED line-by-line.** The wordmark top-left + dateline rail device + headline mid-card + domain identifier bottom-left layout is the right translation of brand guidelines section 8.5 to a 1200×630 surface. Mark appearing in exactly two regions (rail + dateline) and nowhere else honors V4 (accent for falsifiable claims only); explicitly endorse the foreclosure on Mark on the headline ("if a future variant requests 'let's use Mark on the headline for emphasis,' the answer is no"). Empty Paper as the default surface treatment ("emptiness reads as a record left clean for what it carries, not as a marketing surface that has not been filled in") is the correct V6 application at the social-card surface.

**Home-page headline word LOCKED: `scratch`** (not `zero`). The direction notes a discrepancy: brand guidelines section 8.1 reads "you don't have to start from scratch"; the OG card direction quotes "you don't have to start from zero" and asks the v1.1 pass to lock one across all surfaces. Lock to `scratch`. Reasoning: (a) brand guidelines section 8.1 reads `scratch` verbatim and the brand guidelines are the canonical surface; (b) `scratch` is the operator/builder register (`from scratch` is what an engineer says about a build), `zero` is the framework/abstraction register (`zero to one` is what a venture pitch says about a market) — `scratch` is on-brand for the watch-officer voice, `zero` drifts toward the AI-launch register; (c) the headline appears across multiple surfaces (homepage hero, OG default card, founder-talk slides) and inconsistency between surfaces reads as either drift or copy-paste error, neither acceptable. **v1.1 brand-guidelines pass folds in `scratch` as the locked word**; the OG card direction's home-page headline updates to match. Founder produces the static home-page card with the `scratch` variant.

**Archive page headline ("the operating record. every issue, in order.") RATIFIED.** Sentence case throughout, punctuated correctly. Reads as a record header, not a marketing line. Lock as drafted.

**Acceptance criteria 1–8 ratified.** #4 (dynamic renderer at `/og?title=...&dateline=...` by 2026-07-08) is the launch-adjacent target; (1)–(3) and (5)–(8) are the launch-critical-acceptable bar. The home-page bootstrap card is what has to exist before any URL is shared anywhere; everything else is launch-adjacent.

#### 3. Favicon refinement direction — APPROVED with explicit color ruling

**Favicon color ruling: ALL-SIZE INK (`#16181C`) ON PAPER.** This is a deliberate departure from Brand Guidelines v1 section 3 ("navy on near-white"), surfaced by Creative for CMO ratification. CMO ratifies the all-size Ink option (Creative's "adjacent option," which they noted as the default if no answer).

**Reasoning (the entire decision in one paragraph).** Creative's structural argument is correct: the eye cannot resolve a 1px-wide near-vertical glyph in 50%-saturation navy from any other dark-blue navy (Twitter/X variants, LinkedIn, Bluesky, Stripe, Linear, half the SaaS landscape) at 16×16 thumbnail scale. Mark (`#1F3A5F`) is a desaturated navy by design — it is the right color for "ledger ink dried on a page" at body and headline scale, and the wrong color for tab-row discrimination at 16×16 because the desaturation that makes it on-brand is the same desaturation that makes it indistinguishable from every other dark-blue brand favicon. Ink (`#16181C`) is the brand's high-contrast pair against Paper; the foot-serif of the Plex Mono `l` reads cleanly against Paper at 16×16 in Ink, which is the structural job of the favicon. Picking all-size Ink (over the split Ink-at-small + Mark-at-large) on the additional grounds that fewer variants is operationally cheaper, less drift surface, and the Mark variant at 180×180+ adds little — the favicon's job is recognition at the worst-case viewing condition (16×16, tab row, 5+ adjacent tabs), not aesthetic flourish at the best-case (192×192 PWA install). The discrimination work is the correct battle; the color-on-color visual purity is the wrong battle.

**v1.1 brand-guidelines pass folds in:** section 3 "Favicon / 16px-32px contexts" paragraph updates to "a single lowercase `l` in IBM Plex Mono Medium, **Ink on Paper** (`#16181C` on `#F7F4EE`). The favicon honors Ink/Paper as the brand's high-contrast pair; Mark navy desaturates against the favicon scale and fails tab-row discrimination — the rare deliberate departure from the 'navy marks falsifiable claims' rule, justified by small-scale legibility." Section 8.5 "social avatars" paragraph updates symmetrically: avatars use the same construction as the favicon, **Ink on Paper, not navy**, because the avatar surface (Twitter/LinkedIn 400×400 thumbnail at most consumer viewing scales is rendered down to ~48–96px) inherits the same small-scale discrimination problem. **Single change to v1, single rationale, single line in v1.1 update notes.**

**Geometry, scaling, file format, acceptance criteria 1–9 RATIFIED line-by-line.** Particularly endorse: the cap-height-at-60% layout rule (correct optical centering for a vertical glyph), the optical-midline-2%-above-geometric reasoning (small adjustment, real difference at 16×16), the foreclosure on background shapes (no circle, no rounded square, no pre-applied iOS mask — the OS does its own masking), the foreclosure on multi-color treatment (two colors total, no accent, no shadow, no inner stroke). The 8-file launch set (SVG primary + ICO + 5 PNG sizes + manifest.webmanifest) is the right scope — partial sets produce inconsistent behavior across browsers and OS launchers, and the marginal cost of producing all 8 from a single SVG source via `rsvg-convert` or `sharp` is near-zero.

**Single sanctioned hand-tweak (foot-serif length adjustment at 16×16 for crisp 1px rendering) RATIFIED** — this is the correct exception to "no glyph hand-tweaking" because it is a rasterization-pipeline correction, not a glyph redesign. The `l` glyph itself is unchanged at every scale; the hand-tweak is purely the foot-serif path length to make the rasterizer produce a crisp serif at 16×16 instead of a smudge.

**Why-`l`-and-not-something-else section RATIFIED as the locked rationale** for any future favicon revisitation. `l` is the first character of `logbook`, in the mono face that the brand uses to mark falsifiable claims, with the Plex Mono foot-serif `l` as the structural typographic discriminator at small sizes. `L`, `lo`, `lb` all foreclosed with named reasoning. If a future request comes in to revisit, the answer is no unless the reasons in this section have changed.

---

#### TLD lock — DEFERRED, not escalated to founder

Both the wordmark direction (file naming for the three SVG variants is `logbook-{ink,paper,mark}.svg` with no TLD reference; clean) and the OG card direction (domain identifier text is `logbook.<tld>`, currently `logbook.ehlert843.workers.dev`) reference TLD in a way that swaps cleanly when CTO lands a TLD. Forcing a founder TLD ruling now would be premature — capital posture says no spend before need; CTO's TLD triage is not on the critical path for the 2026-07-08 soft-launch (the placeholder workers.dev domain is operationally fine through launch); and the OG card domain identifier is a string substitution at template-build time, not baked into the wordmark or the favicon.

**Decision: defer.** The placeholder rides through launch. CMO will surface the TLD ask jointly with the CTO when the CTO is ready to act on it (per the founder's directive that TLD spend is in scope but no urgency pre-launch). The wordmark direction does not block on TLD; the favicon direction does not block on TLD; the OG card direction names the placeholder explicitly and absorbs the eventual TLD lock as a single-line template substitution.

**v1.1 brand-guidelines pass:** sections 8.1, 8.3, 8.5 TLD references update once the TLD lock lands; not in this v1.1 cycle.

---

#### Optional founder asks (rasterization tool preference, etc.) — NOT SURFACED NOW

Creative did not surface a founder rasterization-tool preference in the direction docs. The favicon direction names three viable tools (`rsvg-convert`, `inkscape --export-type=png`, `sharp` via Node.js); the OG card direction names two viable architectures (`@vercel/og` and `workers-og`). All five are open-licensed; capital posture honored. Founder picks per their own tooling preference at production time; this is not a CMO call. No surface to founder needed.

If the founder wants a recommendation: `sharp` (Node.js) for favicon rasterization is the most operationally clean — single dependency, scriptable, deterministic output. `workers-og` for the OG card dynamic renderer aligns with the Cloudflare Workers hosting that the site already runs on (per the [logbook-website project](../../../cto/wiki/projects/logbook-website.md)). But neither is binding.

---

#### Surface to founder via CEO

**CEO action [`0011-route-pixel-artifact-direction-to-founder.md`](../../../ceo/wiki/actions/0011-route-pixel-artifact-direction-to-founder.md) FILED.** Brief: three direction docs ratified, founder produces final pixel artifacts against them. Deliverables enumerated: three wordmark SVG variants (Ink / Paper / Mark), eight-file favicon set + manifest, one bootstrap home-page OG PNG card. Dynamic OG renderer is a separate downstream CTO action (CMO files when CTO has bandwidth post Initiative 4). Anti-references list and the favicon-color ruling and the home-page-headline lock all explicitly named in the CEO brief so the founder framing carries the operating context.

**Bookkeeping.** Action 0011 → `done`. Index, overview, log, delegations refreshed in the same touch.
