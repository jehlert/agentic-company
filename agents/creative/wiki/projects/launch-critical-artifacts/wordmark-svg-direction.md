---
type: direction
title: Wordmark SVG — Direction
status: in-review
owner: creative
parent_project: ../launch-critical-artifacts.md
parent_strategy: ../../strategies/brand-guidelines.md
created: 2026-05-09
updated: 2026-05-09
tags: [logbook, wordmark, svg, typography, brand]
---

# Wordmark SVG — Direction

## Purpose

Replace the website's current placeholder — a plain-text `logbook` string held together by CSS `letter-spacing` — with a single, font-independent SVG wordmark that renders identically regardless of which fonts the visitor's browser has loaded, which OS rendering pipeline they're on, or whether they're seeing the site through an aggressive RSS reader, an email-client preview, or a screenshot in a third-party tool. The wordmark is the only piece of brand identity that must travel with the page intact; every other surface inherits from it.

Per [Brand Guidelines v1, section 3](../../strategies/brand-guidelines.md), the wordmark is the **primary lockup** — `lowercase logbook, IBM Plex Sans Medium, tracking ~ -10 (~1% negative letter-spacing), single color, default Ink-on-Paper`. This document specifies how that rule becomes a deliverable SVG.

## Letterforms

**Source font.** IBM Plex Sans, weight 500 (Medium). Open-licensed via the SIL Open Font License. Available on Google Fonts and self-hostable. Capital posture honored — zero spend.

**Glyph set.** Seven lowercase characters: `l`, `o`, `g`, `b`, `o`, `o`, `k`. No uppercase, no punctuation, no numerals, no diacritics. The wordmark is a single-word lockup; it is not a font specimen.

**Conversion to outlines.** The SVG must ship the glyphs as `<path>` elements (outlined), not as `<text>` elements that reference a font family by name. Outlining is non-negotiable — the wordmark must render identically with no font dependency. This is the entire reason the SVG exists; if we ship `<text>` we have rebuilt the CSS placeholder.

**Tracking.** Negative `~10/1000 em` (~ -1% letter-spacing). Apply this **before** outlining the glyphs — adjust each glyph's horizontal advance in the source app (Glyphs, Figma, Illustrator, or even a raw `font-feature-settings` adjustment in a text-to-path converter), then convert. The visual goal per the brand guidelines is "set as a single confident word, not spaced out as a brand." Test by setting `logbook` next to the unadjusted default; the adjusted version should read tighter without any pair looking pinched.

**Optical adjustments — none beyond what the typeface already gives us.** IBM Plex Sans is a system typeface designed for technical reading; its built-in optical sizing and kerning pairs are correct as drawn. Do not hand-kern individual pairs. Do not adjust the bowl of `g` to "feel more like a logo." Do not make `l` taller for "presence." The wordmark's discipline is that it is set, not designed — that is the artifact-as-name thesis at the typographic layer.

**Weight check.** If Plex Sans Medium reads visually heavier or lighter than expected at the rendered size, the cause is almost certainly screen DPI or background contrast, not the font choice. Do not switch to Regular (400) or Semibold (600). Per [Brand Guidelines v1, section 5](../../strategies/brand-guidelines.md), weights 400 / 500 / 600 are the only sanctioned weights and Medium is the lockup weight.

## File format requirements

**Format.** SVG 1.1, UTF-8, no XML namespace abuse. Single file per color variant (three variants — see below).

**Viewport.** `viewBox="0 0 W H"` where `W` is the natural rendered width of the outlined string at a chosen reference cap-height of `100` units, and `H` is the cap-height plus a small symmetric vertical padding equal to the wordmark's x-height divided by 4. The padding exists so the wordmark does not visually clip at small sizes when CSS sets `width: 88px` (the brand's minimum-size rule).

**Reference numbers** (start here; adjust to actual rendered metrics):
- Cap height: `100` units.
- x-height: ~`52` units (Plex Sans's natural ratio).
- Vertical padding above and below: `13` units each (~x-height / 4).
- Total height: ~`126` units.
- Total width: render `logbook` in Plex Sans Medium at cap-height `100`, apply tracking `-10`, measure. Likely lands ~`410–430` units; final width is whatever the outlined glyphs measure plus zero horizontal padding (clear-space rule is enforced by the consumer at use-site, not baked into the SVG).

**No `<text>` elements.** Glyphs ship as `<path>` only.

**No `<style>` blocks.** Color is set via the `fill` attribute on the parent `<g>` or on each `<path>`. CSS-in-SVG breaks in many email clients and creates a second source of truth for the wordmark color.

**No stroke.** Plex Sans Medium is a fill-only design. Do not add a stroke "for legibility at small sizes" — at small sizes the wordmark is not used (per the brand guidelines minimum-size rule, the dateline header device replaces the wordmark below 88px, and the favicon uses the `l` glyph).

**Baseline alignment.** The font's baseline must sit at exactly `cap-height + (vertical padding)` units down from the top of the viewBox. Descenders (`g`) extend below the baseline naturally; the bottom padding is sized to accommodate the `g` descender comfortably. Verify by rendering at 16px and checking that no part of `g` clips against the SVG bottom edge.

**File size.** Target ≤2KB uncompressed per variant after minification (run through SVGO or equivalent with default settings). The wordmark is seven outlined glyphs; a 2KB ceiling is generous. If the file is larger, paths have unnecessary precision (round to 2 decimal places, not 6) or stray metadata (drop XML editor signatures, comment blocks, unused defs).

**Three variants required:**

1. **`logbook-ink.svg`** — Ink (`#16181C`) fill. Default. Used on Paper backgrounds (the website default surface).
2. **`logbook-paper.svg`** — Paper (`#F7F4EE`) fill. Used in dark mode and on Ink-background surfaces.
3. **`logbook-mark.svg`** — Mark (`#1F3A5F`) fill. Reserved for the rare contexts where Mark-on-Paper is the right call (per Brand Guidelines v1, section 3, "Mark variant for the rare contexts that need it"). Ship even if launch surface does not yet use it; foreseeable use is the OG card sender lockup.

Color is hard-coded into each SVG file via `fill="#hex"`. Do not use `currentColor` and do not parameterize. The wordmark is the most load-bearing brand asset; it gets one color per file and zero ambiguity.

## What the wordmark communicates

- **The company name is the artifact.** A logbook is a dated, on-the-record record of what happened. The wordmark is set as a single confident word because the artifact-as-name thesis is the wedge.
- **Operator register, not designer register.** Plex Sans Medium reads as "set in a system typeface chosen for technical reading" — not as "drawn for us by a brand agency." That register is the discriminator against the LLM-wrapper-startup brand surface.
- **Cadence and discipline through restraint.** Lowercase, single-color, no decoration. The wordmark looks like the header of a record, because it is.

## What the wordmark explicitly does NOT communicate

Per [Brand Guidelines v1, section 3](../../strategies/brand-guidelines.md), enumerated:

- **No tagline.** No "Logbook — the agentic operating record" lockup. No "Logbook · Operating Records for Agentic Companies." The wordmark stands alone. If a surface needs explanatory copy, the explanatory copy lives in the surface body, not under the wordmark.
- **No glyph, no icon, no monogram, no mascot, no "L" mark.** No anchor, no compass, no logbook-as-physical-object illustration. We use the maritime word for its register, not its imagery.
- **No secondary mark.** The publication does not get its own mark; it runs under the Logbook letterhead with a dateline (per Brand Guidelines v1, section 3, secondary lockup, and Marketing Strategy v3 Initiative 3).
- **No gradient, no dimensional treatment, no drop shadow, no outline / stroke variant, no italic, no reversed-out badge, no two-tone.**
- **No alternate weight for "expressive" use.** Medium is the only lockup weight. Heavier (700+) reads as marketing; lighter (300 or below) reads as design-system-showcase. Both fail the register test.

If a request comes in to produce any of the above as a variant "for a one-off," the answer is no. The brand discipline is that there are no one-offs at the wordmark level; the wordmark is the most surface-stable element in the system.

## References — watch-officer-register typesetting the founder can search

The brand register for the wordmark is "set, not designed" — typeset in a system face the way a record header is typeset. Three references to ground that aesthetic; all are searchable in 30 seconds.

1. **MIT Press Direct (`direct.mit.edu`).** The MIT Press journal site headers — particularly the journal-name lockups on individual journal landing pages — are set in a small-caps or low-contrast sans, single color, no glyph, with the journal title functioning as the entire identity. The discipline is the same: the publication's name is the publication's brand, no ornament needed. Search: "MIT Press journals." Look at any journal page (e.g., *Daedalus*, *Computational Linguistics*) and study how the journal name is typeset in the header.

2. **Standard Ebooks (`standardebooks.org`).** The site wordmark is set in League Spartan, lowercase, single color, no glyph, with a quiet seriousness that carries the entire brand. The site is a volunteer project producing carefully typeset public-domain books — the entire brand is "we set books seriously and we set our wordmark with the same discipline." This is the closest aesthetic ancestor for the Logbook wordmark in existing typography on the web. Search: "standardebooks.org."

3. **The Lancet (`thelancet.com`) — wordmark only, ignore the rest of the site.** *The Lancet*'s wordmark — the all-caps red wordmark in the masthead — is the canonical "journal of record" brand at scale. Logbook is not red, not all-caps, and not 200 years old, so the reference is partial; what we are borrowing is the discipline of "the wordmark **is** the entire visual identity, set in a single typeface, no glyph, no decoration, used everywhere the publication appears." Search: "the lancet logo." Study how the wordmark functions as the masthead, the print cover identity, and the digital site identity simultaneously.

The Logbook wordmark is closest in feel to Standard Ebooks, in discipline to MIT Press journal headers, and in masthead-as-identity philosophy to *The Lancet*. If the rendered SVG looks like any of those three lineages, the direction is being executed correctly. If it looks like a Webflow-template wordmark, a SaaS-startup logo, or a Brand Guidelines book cover, the direction is being executed incorrectly.

**Anti-references** — do not look at: Stripe, Linear, Vercel, OpenAI, Anthropic, or any wordmark associated with a 2024–2026 AI-startup launch. The aesthetic ancestry we want predates the AI-launch register by decades.

## Acceptance criteria for the founder's produced SVG

A produced SVG is launch-final when **all** of the following hold:

1. **Three files exist:** `logbook-ink.svg`, `logbook-paper.svg`, `logbook-mark.svg`.
2. **Each file contains zero `<text>` elements.** All glyphs are outlined `<path>` elements.
3. **Each file contains zero `<style>` blocks and zero CSS classes.** Color is set via `fill="#hex"` only.
4. **The fill colors match exactly:** `#16181C` for Ink, `#F7F4EE` for Paper, `#1F3A5F` for Mark. No alpha channel, no rgba, no hsl.
5. **Each file is ≤2KB after SVGO minification with default settings.**
6. **Each file's viewBox accommodates the `g` descender without clipping when rendered at 16px through 512px.** Test at 16, 32, 88, 120, 240, 512 — all should look correct.
7. **Tracking is visibly tighter than default Plex Sans Medium.** Set the produced wordmark next to a default-tracked `logbook` in Plex Sans Medium at the same cap-height; the produced wordmark reads as a single tighter word.
8. **No glyph hand-tweaking.** Glyphs match Plex Sans Medium reference outlines to within rounding precision (2 decimal places). The bowl of `g`, the terminal of `k`, the counters of `o` are all standard Plex Sans, not customized.
9. **No metadata leakage.** The SVG does not contain `<title>`, `<desc>`, `inkscape:` or `sodipodi:` namespace attributes, comment blocks naming the source app, or font-foundry attribution comments. (Plex Sans's OFL attribution lives in the website's `/fonts/LICENSE.txt`, not in the wordmark file.)
10. **At rendered widths 88px and above, the wordmark is legible without aliasing artifacts.** Below 88px, per Brand Guidelines v1 section 3, the wordmark is not shown — the surface uses the dateline header device or the `l`-glyph favicon instead.

If any of (1)–(10) fail, the wordmark is not launch-final and is rerolled before the OG card template integrates it.

## Out of scope for this direction

- **Animation.** The wordmark does not animate. Per [Brand Guidelines v1, section 7](../../strategies/brand-guidelines.md): "Animate only when the animation reveals data." The wordmark does not reveal data; it is the wordmark.
- **Responsive sizing logic.** How the website CSS sizes the wordmark at different breakpoints is the website implementation's call, governed by the brand-guideline minimum-size rule (88px wide on screen, 18mm wide in print). Not a wordmark-direction concern.
- **The secondary lockup** (`logbook | 2026-W19` / topic header). Specified in [Brand Guidelines v1, section 3 and 8.2](../../strategies/brand-guidelines.md); built downstream as part of the POV-channel issue header template, not as part of the wordmark SVG.
- **Print production specs.** Print is a launch-adjacent surface (founder-talk slides at venues), not launch-critical. Print-specific spec lands when a venue requires a print artifact.
