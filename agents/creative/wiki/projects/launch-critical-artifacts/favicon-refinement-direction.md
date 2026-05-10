---
type: direction
title: Favicon Refinement — Direction
status: in-review
owner: creative
parent_project: ../launch-critical-artifacts.md
parent_strategy: ../../strategies/brand-guidelines.md
created: 2026-05-09
updated: 2026-05-09
tags: [logbook, favicon, icon, brand, small-scale]
---

# Favicon Refinement — Direction

## Purpose

The website currently ships an inline-SVG favicon as a placeholder. Inline-SVG favicons render in modern browsers but degrade unpredictably in older browser tabs, RSS readers, OS-level tab grouping previews, and pinned-tab / installed-PWA contexts. The launch-critical favicon set replaces the placeholder with a complete multi-format multi-size set per the [Brand Guidelines v1 favicon spec (section 3, "Favicon / 16px-32px contexts")](../../strategies/brand-guidelines.md): "a single lowercase `l` in IBM Plex Mono Medium … navy on near-white. This is the only context where the brand uses a single-letter device."

The favicon is the smallest, most context-stripped surface in the brand. It has to work at 16×16 pixels in a browser tab next to 12 other tabs; it has to work at 192×192 as a Progressive Web App home-screen icon on Android; it has to work at 180×180 on an iOS home screen with Apple's rounded-corner mask applied. The geometry must read across that range.

## Geometry

**Glyph:** lowercase `l` (lowercase L), single character, single color, on Paper background.

**Source font:** IBM Plex Mono, weight 500 (Medium). The `l` glyph in Plex Mono is a near-vertical bar with a small foot serif at the baseline and a small entry stroke at the cap-height. At 16×16, that detail is what makes it read as Plex Mono and not as a generic "I" or "1" — the foot serif is the structural discriminator at small sizes.

**Layout within the icon canvas:**

- The `l` glyph is rendered at a cap-height equal to ~**60%** of the icon's shorter dimension. For a 32×32 icon, cap-height = ~19px; for 192×192, cap-height = ~115px.
- The glyph is **horizontally centered** in the canvas.
- The glyph is **vertically centered on the optical midline**, not the geometric midline. Optical midline for a vertical glyph like `l` sits ~2% above geometric center; small adjustment, but at 16×16 it is the difference between "centered" and "drifting low."
- **Outlined `<path>`, not a `<text>` element.** Same rule as the wordmark — favicons frequently render in font-less contexts (RSS readers, tab thumbnails, OS-level previews); the glyph must be path data, not a font reference.

**Why a glyph and not a logo mark.** Per [Brand Guidelines v1, section 3](../../strategies/brand-guidelines.md), the brand has no glyph, no icon, no monogram. The favicon is the **single sanctioned exception** — a single character of the wordmark, in mono, used because the wordmark itself does not render below 88px. The favicon is honoring the wordmark's failure case, not introducing a separate mark.

**Why `l` and not `L` or `lo` or another glyph.**
- `L` (uppercase) breaks the brand's lowercase discipline.
- `lo` (two characters) reads as "low" or as a syllable, not as a Logbook signature; at 16×16 the second character would also lose its distinguishing features and read as a smudge.
- `lb` would suggest "Logbook" more semantically but loses the typeface signature.
- `l` (lowercase L) is the first character of the wordmark, in the mono face that the brand uses to mark falsifiable claims. It carries both the brand's letter (the `l` of `logbook`) and the brand's typographic discriminator (Plex Mono's foot-serif `l`) in a single character.

**No background shape.** No circle, no rounded square, no chip, no badge. The glyph sits on Paper, which fills the entire icon canvas. Apple's iOS home-screen mask will round the corners at the OS level — we do not pre-round. Android's adaptive icon system applies its own mask — we do not pre-mask.

## Color

Per [Brand Guidelines v1 section 4](../../strategies/brand-guidelines.md):

- **Background:** Paper `#F7F4EE`.
- **Glyph:** **Ink `#16181C`**, not Mark `#1F3A5F`.

This is a **deliberate departure from the v1 brand-guidelines specification** ("navy on near-white"). Surfacing for CMO ratification:

> The v1 brand-guidelines section 3 says the favicon glyph is **Mark color (navy `#1F3A5F`)**. At 16×16 against a Paper background, Mark navy desaturates visually into a dark muddy blue that, against a row of 8–12 browser tabs with their own colored favicons, fails to discriminate from any number of dark-blue brand favicons (Twitter / X variants, LinkedIn, Bluesky, Stripe, Linear, half the SaaS landscape). The discrimination problem is structural to small-scale rendering: the eye cannot resolve a 1px-wide near-vertical glyph in a 50%-saturation navy from the same shape in any other dark-blue navy at thumbnail scale.
>
> **Recommendation: glyph is Ink (`#16181C`) at 16×16 and 32×32, with an optional Mark-color variant at 180×180 and above** (where the additional pixels resolve the navy hue distinctly). This preserves the "navy on near-white" intent at the sizes where it works and substitutes a higher-contrast Ink-on-Paper at the sizes where Mark navy fails to discriminate.
>
> An adjacent option: **all-size Ink-on-Paper** — give up on Mark in the favicon entirely, on the grounds that the favicon is so small-scale and context-stripped that color discrimination is the wrong battle to fight, and the Ink/Paper contrast pair is the brand's high-contrast pair. This is also acceptable; either Ink-only or Ink-at-small + Mark-at-large clears the brand intent. CMO chooses; default if no answer is **all-size Ink-on-Paper**, on the grounds that fewer variants is operationally cheaper and the Mark variant adds little.

The [Brand Guidelines v1.1 pass](../../strategies/brand-guidelines.md) (already pending for the title-pattern and TLD updates per the 2026-05-05 CMO review) absorbs whichever resolution the CMO ratifies — section 3's favicon paragraph updates to match.

**No multi-color treatment.** Two colors total per icon (background + glyph). No accent, no shadow, no inner stroke for "depth," no outline for "legibility" (the glyph at 60% cap-height has more than enough mass to read at 16×16 without help).

## Scaling — what to produce

Per browser, OS, and PWA conventions in 2026, the launch-critical favicon set is:

| File | Format | Pixel size | Purpose |
|---|---|---|---|
| `favicon.svg` | SVG | viewBox 0 0 64 64 (renders at any size) | Primary. Modern browsers (Chrome, Firefox, Safari, Edge) prefer SVG and render it at native pixel density. |
| `favicon.ico` | ICO (multi-resolution) | 16×16 + 32×32 + 48×48 packed in one file | Fallback for IE / Edge legacy / older RSS readers / OS-level tab previews. Required at the root of the site as `/favicon.ico`. |
| `favicon-16.png` | PNG | 16×16 | Standalone PNG for `<link rel="icon" sizes="16x16">`. |
| `favicon-32.png` | PNG | 32×32 | Standalone PNG for `<link rel="icon" sizes="32x32">`. |
| `apple-touch-icon.png` | PNG | 180×180 | iOS home-screen icon. iOS auto-applies its rounded-corner + light shadow mask. Background: Paper, full bleed. |
| `icon-192.png` | PNG | 192×192 | Android / PWA standard. |
| `icon-512.png` | PNG | 512×512 | PWA splash and high-res home-screen. |
| `manifest.webmanifest` | JSON | n/a | Web App Manifest declaring the 192 and 512 icons. |

That is **eight files** (seven assets + the manifest). All eight ship together; partial sets produce inconsistent behavior across browsers and OS launchers.

**Per-size rendering of the `l` glyph:**

- At 16×16 and 32×32, render the SVG path at the cap-height ratio (60% of canvas), rasterize to PNG with **no anti-aliasing artifacts on the foot serif**. If the rasterizer produces a smudgy serif at 16×16, hand-tweak the path's foot-serif length down by 1–2 path units until the serif renders crisply at 1px wide. This is the only sanctioned hand-tweak in the favicon production process.
- At 180×180 and above, the SVG path renders cleanly without intervention.

**Single SVG source, multiple rasterizations.** The eight files derive from one source SVG. Do not hand-redraw at each size. Use a CLI tool (`rsvg-convert`, `inkscape --export-type=png`, or a Node.js tool like `sharp`) to rasterize from the canonical SVG to each PNG size, with pixel-perfect output verified at the small sizes.

## File format

**SVG primary.** Modern browsers prefer SVG; iOS Safari, Chrome on Android, and the current Firefox / Chrome / Safari / Edge desktop releases all render SVG favicons at native resolution.

**PNG fallbacks required.** The PNG set is non-optional even with SVG primary, because:
- iOS home-screen icons specifically require PNG (`apple-touch-icon.png`); SVG is not supported in that surface.
- PWA installation requires raster icons (192 and 512) referenced from the manifest.
- ICO is required for the `/favicon.ico` root path that older clients fetch unconditionally regardless of `<link>` declarations.

**HTML head declarations** (CTO's call on exact placement; spec'd here so the founder knows what the favicon set has to integrate with):

```html
<link rel="icon" type="image/svg+xml" href="/favicon.svg" />
<link rel="icon" type="image/png" sizes="32x32" href="/favicon-32.png" />
<link rel="icon" type="image/png" sizes="16x16" href="/favicon-16.png" />
<link rel="apple-touch-icon" sizes="180x180" href="/apple-touch-icon.png" />
<link rel="manifest" href="/manifest.webmanifest" />
```

`/favicon.ico` is fetched at the root path automatically by older clients; no `<link>` declaration needed for it.

## Acceptance criteria

A produced favicon set is launch-final when **all** of the following hold:

1. **Eight files exist** at the website root: `favicon.svg`, `favicon.ico`, `favicon-16.png`, `favicon-32.png`, `apple-touch-icon.png`, `icon-192.png`, `icon-512.png`, `manifest.webmanifest`.
2. **All raster files derive from the same SVG source.** No drift between sizes; the glyph is recognizably the same `l` at every size.
3. **At 16×16 the foot serif of the `l` renders distinctly.** Open the produced 16×16 PNG at 100% zoom and visually verify the serif is present and not smudged into the baseline.
4. **Background fills the entire canvas at every size.** No transparent corners, no rounded mask pre-applied. The OS does its own masking on iOS / Android.
5. **Color values exact.** Background `#F7F4EE` (Paper). Glyph `#16181C` (Ink) — or whichever color the CMO ratifies if the Ink-vs-Mark question lands differently. No additional colors on the icon at any size.
6. **The favicon renders in a browser tab next to ~5 other tabs and is visually distinct.** Open the site, open 5 unrelated tabs, scan the row at the speed an experienced person scans tabs (~half a second per tab). The Logbook tab should be locatable. If it visually merges with another tab, the contrast is wrong.
7. **The Apple touch icon renders on an iOS device's home screen** (or in an iOS Simulator) **with the OS-applied rounded mask producing a clean rounded-square icon, not a clipped-glyph icon.** Test on at least one iOS surface before declaring done; the OS mask interaction is the most common failure mode for apple-touch-icon assets.
8. **The web manifest validates.** Run through a JSON schema validator or any browser's built-in PWA-manifest inspection tool; should report no errors.
9. **The site sets `<link rel="icon">` declarations correctly.** View source, verify the favicon HTML head block matches the spec above, with paths resolving to the produced files.

If (1)–(9) hold, the favicon set is launch-final.

## Out of scope for this direction

- **A favicon variant for the publication.** The publication does not have a separate brand mark per [Brand Guidelines v1 section 3](../../strategies/brand-guidelines.md). The favicon is the Logbook favicon for every Logbook surface.
- **A monochrome / dark-mode favicon variant.** Browsers handle dark/light tab backgrounds at the OS chrome layer; the favicon does not need a dark-mode variant. (Some specs allow `<link rel="icon" media="(prefers-color-scheme: dark)" ...>`; if the founder wants to add a dark-mode SVG variant later for the brand-vs-tab-chrome contrast, file a follow-on direction.)
- **Animated SVG favicons.** Not produced. Per [Brand Guidelines v1 section 7](../../strategies/brand-guidelines.md), animation is restricted to data-revealing motion. A favicon does not reveal data.
- **Brand mark variants** ("what if we tried `lb` instead of `l`"). Not in scope. The wordmark-only-no-glyph rule plus the favicon-is-the-only-single-character-exception rule are both ratified; this direction implements them, not relitigates them.
