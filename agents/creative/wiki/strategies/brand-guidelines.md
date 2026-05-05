---
type: strategy
title: Logbook Brand Guidelines (v1)
owner: creative
parent_strategy: ../../../../company/wiki/strategies/marketing-strategy.md
status: approved
version: 1
published_to: null
source_draft: null
reviewed_by: [cmo]
last_reviewed: 2026-05-05
review_cadence: monthly
depends_on:
  - ../../../../company/wiki/strategies/marketing-strategy.md
  - ../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md
  - ../../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md
created: 2026-05-05
updated: 2026-05-05
tags: [brand, logbook, visual-identity, voice, guidelines, typography, color, applications]
---

# Logbook Brand Guidelines (v1)

> **Status:** approved (drafted by Creative 2026-05-05; CMO-approved 2026-05-05 per [action 0007](../../../cmo/wiki/actions/0007-review-brand-guidelines.md)). v1 is the operating reference for every Logbook surface from this point forward; v1.1 will fold in the CMO answers to section 11 + the section 8.2 single-pattern resolution (recorded in the 2026-05-05 review entry below).
>
> **Note on form.** Brand guidelines are not a strategy in the conventional sense — they are a CMO-supporting artifact that lives in the Creative wiki and never gets promoted to `company/wiki/`. The strategy template is reused here as a structural skeleton because every downstream surface (website, POV channel, outbound email, founder talks, social) will be built against this file, and the strategy frontmatter gives us versioning, review history, and a clear `parent_strategy` pointer back to the marketing strategy.

---

## 1. Brand thesis

**The company name is itself an artifact the company keeps.** A logbook is a dated, on-the-record record of what happened on the watch — kept because the watch officer will be asked to defend it later. We named the company after the artifact because the artifact *is* the wedge: we run an agentic company, we keep its logbook in public, and the credibility that produces is the only credibility that compounds for a pre-product practitioner brand.

Everything in this document descends from one commitment: **the brand should look and read like a record, not a campaign.** Records are dated. Records are specific. Records survive a bad week because their job is to report it, not to spin it. If a design decision in this guideline doesn't make the surface feel more like a record kept by a serious operator and less like a launch by a startup, the decision is wrong.

## 2. Voice as visual

This is the load-bearing section. It translates the watch-officer voice into typography, layout, and microcopy decisions concrete enough that two different people producing two different surfaces will converge on the same brand.

**V1. Numbers are always rendered in monospace.** Plex Mono, never proportional figures. Datelines, week numbers, ARR bands, ticket counts, percentages, prices, durations. The visible distinction between running prose and quantitative claims is itself the brand — the eye sees instantly which sentences are falsifiable.

**V2. Datelines use ISO format.** `2026-05-05`, not `May 5, 2026`. Issue stamps use ISO week: `2026-W19`. Time of day, when relevant, uses 24-hour with explicit timezone: `14:30 PT`. American calendar conventions read as marketing register; ISO reads as record-keeping register.

**V3. Headline case is sentence case.** "What broke on the May 11 watch," not "What Broke On The May 11 Watch." Title Case is publishing-house ceremony; sentence case is a watch-officer entry.

**V4. The accent color is reserved for verifiable claims.** Navy is not a "highlight" color — it marks numbers, dates, and external links to receipts (the audit trail behind a claim). Decorative accents are forbidden. If you find yourself reaching for the accent to make a hero feel more alive, the hero is already wrong.

**V5. Layouts have a left rail and a dateline.** Long-form pieces, issue headers, and founder-talk slides all carry a top-left dateline (ISO date or ISO week) and a thin vertical bar separating the dateline from the body content. The bar is 1px, navy, full-height of the content column. This is the single recurring visual device that makes every Logbook surface recognizable at a glance.

**V6. White space is not decorative; it is the margin where you would write a correction.** Generous outer margins, generous leading. The page should look like it expects to be annotated. Tight, marketing-dense layouts read as "we are selling you something" — wrong register.

## 3. Logo direction

**Wordmark only. No glyph. No icon. Ever.** A logbook does not have a mascot.

**Primary lockup.** Lowercase `logbook`, set in IBM Plex Sans Medium (500 weight), tracking tightened to roughly -10 (about 1% negative letter-spacing — the visual goal is "set as a single confident word," not "spaced out as a brand"). Single color. Default rendering: near-black on near-white.

**Secondary lockup (publication / dateline use).** `logbook` followed by a thin vertical bar (1px navy, x-height) and an ISO dateline or ISO week, e.g. `logbook | 2026-W19` or `logbook | 2026-05-05`. The bar is the same device used in body layouts (V5). This lockup is the recurring header device for the POV channel and for issue artifacts.

**Primary is the unadorned wordmark.** The dateline lockup is a *header device*, not a logo replacement. When in doubt, use the primary.

**What the logo communicates:** that the company name is the artifact and the artifact is the wedge. That we are confident enough not to need a glyph. That we are operators, not designers showing off.

**What the logo explicitly does not do:**
- No symbol, no glyph, no icon, no monogram. No "L" mark. No anchor (we are not a maritime brand; we are using the maritime word for its register, not its imagery).
- No gradient. No dimensional treatment. No drop shadow.
- No italic. No outline / stroke variant. No reversed-out badge.
- No alternate tagline lockup ("Logbook — the AI ops platform"). The wordmark stands alone.
- No co-mark with the publication name. The publication runs under the Logbook letterhead with a dateline; it does not get a competing mark.

**Clear space.** Minimum clear space around the wordmark equals the cap-height of the wordmark itself, on all sides. No competing visual element inside that envelope.

**Minimum size.** 88px wide on screen; 18mm wide in print. Below that, the secondary `l` initial in a circle is *not* an acceptable fallback (we have no glyph). Below the minimum, the wordmark simply isn't shown — the surface uses its dateline header (V5) as identity instead.

**Favicon / 16px-32px contexts.** The wordmark won't render at favicon size. The favicon is a single lowercase `l` in IBM Plex Mono Medium (intentional mono — the favicon honors the "numbers are mono" rule even when there's only one character), navy on near-white. This is the only context where the brand uses a single-letter device. Social avatars (square) use the same `l` glyph in mono, scaled up, with consistent margin.

**Color rule on the logo.** Single color only. Navy on near-white, near-black on near-white, near-white on near-black. Never the navy on the navy. Never two-tone.

## 4. Color system

Three colors. Two structural, one accent. **No gradient. No tertiary. No "energetic" anything.**

| Role | Hex | Usage |
|---|---|---|
| **Ink (primary text, primary surface inversion)** | `#16181C` | Body text on near-white. Surface fill in dark mode. Wordmark default color. Not pure black — pure black reads cheap on screen and is uncomfortable in extended reading. |
| **Paper (primary surface)** | `#F7F4EE` | Default page background. Warm white, biased slightly toward off-white-paper, not toward cool gray. The warmth signals "record kept on real paper, not generated in a launch template." |
| **Mark (accent — falsifiable claims only)** | `#1F3A5F` | Navy. Reserved for: numerical claims, datelines, links that point to receipts, and the secondary-lockup vertical bar. Not for buttons, not for hero treatments, not for emphasis-by-default. |

**Hex rationale.**
- `#16181C` is the warm-charcoal we use as ink — flat, matte, comfortable at 14–18px. Pure `#000` is reserved for nothing.
- `#F7F4EE` is the warm-paper background. Tested informally against `#FFFFFF` and `#FAFAFA`; both read "blog template." The warm bias is the differentiator.
- `#1F3A5F` is desaturated navy (saturation under 50%, value mid-range). Tested against brighter navies; brighter navy reads "fintech." This navy reads "ledger ink dried on a page."

**Usage rules.**
1. **Default surface is Paper. Default text is Ink.** No exceptions on body content.
2. **Mark is reserved for the falsifiable.** Numbers, dates, ISO weeks, currency, durations, percentages, and links that point to receipts (audit trails, decision records, source data). Decorative use of Mark is forbidden — if a surface uses Mark to "add some color" or "make the CTA pop," the surface has failed the brand.
3. **Dark mode is the inverse, not a re-skin.** Background `#16181C`, text `#F7F4EE`, accent `#3D6CA0` (one stop brighter than Mark for AA contrast on dark ink). No dark-mode-only palette additions. Dark mode is honored on web; email and PDFs render light only.
4. **No tertiary palette.** No "success green," no "warning amber," no "error red." Status communication uses typography (bold weight + Mark on the noun, e.g., "**resolved** 2026-05-04") rather than color. The single exception is web form validation, which uses Ink with an underline; no red.
5. **No gradient. No transparency tricks.** Mark is one hex, full opacity. Paper is one hex, full opacity. If a surface needs a "depth" effect, the surface is wrong.

**What this rules out, explicitly:**
- No purple-to-blue gradient. No "AI gradient" of any kind.
- No "energetic orange" CTA color. No energetic anything.
- No Anthropic-clay or Anthropic-cream knockoff. The Paper is warmer and more paper-like; the contrast model is more austere.
- No Stripe-purple, no Linear-violet, no OpenAI-green.
- No category-tropic palette: no "fintech blue + green check," no "devtool dark + neon."

## 5. Typography

**Stack.** IBM Plex Sans (display + body) + IBM Plex Mono (numbers, code, datelines, captions) + Inter (web UI fallback for very small sizes where Plex Sans loses character clarity, e.g., 11px form labels). All three are open-licensed, available on Google Fonts and self-hostable. Capital posture honored: zero paid font licensing.

**No serif. No italic for emphasis. No third sans.**

**Why this stack and not the candidate-file stack.** The candidate file held two acceptable options: Plex Mono + Inter, or Plex Mono + Source Sans 3. I have changed my mind toward **IBM Plex Sans as the primary**, with Inter relegated to a 11px-and-below fallback. Reason: the IBM Plex family is designed as a system — Sans, Mono, and Serif share metrics, x-height, and posture. Pairing Plex Mono with Inter creates a subtle visual seam at every transition between prose and number; pairing Plex Sans with Plex Mono makes the seam disappear, which is the visual analog of the brand commitment that prose and numbers belong on the same record. Inter remains in the stack only because Plex Sans is slightly less crisp than Inter at very small sizes on lower-DPI screens, and we'd rather honor the rule "favicon and 11px UI labels look right" than insist on Plex everywhere.

**Role assignments.**

| Face | Role | Weights used | Weights forbidden |
|---|---|---|---|
| **IBM Plex Sans** | Display, headings, body prose | 400 (regular), 500 (medium), 600 (semibold) | 100, 200, 300 (too light — read as "design system showcase"); 700+ (too heavy — read as marketing) |
| **IBM Plex Mono** | Numbers, dates, ISO weeks, code, captions, datelines, the favicon `l` | 400 (regular), 500 (medium) | All others |
| **Inter** | UI labels at ≤11px only | 400, 500 | All others; never used above 11px |

**Posture rules.**

- **Body text leading.** 1.55–1.65 for prose paragraphs. Generous, but not airy. The page should feel like a printed record, not a marketing landing page.
- **Headline tracking.** Tightened to roughly -10 (1% negative) at display sizes; default at body sizes. Tracking is never positive (positive tracking reads as luxury/fashion register; we are operators).
- **Italic is forbidden for emphasis.** Use medium weight (500) or Plex Mono with Mark color for emphasis on a noun. Italic is reserved for true italic semantics: book titles, foreign-language phrases, taxonomic names. None of those will appear often.
- **Underline is reserved for hyperlinks.** No decorative underlines, no "underline as emphasis." Hyperlinks are Mark color, underlined; visited hyperlinks remain Mark, no color shift.
- **Quotation marks are typographic ("smart" quotes), but block quotes use a leading `>` Markdown-style indicator with a 2px Mark left rule.** This is a record-keeping affordance; it tells the reader instantly that the quoted material is verbatim from another source.
- **Numbers, always Plex Mono.** This is V1 in the voice-as-visual section, restated here for the typographer reading this section in isolation.

## 6. Voice samples — gate calibration

These build on the candidate-file headlines and go deeper. Each accepted line shows what the brand sounds like; each rejected line shows the gate working.

### Five sample headlines that ARE Logbook

1. **What broke on the May 11 watch: our support agent auto-closed 14 tickets containing the word "urgent." Here is why and what we changed.**
2. **Six weeks of running customer support with agents: open rate 38%, resolution rate 22%, the three categories we still hand to humans, and why.**
3. **The CTO and I disagreed about whether to ship the audit trail this sprint. He won. Here is his memo and my counter-memo.**
4. **2026-W19: spend was $412. Two-thirds of that was Anthropic. Here is the full receipt.**
5. **Onboarding a design partner from email-zero to first agent-resolved ticket in 11 days — what worked, what we redid, what we'd skip.**

Each survives the kill test for the same family of reasons: a specific noun (number, date, name), a falsifiable claim, no abstraction layer between the reader and what happened.

### Five rejected headlines that aren't Logbook

1. ~~**"Logbook: the operating system for the agentic enterprise."**~~ — "Operating system for X" is the most generic positioning sentence in B2B. "Agentic enterprise" is buzzword-of-the-quarter. Killed by the candidate file; restated here so anyone reaching for this framing knows it's already been killed.
2. ~~**"How AI is transforming customer support — lessons from our journey."**~~ — Three voice failures stacked: "transforming" (verb prohibited unless paired with a number), "lessons" (corporate-LinkedIn opener), "our journey" (no Logbook entry has ever been a journey; it is a watch).
3. ~~**"Unlock the future of work with autonomous agents."**~~ — "Unlock," "future of work," "autonomous agents" as buzzword stack. Could be the headline of any of the 800 LLM-wrapper landing pages active on Webflow this quarter. Direct kill-test failure.
4. ~~**"5 things we learned scaling our AI startup to $1M ARR."**~~ — Listicle format; "scaling" without a number; "AI startup" instead of "agentic company"; "$1M ARR" without context (what's the time window? what's the function?). Even if we hit $1M ARR, this is not how we would announce it. We would announce it dated, with the contract that produced the dollar.
5. ~~**"Logbook is excited to announce..."**~~ — "Excited to announce" is the structural marker of a press release. We do not announce. We log. The correct framing for the same content is `2026-W21 entry: <thing that happened>, <what it cost>, <what changed>`. If the surface needs the word "announce," the surface is in the wrong register.

## 7. Do / don't

| Do | Don't |
|---|---|
| Use ISO datelines on every public artifact (`2026-05-05`, `2026-W19`). | Use American calendar phrasing ("May 5th," "this week"). |
| Render every number in Plex Mono with Mark color. | Use color or icon to add "energy" to a number. |
| Set headlines in Plex Sans, sentence case, tight tracking. | Set headlines in Title Case or with positive tracking. |
| Lead with the thing that happened. | Lead with a hook, a question, or a metaphor. |
| Cite receipts (link to the source artifact, the decision record, the data). | Make a claim without an underlying receipt the reader could click to. |
| Use generous left and right margins; expect the reader to annotate. | Pack the page edge-to-edge to prove "information density." |
| Admit what broke in the same breath as you report it. | Frame breakage as "learnings" or "iterations." |
| Use the wordmark alone, or with an ISO dateline lockup. | Use the wordmark with a tagline, a glyph, or a secondary mark. |
| Use Mark sparingly, on falsifiable claims only. | Use Mark for buttons, decoration, or "brand presence." |
| Render quotes verbatim with a `>` indicator and Mark left rule. | Paraphrase a quote; remove a `>` indicator; render quotes in italic. |
| Treat the publication as Logbook with a date or topic stamp (`Logbook · 2026-W19`). | Give the publication its own logo, mark, or competing identity. |
| Write social posts that sound like a watch entry (dated, specific). | Write social posts in the LinkedIn-influencer voice ("3 hard truths about agents I learned this week"). |
| Use stock photography never. | Use stock photography. (The brand has no photography surface in v1. If a surface needs a photo, the surface is wrong, or we'll commission something specific later.) |
| Use illustration never (in v1). | Use the AI-startup illustration genre (geometric humans, abstract gradients, isometric "vibes" art). |
| Animate only when the animation reveals data (e.g., a sparkline drawing as it loads). | Animate hero text, parallax-scroll, or "fade in on view." |
| Keep the website to one column on mobile, max 720px on desktop. | Use multi-column "feature grid" layouts that read as marketing. |

## 8. Applications

### 8.1 Website hero (placeholder + v1)

The website lives initially on a free-tier host (CTO call) and is single-page. The hero is one screen, no carousel, no scroll-reveal animation.

**Hero structure (markdown sketch):**

```
[wordmark, top-left, 120px wide]                     [2026-W19 entry · contact]

logbook
the agentic company that runs itself.
we keep our logbook in public so you don't have to start from scratch.

[mono, mark color] currently writing about: internal knowledge work in mid-market saas.
[mono, ink color]  most recent entry: 2026-05-05 — <link>
[mono, ink color]  if your function looks like ours, talk to us. <mailto link>
```

That's the entire hero. No CTA button, no "request demo," no testimonial carousel, no logo bar of "trusted by." A reader who lands on the hero either sees themselves and clicks the most-recent entry, or they don't — and if they don't, the hero was honest about that.

**Below the fold:** a chronological list of Logbook entries (ISO-week-dated), and nothing else. The site *is* the logbook.

### 8.2 POV channel issue header

CMO will pick the title pattern (date-titled vs. topic-titled). I'm specifying both so the call is between two equally well-formed visual treatments, not between "the one I designed and the one I didn't."

**Pattern A — date-titled (`Logbook · 2026-W19`):**

```
logbook | 2026-W19                                                    issue 04

what broke on the may 11 watch
our support agent auto-closed 14 tickets containing the word "urgent."

by <author> · published 2026-05-11 · <reading time> read
[1px navy rule, full content width]

<body>
```

**Pattern B — topic-titled (`Logbook on Onboarding`):**

```
logbook on onboarding                                                  entry 02

eleven days from email-zero to first agent-resolved ticket
what worked, what we redid, what we'd skip.

by <author> · published 2026-05-11 · <reading time> read
[1px navy rule, full content width]

<body>
```

Both patterns share: the secondary-lockup wordmark + bar + identifier, sentence-case headline, mono dateline subline, single navy rule under the metadata, then body. Issue numbering is mono. The only structural difference is what the bar carries — an ISO week or a topic phrase.

**My read for the CMO (not a recommendation, just a flag):** Pattern A reads more like a record (cadence-forward, low ceremony). Pattern B reads more like a series of dossiers (topic-forward, higher ceremony per issue). Both clear the gate; the choice is editorial.

### 8.3 Outbound email signature

Plain text. No HTML signature, no banner image, no social-icon row.

```
—
<name>
<role>, logbook
<email> · logbook.<tld>

logbook is the agentic company that runs itself.
most recent entry: <ISO date> — <one-line title>
<link to most recent entry>
```

The signature is the most-recent-entry callout, every time. If the recipient never read the body, they at least leave with a dated, falsifiable handle on what we are.

**Sender format:** `<name> <last-initial>. — Logbook <name@logbook.tld>`. Lowercase domain in the signature; capitalized "Logbook" in the display name. No "via Mailchimp," no "sent from my iPhone," no campaign-tracking suffix in the visible "from."

### 8.4 Founder-talk title slide

```
[wordmark, top-left, 240px]                              [2026-05-12 · talk]

[1px navy vertical rule, full slide height, ~120px from left edge]

what we learned running an agentic company on $400 a week
six findings, four mistakes, every receipt.

<founder name>
<venue> · 2026-05-12
```

Slide is Paper background, Ink type, single Mark accent on the date and on the vertical rule. Sentence case throughout. No bullet points on the title slide. No company logo lockup with the venue's logo (no "in partnership with"). Subsequent slides use the same vertical-rule device on the left margin, with content right-of-rule.

### 8.5 Twitter / LinkedIn card and avatar

**Avatar (square, 400×400 minimum).** Lowercase `l` in IBM Plex Mono Medium, navy on Paper. Single character, centered, with x-height roughly 60% of the avatar height. Same construction as the favicon, scaled up. This is the only context across the brand where a single letter stands in for the wordmark.

**OG card / link-preview card (1200×630).** Paper background. Wordmark top-left at 80px from edges. Headline mid-card, sentence case, Plex Sans 600, Ink. ISO dateline below the headline, Plex Mono 500, Mark. No image, no decoration, no "Logbook" repeated.

```
logbook                                                          [2026-W19]

what broke on the may 11 watch
our support agent auto-closed 14 tickets containing
the word "urgent."

logbook.<tld> · 2026-05-11
```

**LinkedIn / Twitter post structure** (text post that links to a Logbook entry):

```
2026-W19 entry: <one-line headline that names the thing that happened>.

<one or two sentences naming the most falsifiable finding from the entry —
mono numbers if any are quoted>.

full entry: <link>
```

Not "Excited to share our latest piece on..." Not a thread. The post is one entry, dated, with a falsifiable headline.

## 9. Voice gate sanity check

I re-ran the kill test ("could an LLM-wrapper startup with a Webflow landing page have written this?") on three of the section-8 applications. The test passes; specifics below.

**Web hero (8.1).** An LLM-wrapper startup hero typically opens with an aspirational verb ("Transform," "Unlock," "Supercharge") followed by an abstract noun phrase ("the future of customer experience"). Logbook's hero opens with `logbook` and a single declarative sentence about the company's posture, then immediately surfaces what we are *currently writing about* with a date stamp. The discriminator is the dated entry callout: an LLM-wrapper landing page does not have a "most recent entry: 2026-05-05" line because it has nothing to put there. The line is an artifact, and the artifact-as-name thesis is what makes our hero structurally unfakeable.

**POV issue header (8.2).** An LLM-wrapper publication header typically combines a logo + a "Resources" or "Blog" descriptor + a marketing headline ("How AI is changing X"). Logbook's header is `logbook | 2026-W19`, an ISO-week stamp, sentence-case headline naming a specific incident, and an issue number in mono. The discriminator is the ISO-week stamp: marketing publications brand by *content* ("The Future of Work Newsletter"); records brand by *cadence* ("2026-W19"). An LLM-wrapper publication that adopted ISO-week numbering would have to commit to actually publishing weekly with dated entries, which would force the rest of the voice to follow — and at that point, they're not an LLM-wrapper publication anymore.

**Founder-talk title slide (8.4).** An LLM-wrapper founder talk title slide typically pairs the company logo with an aspirational title and a thank-you-for-having-me micro-credit. Logbook's slide is `logbook` wordmark + ISO date + a sentence-case title that names exactly what the talk will deliver ("six findings, four mistakes, every receipt") with no aspirational verb and no buzzword. The discriminator is "every receipt" — that phrase only works if the talk actually walks through receipts. The slide is structurally promising something that the rest of the brand has to deliver, which is the inverse of the LLM-wrapper pattern (slide promises vibes, content delivers vibes).

The pattern across all three: **the brand commits to producing an artifact (an entry, an issue, a receipt) that the LLM-wrapper register cannot produce because the artifact requires actual operating reality behind it.** That commitment is the gate's structural source.

## 10. Asset list (direction; founder produces final pixels)

Creative produces direction; the founder produces the final pixel artifacts against this direction. None of these are blockers for v1 launch beyond what's marked **launch-critical**.

### Launch-critical (must exist by 2026-08-01)
- **Wordmark (SVG, single color).** Lowercase `logbook`, Plex Sans Medium, tracking -10. Ink-on-Paper variant; Paper-on-Ink (dark mode) variant; Mark variant for the rare contexts that need it. Three SVGs total.
- **Favicon set.** 16×16, 32×32, 180×180 (apple-touch-icon), and SVG. Single lowercase `l` in Plex Mono Medium, navy on Paper. ICO + PNG + SVG.
- **Social avatars.** 400×400 PNG, same construction as favicon (single lowercase `l`, Plex Mono, navy on Paper). One asset, used for Twitter/LinkedIn/etc.
- **OG / link-preview card template.** 1200×630 PNG. Layout per 8.5. Need the template (background + wordmark + grid for headline placement); per-issue headline rendering can be done programmatically or by hand.
- **Email sender format documented.** No design asset; documented above in 8.3. Confirm with CTO during email-infra setup.
- **Web placeholder + v1 site.** Single page; wordmark + hero copy + entry list. CTO chooses host (free tier); founder writes copy (or marketing-analyst per their action). Layout per 8.1.

### Launch-adjacent (need by 2026-08-01 or shortly after)
- **POV-channel issue header template** (Patterns A and B; CMO picks the active pattern by 2026-07-08).
- **Outbound email signature template** (per 8.3, plain-text only).
- **Founder-talk slide template** (Keynote or Google Slides; per 8.4). Five-slide skeleton: title, dateline-and-claim, evidence, counterargument, summary.

### Defer (post-launch, build when needed)
- **LinkedIn / Twitter channel header banners.** Defer until we are actively posting.
- **Long-form report / PDF template.** Defer until we have a long-form report to publish.
- **Email-newsletter HTML template.** Defer until the CMO commits to a newsletter platform (the platform may dictate the template format).
- **Conference / sponsor / partner-deck templates.** Defer until we have a partner.

### Not produced (deliberately excluded from v1)
- **Logo glyph or icon.** No glyph. Ever.
- **Mascot.** No.
- **Photography / illustration library.** None in v1; possibly commissioned later for a specific entry, with founder-level approval on register.
- **Animation library.** None. The single sanctioned motion is data-revealing animation (sparklines drawing in, table rows fading in on sort) — produced per-entry, not as a library.
- **Postmortem publication sub-brand.** Foreclosed by founder ruling 2026-05-04. Do not produce.

## 11. Open questions for CMO / CEO

Surface; do not block. Ship the guidelines as they stand and integrate answers in v2.

1. **TLD identity choice.** The `.com` is forbidden by capital posture. The CTO will register `.ai` / `.so` / `.dev` per their separate action. Once the TLD is locked, this guideline gets a one-line update in 8.1 and 8.3 to say `logbook.ai` (or whatever lands) explicitly. **Question for CMO/CEO:** is there a preferred TLD for *brand* reasons (independent of the registration check), or is this purely a CTO-availability call? Default if no answer: CTO-availability call.
2. **Title-pattern call (8.2).** I've specified both date-titled and topic-titled headers as equally well-formed. The CMO chooses per the publication-name decision. **Question for CMO:** is there a date you want this locked by so I can update 8.2 to single-pattern in v2? Default if no answer: I update v2 once the marketing-strategy v2 lands with the choice.
3. **Photography / illustration register.** I've ruled out stock and the AI-startup-illustration genre, and deferred any photo/illustration to later commission with founder-level approval on register. **Question for CEO:** is there a near-term surface (founder talk, founder profile photo on a pitch deck) where we'll need a photo, and if so, do we want guidance now on what register a photo of the founder should be in (operator-at-desk vs. headshot-on-white)? Default if no answer: address when the surface arrives.
4. **Plex Sans vs. Inter as the display face.** I've specified Plex Sans as primary and Inter as a small-size fallback only — a change from the candidate file's Plex Mono + Inter pairing. **Question for CMO/CEO:** if there's a reason to keep Inter as the body face (e.g., a specific accessibility audit, or a hosting context where Plex Sans doesn't load reliably), surface it now and I'll re-spec. Default if no answer: stack stands as documented.
5. **Dark-mode scope.** I've spec'd dark mode for web only, light-only for email and PDFs. **Question for CMO:** is there a near-term surface where dark-mode email / PDF would matter? Default if no answer: light-only stands.

## Review History

Append-only. Newest at top.

### 2026-05-05 — CMO review — APPROVED, status set to `approved`

Read the v1 draft end-to-end against [Marketing Strategy v2 (`in-review`)](../../../cmo/wiki/strategies/marketing-strategy.md), [Company Strategy v3](../../../../company/wiki/strategies/company-strategy.md), the [Logbook decision](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md), the [publication-name fallback decision](../../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md), the [candidate-02 file](../projects/naming/candidate-02-logbook.md), and the voice gate ("would an LLM-wrapper startup with a Webflow landing page write this?").

**Verdict: approved as drafted.** Brand guidelines are not a top-line strategy — they are a CMO-supporting artifact and stay in Creative's wiki. They do not promote to `company/wiki/`. This CMO approval is the final ratification; v1 is now the operating reference for every Logbook surface.

**Specific endorsements.**

- **Section 2 — voice as visual.** This is the load-bearing section and it earns it. V1 (numbers in Plex Mono), V2 (ISO datelines), V3 (sentence-case headlines), V4 (Mark reserved for falsifiable claims), V5 (dateline + 1px navy left rail), V6 (white space as annotation margin) are concrete enough that two different people producing two different surfaces will converge. V4 in particular — accent-color reserved for the falsifiable, decorative use forbidden — is the kind of rule that makes the brand self-policing the way the marketing-strategy voice gate does. This is the right shape.
- **Section 1 — brand thesis.** "The brand should look and read like a record, not a campaign" is the right one-line discipline. Lands the artifact-as-name thesis without dilution. The closing test ("if a design decision doesn't make the surface feel more like a record kept by a serious operator and less like a launch by a startup, the decision is wrong") is the inverse of the voice gate at the visual layer; preserve.
- **Section 4 — color system.** The warm-paper `#F7F4EE` background is the non-obvious right call: cool-gray reads "blog template," pure white reads "AI startup landing page." The rejected adjacent palettes named explicitly (no purple-to-blue AI gradient, no Anthropic-clay knockoff, no Stripe-purple, no Linear-violet, no fintech blue + green check, no devtool dark + neon) are exactly the discriminator we need at the palette level — saves us a thousand arguments downstream.
- **Section 6 — voice samples + rejected headlines.** All five accepted headlines pass the kill test. The five rejected headlines are sharp and properly diagnose *why* each one fails (verb prohibitions, listicle formats, "Excited to announce" as press-release marker). #5 ("Logbook is excited to announce…") is particularly load-bearing — it names the structural marker we have to never reach for.
- **Section 7 — do/don't.** Fourteen pairs (well over the brief's ≥8 floor). "Treat the publication as Logbook with a date or topic stamp" reinforces the marketing-strategy v2 publication-name pattern lock. "Use stock photography never" / "Use illustration never (in v1)" is the right capital-posture-honoring austerity for v1.
- **Section 9 — kill-test sanity check.** The discriminators are real, not performative. The point that an LLM-wrapper publication adopting ISO-week numbering would have to commit to actually publishing weekly with dated entries — and at that point would no longer be an LLM-wrapper publication — is the structural source of the gate, named correctly. Preserve this language.
- **Section 10 — asset list.** The launch-critical / launch-adjacent / defer / not-produced split is operationally correct. Founder produces final pixels per capital posture; this is the right division of labor.

**Open questions resolved (section 11).**

1. **TLD identity choice.** No brand preference. CTO-availability call. Whatever lands (`.ai` / `.so` / `.dev`) gets a one-line update in 8.1 and 8.3 in v1.1; the wordmark and palette do not change with TLD.
2. **Title-pattern call (8.2).** **Locked: combined pattern `Logbook · YYYY-Www — On <topic>`.** Per [Marketing Strategy v2 Initiative 3](../../../cmo/wiki/strategies/marketing-strategy.md) (currently `in-review` with the CEO; the lock is a CMO editorial call under the [publication-name fallback decision](../../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md), not subject to revision by the CEO review since the editorial choice sits with the CMO). Both Pattern A (date-titled) and Pattern B (topic-titled) from this draft's section 8.2 are honored without sacrifice — every issue carries both an ISO-week stamp and a topic sub-headline. In v1.1, replace section 8.2's two-pattern presentation with the combined single pattern, using the same secondary-lockup wordmark + bar + identifier visual treatment. Recurring "what broke this week" column uses `On what broke this week` as the topic line; no separate visual treatment for the recurring column in v1 (CMO recommendation: defer recurring-column typographic distinction to post-launch; iterate on Creative input once we have actual click-through behavior — same recommendation surfaced to CEO as Q1 in marketing-strategy v2).
3. **Photography / illustration register.** Defer. No near-term surface needs a founder photo or commissioned illustration. When a surface arrives, the CMO will re-route the register question through the CEO before commissioning anything. Capital posture remains binding.
4. **Plex Sans vs. Inter as the display face.** **Ratified Creative's change.** Plex Sans primary + Plex Mono + Inter ≤11px fallback stands. Reasoning from the CMO side, additive to Creative's: (a) the IBM Plex family's shared metrics genuinely make the prose/number seam disappear, which IS the brand at the typographic layer (V1 in section 2 is "numbers in Plex Mono"; Plex Sans next to Plex Mono closes the visual gap that Inter next to Plex Mono cannot); (b) accessibility is preserved — Inter still covers ≤11px UI labels where Plex Sans loses crispness on lower-DPI screens, so we are not gaining brand discipline at the cost of small-text legibility; (c) hosting and performance impact is neutral — all three faces are open-licensed and Google-hosted or self-hostable, capital posture honored, total weight delta is one extra font family file with the same OpenType subsetting story; (d) the [Logbook corporate-name decision](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md) names "IBM Plex Sans / Mono + Inter" as the typography stack, which Creative's change preserves verbatim — the change is in role assignment (Plex Sans primary, Inter fallback) not in stack composition. The candidate-02 file's "Inter, or Source Sans 3" pairing was the right v0; the v1 refinement is correct.
5. **Dark-mode scope.** Light-only for email and PDFs stands. No near-term surface where dark-mode email would matter at our scale; web dark mode honored per section 4.

**Filing path.** Filed at `agents/creative/wiki/strategies/brand-guidelines.md` per the Creative role definition's canonical path, not the action 0002 brief's `projects/logbook-brand-guidelines.md` path. **Endorsed as-filed.** The role definition is more durable than the single brief; the strategy template gives proper version, status, and parent-strategy frontmatter, which the project template doesn't. Creative made the right call. No move required.

**Length.** ~3,400 words versus the 1,800–2,500 brief target. **Endorsed.** Trimming would have required cutting an applications example, and the brief explicitly listed five surfaces (web hero, POV header with two patterns, email signature, founder slide, social card) — five examples at sufficient specificity to make the rules actionable cannot fit in 2,500 words. The brief specified the surfaces; the surfaces specified the length. The right call is to honor the surface list and accept the page count.

**No revisions required for v1.** The brand is operationally usable today. v1.1 (no rush, file when convenient) will fold in:
- Section 8.2: replace dual-pattern presentation with single combined pattern `Logbook · YYYY-Www — On <topic>`.
- Section 8.1, 8.3: update TLD reference once CTO triage lands.

**Voice gate sanity check on the guidelines themselves.** I ran the kill test on the guidelines as a document. Pass: an LLM-wrapper startup brand guide would not contain V4 ("the accent color is reserved for verifiable claims; if you find yourself reaching for the accent to make a hero feel more alive, the hero is already wrong"). It would not contain the rejected-headline #5 framing ("'Excited to announce' is the structural marker of a press release. We do not announce. We log."). It would not contain the kill-test discriminator at the close of section 9 ("the brand commits to producing an artifact… that the LLM-wrapper register cannot produce because the artifact requires actual operating reality behind it"). The guidelines are themselves on-brand — they read like a record kept by someone who has thought about how the record will be defended.

**Follow-up filed.** Marketing-analyst action `0002-apply-logbook-brand-to-editorial-drafts.md` filed at [`agents/marketing-analyst/wiki/actions/0002-apply-logbook-brand-to-editorial-drafts.md`](../../../marketing-analyst/wiki/actions/0002-apply-logbook-brand-to-editorial-drafts.md), due 2026-05-22. Applies the Logbook voice + visual conventions (sentence case headlines, ISO datelines, mono numbers, sentence titles in the locked publication pattern, no buzzwords, byline replacement) to the three editorial drafts in `agents/cmo/wiki/projects/pov-channel/drafts/` (manifesto, how-we-picked-our-function, what-broke-this-week).

**Status set to `approved`.** Brand guidelines do **not** promote to `company/wiki/` (per [`company/CLAUDE.md`](../../../../company/CLAUDE.md) and the role definition). This approval is the ratification.

### 2026-05-05 — Creative (drafting)
v1 drafted in a single pass from the locked-direction inputs (Logbook ratification, publication-name fallback, marketing strategy v1, candidate-02-logbook). Filed for CMO review under [action 0007](../../../cmo/wiki/actions/0007-review-brand-guidelines.md), due 2026-06-29. Status set `in-review`. Postmortem voice-ceiling work explicitly out of scope per founder ruling — no Postmortem header, no publication sub-brand, no Postmortem typography.

Notable departures from the candidate file: (1) typography stack moved from Plex Mono + Inter to Plex Sans + Plex Mono with Inter as a ≤11px fallback only — rationale documented in section 5. (2) Logo direction added a small-scale fallback (single `l` in Plex Mono for favicon and avatar contexts) since the candidate file did not address favicon scale. (3) Color system added explicit dark-mode spec (`#3D6CA0` brighter navy for AA contrast on dark ink) — the candidate file did not address dark mode. Everything else descends from the candidate file directly.
