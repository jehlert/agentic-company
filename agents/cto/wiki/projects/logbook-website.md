---
type: project
title: Logbook Website (Initiative 2 — flagship P0)
status: live
lead: cto
meetings_count: 0
created: 2026-05-08
updated: 2026-05-10
parent_strategy: ../../../../company/wiki/strategies/technology-strategy.md
related_projects:
  - initiative-4-orchestrator-side-channel.md
related_decisions:
  - ../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md
related_actions:
  - ../actions/0002-execute-flagship-pre-spend-prep.md
related_artifacts:
  - ../../../creative/wiki/strategies/brand-guidelines.md
tags: [logbook, website, web-presence, initiative-2, flagship, p0, astro, cloudflare-workers, static-assets, live]
---

# Logbook Website (Initiative 2 — flagship P0)

## Goal

Stand up the Logbook public website at `<project>.pages.dev` (custom domain deferred until founder approves TLD spend) by 2026-06-15, soft-launch ready by 2026-07-08 (W28) for the CMO's editorial first issue. The site is the company's first real public surface and the most direct expression of the company strategy's positioning sentence — "Logbook publishes the operating record of an agentic company."

Done looks like: an outside reader navigates to the site, sees a one-line statement of posture, sees what we are currently writing about (with a date), sees the most-recent issue (with a date), and clicks through to read it. The whole site is one column. Headlines are sentence case. Numbers are mono. Datelines are ISO. The accent color is reserved for falsifiable claims.

## Status

**2026-05-10 — `live`. First three real editorial issues shipped + audit dashboard wired.** Coordinated commit round delivered: commit [`d36ce77`](https://github.com/jehlert/agentic-company-website/commit/d36ce77) bundled MA's W28-W30 editorial drops with CTO's Initiative 4 dashboard wiring; pushed to `origin/main`; Cloudflare's pipeline rebuilds the site once on push receipt. New surfaces on this rebuild: `/issues/2026-w28-on-why-this-exists/`, `/issues/2026-w29-on-how-we-picked-our-function/`, `/issues/2026-w30-on-what-broke-this-week/`, `/audit/`. Placeholder `sample.md` removed in the same commit (CMO-ratified). Build re-verified clean before push: 6 pages in 1.41s, schema-validated, no warnings. See [action 0007 closure entry](../actions/0007-commit-logbook-editorial-issues.md#2026-05-10--done--bundled-commit-shipped-cloudflare-rebuild-triggered).

**2026-05-09 — `live`. SITE LIVE in the wild; action 0002 CLOSED 5+ weeks ahead of schedule.** Founder confirmed the post-`23394a9` deploy succeeded. URL of record (current, pre-rename): `https://update-worker-name-to-agentic-comp-b75f-agentic-company-website.ehlert843.workers.dev/`. Post-Worker-rename canonical URL (founder is renaming in dashboard): `https://logbook.ehlert843.workers.dev/`. Net cost: $0 (Cloudflare Workers free tier). Full failure-mode chain (`dfcdd40` → `4a9a31c` → `87d3273` → `23394a9`) and closure rationale on [action 0002 closure entry](../actions/0002-execute-flagship-pre-spend-prep.md#progress-2026-05-09--site-live--action-closed-5-weeks-ahead-of-schedule). Project status moves from `in-progress` to `live` — site is in the world; downstream work (audit dashboard wiring, editorial content, pixel artifacts) is tracked under separate owners.

**2026-05-09 (earlier) — Architecture pivoted from Pages to Workers + Static Assets; commit `87d3273` pushed.** Founder follow-up to the still-failing deploy confirmed the Cloudflare project for this repo was created as a **Worker** (not Pages). Cloudflare's modern recommended pattern in this case is Workers + Static Assets — a thin Worker entry-point delegates every request to a static-assets binding pointing at Astro's `dist/`. Pivoted in-place: rewrote `wrangler.toml` (added `main = "src/index.ts"`, `[assets]` block; dropped `pages_build_output_dir`); created `src/index.ts` (canonical assets-fetch handler); added `@cloudflare/workers-types` to devDeps + tsconfig types. Local `npm install` + `npm run build` clean (4 pages, 1.74s, `dist/` shape unchanged). Disabled GitHub Action stays disabled.

**2026-05-09 (earlier) — `4a9a31c` pushed.** Disabled GitHub Action workflow (renamed to `.disabled`) to remove the duplicate-pipeline collision. Diagnosis #1 from that progress entry ("project may be a Worker, not Pages") was prescient and confirmed by founder follow-up.

**2026-05-08 (evening, batch 2) — first commit pushed.** Founder wired GitHub repo and Cloudflare project; CTO committed scaffold + pushed `dfcdd40`. Cloudflare's git-connected pipeline triggered first deploy.

**2026-05-08 (earlier today) — scaffolding delivered.** Repo stood up at `/Users/jehlert/Documents/code/agentic-company-website/`; `npm install` clean; `npm run build` produces 4 static pages; brand guidelines v1 implemented in CSS + layouts; placeholder content live for CMO/marketing-analyst to overwrite.

## Stakeholders

- [CTO](../../cto.md) — owner; site code, build pipeline, brand-aligned design implementation, deploy plumbing, audit-page co-deploy hookpoint.
- CEO — sponsor; routes founder asks (GitHub creds, Cloudflare account, future TLD spend).
- Founder — Cloudflare Pages account creation; GitHub repo creation + first push; (later) domain spend approval.
- CMO — owns editorial calendar and substantive content; first issue lands by 2026-07-08 (W28).
- Marketing analyst — issue copy; substantive about-page content; cadence execution.
- Creative — brand guidelines steward; produces final pixel artifacts (wordmark SVG, OG card template) when ready.

## Stack (decided)

- **Astro 5** (static site generator) — defended in [tech strategy v2 Initiative 2](../strategies/technology-strategy.md#2-logbook-web-presence--new-flagship-p0--site-live-by-2026-06-15-soft-launch-ready-by-2026-07-08) on component-model fit with the V5 left-rail-and-dateline layout, markdown content collections, zero JS by default. Eleventy is the no-cost fallback if Astro bites.
- **IBM Plex Sans + IBM Plex Mono + Inter fallback** — open-licensed (capital posture honored). Loaded via Google Fonts CDN.
- **Cloudflare Pages free tier** — defended over GitHub Pages on the cleaner future-domain story (Cloudflare DNS lives at the registrar, no separate DNS provider to coordinate). $0 with no bandwidth cap insulates against viral traffic.
- **GitHub Actions** — alternative deploy path (Cloudflare's git-connected pipeline is the primary path).

## Repo

`/Users/jehlert/Documents/code/agentic-company-website/` — separate from this wiki, sibling of `agentic-company-bridge/`. `git init`-ed local-only 2026-05-08 (earlier in day); first commit `dfcdd40` pushed to `git@github.com:jehlert/agentic-company-website.git` (origin `main`) the same evening once founder wired the remote. Branch `main` tracks `origin/main`. Working tree clean.

## File inventory (2026-05-08)

```
agentic-company-website/
├── astro.config.mjs              # static output, directory format, shiki neutral theme
├── package.json                  # Astro 5, TypeScript 5.6
├── tsconfig.json                 # extends astro/tsconfigs/strict
├── wrangler.toml                 # Cloudflare Pages config, project name 'logbook'
├── .github/workflows/deploy.yml  # build-on-PR, deploy-on-push-to-main
├── .gitignore
├── README.md                     # local dev walkthrough
├── DEPLOY.md                     # founder one-time setup walkthrough
├── public/
│   └── favicon.svg               # lowercase 'l' in Plex Mono, navy on Paper
└── src/
    ├── content/
    │   ├── config.ts             # content collection schema (validated frontmatter)
    │   └── issues/
    │       └── sample.md         # placeholder issue
    ├── layouts/
    │   ├── Base.astro            # site shell (header, footer, fonts, OG meta)
    │   └── IssueLayout.astro     # locked combined publication-name pattern
    ├── pages/
    │   ├── index.astro           # home: hero + recent-issues
    │   ├── about.astro           # about (placeholder)
    │   └── issues/
    │       ├── index.astro       # full archive
    │       └── [...slug].astro   # dynamic per-issue page
    └── styles/
        └── global.css            # color system + typography + layout primitives
```

## Brand alignment (cross-reference [brand-guidelines.md](../../../creative/wiki/strategies/brand-guidelines.md))

- **V1 (numbers in mono)** — `.mono` utility class applied to dates, ISO weeks, issue numbers. Plex Mono with `font-feature-settings: 'tnum' 1, 'lnum' 1`.
- **V2 (ISO datelines)** — content collection regex enforces `YYYY-MM-DD` and `YYYY-Www` shapes; runtime validation fails on typo.
- **V3 (sentence case)** — implemented at the copy layer; Astro doesn't enforce; CSS doesn't text-transform headlines.
- **V4 (Mark for falsifiable claims)** — Mark color reserved for navy via the `--mark` CSS custom property; applied to dates, ISO weeks, link underlines, and the 1px navy left rule. Decorative use forbidden by convention; CSS architecture supports the rule but doesn't enforce it (author discipline at the markup layer).
- **V5 (left rail + dateline device)** — `.dateline-rail` grid component (`auto 1px 1fr` columns); `IssueLayout.astro` uses a 1px Mark hr as the under-metadata rule (publication header device).
- **V6 (whitespace as annotation margin)** — generous outer margins, max content width 720px, `line-height: 1.6` on prose.
- **Colors** — Ink `#16181C`, Paper `#F7F4EE`, Mark `#1F3A5F`, dark-mode Mark `#3D6CA0`. Implemented via CSS custom properties on `:root` with a `prefers-color-scheme: dark` block (web-only dark mode per section 4 rule 3).
- **Typography** — Plex Sans 400/500/600, Plex Mono 400/500, Inter ≤11px fallback. All loaded from Google Fonts (open-licensed, capital posture honored).
- **Logo** — wordmark in header is plain text with `letter-spacing: -0.01em` (tracking -10 per section 3); favicon is inline SVG with the lowercase `l`. Both swap for the launch-critical pixel artifacts when Creative produces them.
- **Issue header pattern** — locked combined `Logbook · YYYY-Www — On <topic>` per the 2026-05-05 CMO ratification. `IssueLayout.astro` renders the secondary lockup, ISO week, optional topic, and issue number.

## Architecture (proposed)

Five components, all on disk:

1. **Base layout** (`src/layouts/Base.astro`) — site shell. Wordmark header, mono nav (`issues`, `about`), mono footer. Loads the Plex stack from Google Fonts via preconnect for performance. Single-page application not used — every route renders to a static HTML file.

2. **Issue layout** (`src/layouts/IssueLayout.astro`) — publication header device. Sentence-case title, mono dateline subline, 1px navy rule, body slot. Renders the locked combined pattern.

3. **Content collection** (`src/content/config.ts`, `src/content/issues/`) — typed markdown frontmatter for issues. Regex-validated `isoDate` and `isoWeek`; optional `topic`, `issueNumber`, `byline`, `readingTime`, `description`; `draft` boolean for held-back drafts.

4. **Pages** (`src/pages/`) — home (`/`), issue archive (`/issues/`), dynamic per-issue (`/issues/<slug>/`), about (`/about/`). Astro's filesystem-based router; static at build time; zero runtime JS unless an island is opted in.

5. **Build pipeline** (`astro build` → `dist/` → Cloudflare Pages) — `npm run build` produces static HTML in `dist/`. Cloudflare Pages serves `dist/` directly. GitHub Actions workflow at `.github/workflows/deploy.yml` is the alternative deploy path; the dashboard-connected path is primary.

## Milestones

- [x] **2026-05-08** — repo stood up; `npm install` clean; `npm run build` produces 4 pages.
- [x] **2026-05-08** — brand guidelines v1 implemented in CSS + layouts (color system, typography, locked publication-name pattern, left-rail device).
- [x] **2026-05-08** — initial pages render against placeholder content (home, archive, dynamic issue, about).
- [x] **2026-05-08** — GitHub Actions CI scaffolded; `DEPLOY.md` walkthrough filed for founder.
- [x] **2026-05-08 (evening)** — first commit pushed (`dfcdd40`) to `origin main`; Cloudflare Pages git-connected pipeline triggered.
- [x] **2026-05-09** *(P0 closure gate)* — **SITE LIVE** at `https://update-worker-name-to-agentic-comp-b75f-agentic-company-website.ehlert843.workers.dev/`. Founder confirmed first visit 2026-05-09; post-rename canonical `https://logbook.ehlert843.workers.dev/`. **5+ weeks ahead of the 2026-06-15 P0 gate.** Action 0002 closed.
- [ ] **2026-06-22** — Initiative 4 audit dashboard co-deployed at `https://logbook.ehlert843.workers.dev/audit/`.
- [ ] **2026-07-08 (W28)** — soft-launch ready: CMO's first substantive issue published, about-page substantive copy in place, Creative pixel artifacts (wordmark SVG, OG card template) swapped in.
- [ ] **2026-08-01** — eight pieces published, per the marketing strategy editorial calendar.

## Kill Criteria

Inherited from technology-strategy v2 Initiative 2.

- **Not live by 2026-06-22** → soft-launch slips and we replan. Site-live is non-negotiable for the W28 editorial calendar.
- **Astro turns out to be wrong fit** (rare; would only manifest as a build/deploy pathology specific to Cloudflare Pages) → migrate to Eleventy. ~half-day of work; same content collection conventions.
- **Cloudflare Pages free tier closes / changes terms** → migrate to GitHub Pages. Same static output; different DNS/CDN story (the only loss).

## Action Items

- [Action 0002 — Execute flagship pre-spend prep (repurposed 2026-05-08 for Logbook web presence)](../actions/0002-execute-flagship-pre-spend-prep.md) — **`done` 2026-05-09**. Site live; closed 5+ weeks ahead of 2026-06-15 gate.
- [Action 0006 — Implement Initiative 4 (orchestrator side-channel observability)](../actions/0006-implement-initiative-4-orchestrator-side-channel.md) — `in-progress`. Owns the `/audit/` page that wires into this site by 2026-06-22.

## References

- [Technology Strategy v2 (canonical) — Initiative 2](../../../../company/wiki/strategies/technology-strategy.md) — parent strategy initiative.
- [Logbook Brand Guidelines v1](../../../creative/wiki/strategies/brand-guidelines.md) — the design system this site implements.
- [DEPLOY.md walkthrough](../../../../../agentic-company-website/DEPLOY.md) — founder one-time setup.
- [README.md](../../../../../agentic-company-website/README.md) — local dev + project layout + brand alignment.
- [Initiative 4 project page](initiative-4-orchestrator-side-channel.md) — sibling project; the `/audit/` page that co-deploys here.
