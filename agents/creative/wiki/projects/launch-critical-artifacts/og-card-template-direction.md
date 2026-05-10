---
type: direction
title: OG Card Template — Direction
status: in-review
owner: creative
parent_project: ../launch-critical-artifacts.md
parent_strategy: ../../strategies/brand-guidelines.md
created: 2026-05-09
updated: 2026-05-09
tags: [logbook, og-card, social, share-preview, template, brand]
---

# OG Card Template — Direction

## Purpose

When a Logbook URL is pasted into Slack, LinkedIn, X, iMessage, Bluesky, an email client, or anywhere a link unfurls, the resulting preview card is the first — and frequently the only — visual artifact a Head of Operations or Chief of Staff sees of the brand. The current website ships zero OG card; the unfurl resolves to whatever the consuming platform's fallback is (typically a domain name + a generic globe icon), which is a worse first impression than the surface-level placeholder it sits behind.

Per [Brand Guidelines v1, section 8.5](../../strategies/brand-guidelines.md), the OG card spec exists. This document specifies the **template** that renders that card per-page (or once, for non-issue pages) and the operational mechanics that produce it.

## Dimensions

**1200×630 pixels.** Open Graph standard. This is the dimension Facebook, LinkedIn, Slack, iMessage, Bluesky, and most other consumers expect; X also accepts 1200×630 and renders it as a `summary_large_image`. Do not produce 1200×600, 1080×1080, 1200×675, or other near-miss dimensions; the standard is unambiguous and the consumers crop predictably from it.

**Pixel density.** Output at 1× (1200×630 actual pixels). The platforms downsample for thumbnails and re-render for retina at their end; producing a 2× source (2400×1260) helps no one and inflates file size for the link-preview crawlers that fetch the asset.

**File format.** PNG, 8-bit color, no alpha. Target file size ≤120KB after compression (run through `pngquant` or equivalent at quality 80–90). Per-page dynamic generation can produce JPG instead if the dynamic-render path benchmarks faster on the worker (see "Generation approach" below); JPG quality 85, no chroma subsampling, target ≤80KB.

**Background color.** Paper (`#F7F4EE`), full bleed. No alpha; the entire 1200×630 surface is filled.

## Layout — what is static, what is dynamic

The card is mostly static — the load-bearing content is the headline and the dateline, which are the only fields that vary per page. Everything else is fixed.

**Static elements** (identical across every card render):

1. **Logbook wordmark.** Top-left. 80px from the left edge of the canvas, 80px from the top. Wordmark rendered at 120px wide (cap-height ~30px in card units; the Ink-fill variant of the wordmark SVG, rasterized at this size). Per [Brand Guidelines v1, section 3](../../strategies/brand-guidelines.md), this is the primary lockup. Color: Ink (`#16181C`).

2. **Dateline rail device** (the 1px navy vertical bar from V5 of the brand guidelines). Positioned at `x = 80px` from the left edge, running from `y = 200px` (the top of the headline content area) down to `y = 550px` (the bottom of the headline content area). 1px wide, Mark color (`#1F3A5F`), full opacity. This is the same vertical-rule device used in body layouts and founder-talk slides; on the OG card it visually anchors the headline area to the brand's recurring rail device. The dateline text (when present) sits flush to the rail's right edge with 24px of horizontal padding.

3. **Domain identifier in the bottom-left.** Plex Mono 500, 18px, Ink color, lowercase: `logbook.<tld>` (the actual hostname for the live site at the time the template is built — currently `logbook.ehlert843.workers.dev`; will become whatever the CTO TLD-triage produces in the longer run). 80px from the left edge, 80px from the bottom edge. The domain in mono is the receipt that the card came from a real Logbook surface, not a screenshot or a fake.

4. **No other static elements.** No "Logbook" wordmark repetition (the wordmark in the corner is sufficient). No tagline. No URL bar. No icon row. No "share" affordance. No background pattern, gradient, illustration, or photograph. The card is mostly empty Paper, on purpose — emptiness reads as a record left clean for what it carries, not as a marketing surface that has not been filled in.

**Dynamic elements** (vary per page render):

1. **Issue title (the load-bearing dynamic element).** Plex Sans 600 (Semibold — the only place in the brand where Semibold is the primary face, justified by OG-card scale and the need for the headline to carry across small thumbnails). Ink color (`#16181C`). Sentence case. Max two lines; if the title overflows two lines at the specified type size, the template truncates with a `…` and trusts the rest of the title to surface in-platform. Type size: **48px** for two-line titles, **56px** for one-line titles (template logic: render at 56, fall back to 48 if it overflows one line). Leading: `1.2`. Tracking: `-10` (1% negative, consistent with the wordmark). Positioned at `x = 104px` (rail at 80 + 24px padding) from the left edge, `y = 232px` from the top (~50% down the canvas).

2. **ISO dateline below the title.** Plex Mono 500, 24px, Mark color (`#1F3A5F`). Format: `2026-Www` for issue-week pages (`2026-W28` for the manifesto, etc.) or `YYYY-MM-DD` for dated non-issue pages. Positioned 32px below the bottom of the title (regardless of whether title is one or two lines). For the variants where dateline + ISO week both exist (e.g., `2026-W28 · 2026-07-08`), render with a Plex Mono `·` separator and a single space on each side.

3. **Optional sub-headline / topic line, only on issue pages.** Per Marketing Strategy v3 Initiative 3, issue titles render as `Logbook · YYYY-Www — On <topic>`. The OG card renders the *topic line* as the headline (the `On <topic>` portion), and the `Logbook · YYYY-Www` portion is *not* rendered as headline text — that information is already carried by the wordmark + dateline pair. Doing so keeps the headline from competing with the brand identity. Treatment of the topic-line text is identical to the issue-title treatment above.

**Visual schematic (low-fidelity ASCII, for layout reference only — not the rendered card):**

```
+-----------------------------------------------------------+
|  logbook                                                  |
|                                                           |
|                                                           |
|  |                                                        |
|  |  on wiki rot in an agentic company                     |
|  |                                                        |
|  |                                                        |
|  |  2026-W37 · 2026-09-09                                 |
|  |                                                        |
|  |                                                        |
|  |                                                        |
|  logbook.<tld>                                            |
+-----------------------------------------------------------+
```

The rail (`|`) extends only behind the headline content area, not the full card height. The wordmark and the domain identifier sit outside the rail's vertical extent.

## Type treatment — anchored on Brand Guidelines v1 section 5

| Element | Face | Weight | Size | Color | Tracking | Case |
|---|---|---|---|---|---|---|
| Wordmark | (rasterized SVG; not a font render) | n/a | 120px wide | Ink `#16181C` | (baked into SVG) | lowercase |
| Headline (one-line) | IBM Plex Sans | 600 (Semibold) | 56px | Ink `#16181C` | -10 (1% negative) | sentence case |
| Headline (two-line) | IBM Plex Sans | 600 (Semibold) | 48px | Ink `#16181C` | -10 (1% negative) | sentence case |
| Dateline | IBM Plex Mono | 500 (Medium) | 24px | Mark `#1F3A5F` | 0 | n/a (numeric) |
| Domain identifier | IBM Plex Mono | 500 (Medium) | 18px | Ink `#16181C` | 0 | lowercase |

Plex Sans 600 (Semibold) is used here as a deliberate exception within the brand's allowed weight set (400, 500, 600 per [Brand Guidelines v1 section 5](../../strategies/brand-guidelines.md)). At OG-card scale, the headline is rendered at 48–56px; Medium (500) under-reads against Paper at the thumbnail sizes most consumers display the card at. Semibold is the single sanctioned headline weight at this surface and only at this surface — body prose, founder talks, and POV channel headers continue to use Medium per the guidelines.

## Color — anchored on Brand Guidelines v1 section 4

Three colors. All explicit hex, all full opacity, no alpha channel anywhere on the card.

- **Background:** Paper `#F7F4EE`.
- **Wordmark, headline, domain identifier:** Ink `#16181C`.
- **Dateline, vertical rule:** Mark `#1F3A5F`.

Mark appears in exactly two places: the dateline (which is a numeric / falsifiable claim per V4 of the voice-as-visual rules) and the vertical rule (which is the recurring brand device per V5). Mark does not appear on the headline. Mark does not appear on the domain identifier. Mark is not used decoratively. If a future variant requests "let's use Mark on the headline for emphasis," the answer is no — the headline is already the emphasis; adding Mark dilutes the rule.

**Dark-mode card.** Per [Brand Guidelines v1 section 4](../../strategies/brand-guidelines.md), email and PDFs render light-only. OG cards belong to the same light-only category — they render in whatever light/dark context the consuming platform applies, and many platforms apply their own dark-mode treatment to the card on display. We ship one card variant only (Paper background, Ink text, Mark accents), and let the platforms handle their own background framing.

## Fallback — non-issue pages

Most pages on the launch site are not issues — the home page, the about page (if produced), the archive listing, and any project / decision page exposed publicly. The OG card for these renders with:

1. **Same static layout** (wordmark, rail, domain identifier).
2. **Headline:** the page's `<title>` text, sentence-case-normalized, truncated at two lines.
3. **No dateline.** The dateline area is empty space; the rail does not extend through that vertical band (it stops at the bottom of the headline). For pages that are conceptually dated (a project page with a `created:` date, for example), the page's `created:` date renders in the dateline slot in `YYYY-MM-DD` format, no ISO-week prefix.

For the **home page specifically**, the headline reads:

> **the agentic company that runs itself. we keep our logbook in public so you don't have to start from zero.**

Sentence case throughout, no period after "zero" if it would push to a third line. (This headline mirrors [Brand Guidelines v1 section 8.1](../../strategies/brand-guidelines.md) and the [Marketing Strategy v3 positioning sentence](../../../../company/wiki/strategies/marketing-strategy.md), with one tightening — the positioning uses "scratch" / "zero"; both work; pick one and lock it across all surfaces in the v1.1 brand-guidelines pass.)

For the **archive page**, the headline reads:

> **the operating record. every issue, in order.**

For pages without a sensible default headline, fall back to the home-page headline. A blank headline area on an OG card reads as a broken integration; the home-page headline is always honest enough to ship.

## Generation approach — recommendation

Two architectures are viable; the recommendation is **dynamic per-page generation** at the worker layer, with a static home-page card as the bootstrap fallback while the dynamic renderer is being built.

**Recommended: dynamic per-page generation.**

The site is hosted on Cloudflare Workers (per [logbook-website project](../../../cto/wiki/projects/logbook-website.md)). The worker can render OG cards on demand using `@vercel/og` (or the Cloudflare-native Workers equivalent — `workers-og` is the open-source port and runs without bundling a full headless Chromium). The render pipeline:

1. A request arrives for `/og?title=<urlencoded>&dateline=<urlencoded>` (or `/og/<page-slug>` if a route-based form is preferred).
2. The worker reads the title and dateline from query params (or looks them up from the page slug in a content registry — the content map for issues and static pages, kept in repo).
3. The worker renders a JSX-as-HTML template with the static elements + dynamic elements as specified above.
4. The renderer rasterizes to PNG and returns with `Content-Type: image/png` and aggressive cache headers (`Cache-Control: public, max-age=31536000, immutable` keyed on the title hash).
5. Each Logbook page's `<head>` includes `<meta property="og:image" content="https://logbook.<tld>/og?title=...&dateline=..." />` (or the route-based variant).

**Template variables** (the `og?title=...&dateline=...` query interface):
- `title` — string, urlencoded, 1–120 characters. Rendered as the headline. Required.
- `dateline` — string, urlencoded, 0–24 characters. Rendered as the dateline below the headline. Optional; if omitted, dateline area is empty space.

A page with `title=on wiki rot in an agentic company&dateline=2026-W37 · 2026-09-09` produces the schematic example above.

Two reasons dynamic is the recommendation:

1. **Per-issue uniqueness without per-issue manual production.** Marketing Strategy v3 Initiative 3 schedules **7 issues** in the launch run (W28–W34), with each carrying a distinct topic line. Producing seven hand-rendered PNG cards is operationally fine for the first run, but the cadence continues past the launch run, and at issue 20+ the manual cost compounds. A dynamic renderer makes per-page cards a zero-cost surface forever.
2. **Consistency enforcement by construction.** A hand-rendered card will, eventually, drift. Someone will use the wrong type size, the wrong dateline color, the wrong margins. A worker-rendered template makes drift impossible by construction — the template is the only way a card can be produced.

**Bootstrap fallback (use until the dynamic renderer ships):** produce **one** static PNG card for the home page using the layout above, with the home-page headline. Reference it in the home page's `<head>` via `<meta property="og:image" content="https://logbook.<tld>/og-default.png" />`. This is the launch-critical artifact that has to exist before any URL is shared anywhere; the dynamic renderer is launch-adjacent (must exist before issue 1 ships on `2026-07-08`, but can lag the wordmark and favicon work).

**Anti-recommendation: static per-issue cards as the long-term path.** Manual rendering of seven cards for the launch run is acceptable as a stop-gap if the dynamic renderer is not built in time. As the long-term path, manual rendering fails on the consistency-enforcement criterion above. Do not commit to static-per-issue as the architecture; commit to dynamic, with manual as a fallback only.

## Acceptance criteria

A produced OG card system is launch-final when **all** of the following hold:

1. **Static home-page card exists** at a stable URL (`/og-default.png` or equivalent). 1200×630 PNG, ≤120KB, layout matches the spec above, home-page headline rendered.
2. **The home page's `<head>` contains** `<meta property="og:image" content="...">` pointing to a card URL that returns the home-page card.
3. **A test paste** of the home-page URL into Slack, LinkedIn, and X (or whichever subset is reachable to the founder) produces a card preview that matches the rendered PNG within the consuming platform's normal cropping.
4. **(Launch-adjacent, by `2026-07-08`):** dynamic renderer ships at `/og?title=...&dateline=...`. Each issue's `<head>` references the dynamic URL with the issue's title and dateline. Test render of `/og?title=on%20wiki%20rot%20in%20an%20agentic%20company&dateline=2026-W37` produces a card matching the schematic above.
5. **Color exactness:** background `#F7F4EE`, wordmark / headline / domain `#16181C`, dateline / rail `#1F3A5F`. Sample any pixel in the relevant region; the value matches.
6. **Type exactness:** Plex Sans Semibold at 48 or 56px for headline, Plex Mono Medium at 24px for dateline, Plex Mono Medium at 18px for domain. Other faces / weights are bugs.
7. **No additional design elements** beyond the four static and three dynamic items specified. No icons, gradients, illustrations, photo treatments, or marketing decoration. If the card looks like the schematic, the direction is right.
8. **Mark appears in exactly two regions** (rail + dateline) and nowhere else. If Mark appears on the headline, the domain, or as a background tint, the implementation has missed the V4 voice-as-visual rule.

If (1)–(3) and (5)–(8) hold, the card is launch-critical-acceptable. (4) is the launch-adjacent target.

## Out of scope for this direction

- **OG metadata beyond `og:image`** — `og:title`, `og:description`, `og:type`, `twitter:card`, etc. — belong to the page-template layer, not the card-template layer. The CTO / founder set these per page from the page's content; this direction does not specify them.
- **A separate Twitter card** at 1200×675 or 800×418. Skip; X renders 1200×630 acceptably as `summary_large_image`. If the per-platform render quality on X becomes a measured problem, file a follow-on direction; do not pre-emptively produce variants.
- **Animated cards / video previews.** Not produced. Per [Brand Guidelines v1 section 7](../../strategies/brand-guidelines.md), animation is restricted to data-revealing motion. An OG card does not reveal data; it is the card.
- **Per-issue hand-illustrated artwork.** Foreclosed. The card is type-only on Paper. If a future commissioned illustration enters the brand (per [Brand Guidelines v1 section 11 Q3](../../strategies/brand-guidelines.md), CEO-approval-only), the OG card spec is revisited.
