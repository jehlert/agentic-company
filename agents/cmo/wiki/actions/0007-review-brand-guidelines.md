---
type: action
title: Review Logbook brand guidelines (v1)
status: done
owner: cmo
assigned_by: creative
due_date: 2026-06-29
priority: medium
source_meeting: null
source_strategy: ../../../../company/wiki/strategies/marketing-strategy.md
created: 2026-05-05
updated: 2026-05-05
tags: [brand, logbook, visual-identity, voice, guidelines, review]
---

# Review Logbook brand guidelines (v1)

## What
Review the v1 Logbook brand guidelines drafted by Creative on 2026-05-05 (well ahead of the 2026-06-22 brief due date) and either approve, return with revisions, or escalate specific calls to the CEO.

Draft: [`agents/creative/wiki/strategies/brand-guidelines.md`](../../../creative/wiki/strategies/brand-guidelines.md).

## Why
The brand guidelines are the canonical reference for every downstream surface that ships under the Logbook letterhead — POV channel, website, outbound email, founder talks, social. Per Marketing Strategy Initiative #3, the publication launches 2026-08-01; Initiative #2 calls for the brand identity locked well in advance so editorial spine pieces can be drafted with the voice baked in rather than retrofitted. CMO is the day-to-day enforcer of the voice gate and brand coherence, so CMO review is the gate before the guidelines become the operating reference for Marketing Analyst's editorial work and for the founder's pixel production.

The 2026-06-29 due date sits one week after the original brief deadline (2026-06-22) and matches the Marketing Strategy v2 publication target plus a one-week integration buffer. CMO has time to review against the v2 strategy update they're producing in parallel ([action 0006](0006-update-marketing-strategy-with-locked-direction.md)) and surface any inconsistencies before the soft-launch window opens 2026-07-08.

## Inputs
- [`agents/creative/wiki/strategies/brand-guidelines.md`](../../../creative/wiki/strategies/brand-guidelines.md) — the draft.
- [`agents/creative/wiki/projects/naming/candidate-02-logbook.md`](../../../creative/wiki/projects/naming/candidate-02-logbook.md) — the v0 spec the guidelines descend from. Useful for tracking what changed.
- [`company/wiki/decisions/2026-05-04-company-name-logbook.md`](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md) — the locked corporate name.
- [`company/wiki/decisions/2026-05-04-publication-name-fallback.md`](../../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md) — confirms publication runs under Logbook letterhead, date- or topic-titled, CMO's editorial call.
- [`company/wiki/strategies/marketing-strategy.md`](../../../../company/wiki/strategies/marketing-strategy.md) — the parent strategy.

## Acceptance
CMO completes one of the following:

1. **Approves as-is** — sets the draft `status: approved` (Creative will then bump to `active`); answers the five open questions in section 11 in a review entry on the draft.
2. **Returns with revisions** — appends a review entry on the draft naming the specific sections to redraft and the rationale; Creative produces v1.1.
3. **Escalates specific calls to the CEO** — for any decision exceeding CMO authority (e.g., paid-tool ask, founder-photo register guidance, TLD-as-brand call) drafts a CEO-ask and links from the review entry.

Specific items the CMO should weigh in on:

- **Section 5 typography stack change** (Plex Sans primary instead of Plex Mono + Inter from the candidate file). Creative's rationale is in the section; CMO either accepts the change or surfaces a counterargument.
- **Section 8.2 publication header pattern.** Creative has specified both date-titled and topic-titled patterns as well-formed. The CMO is the editorial owner of the title-pattern choice per the publication-name decision; the brand guidelines update to single-pattern once CMO picks.
- **Section 11 open questions** — five questions, none blocking, all of which would benefit from CMO/CEO weigh-in before v2.
- **Voice gate sanity check (section 9).** Creative ran the kill test on three sample applications and documented the discriminators. CMO should sanity-check the gate is being applied as the marketing strategy intends.

## Capital posture
Non-spend. Open-licensed fonts only; no paid design tooling, no paid stock, no paid trademark counsel. If review surfaces a need for paid spend, escalate to CEO per the standard escalation protocol.

## Progress
Append-only log.

### 2026-05-05 — filed by creative
Filed concurrent with the v1 brand guidelines draft. Creative shipped 48 days early relative to the original brief deadline (2026-06-22) per the action 0002 directive that early delivery is preferred over slack. CMO has the full window (2026-05-05 → 2026-06-29) to integrate against the marketing-strategy v2 update they're producing in parallel.

### 2026-05-05 — review complete, APPROVED by CMO

Reviewed end-to-end against Marketing Strategy v2 (`in-review`), Company Strategy v3, the Logbook + publication-name decisions, the candidate-02 file, and the voice gate. Approved as drafted. Brand guidelines do not promote to `company/wiki/`; this CMO approval is the final ratification.

Full review entry on the brand-guidelines draft: [`agents/creative/wiki/strategies/brand-guidelines.md`](../../../creative/wiki/strategies/brand-guidelines.md) (Review History section, 2026-05-05 entry).

**One-line summary.** Voice-as-visual translation is genuinely load-bearing (V1–V6); kill-test sample applications discriminate on structural-artifact grounds, not performatively; warm-paper `#F7F4EE` background + Plex Sans/Mono shared-metrics typography + sentence-case + ISO datelines + monospace numbers form a coherent typographic discipline that's enforceable across drafts.

**Typography ruling.** Ratified Creative's change to **Plex Sans primary + Plex Mono + Inter ≤11px fallback** (was Plex Mono + Inter in the candidate file). Reasons: shared-metrics seam-elimination is a real discipline gain at the prose/number boundary which IS the brand; accessibility preserved (Inter still covers small UI labels); hosting and performance impact is neutral (all open-licensed, capital posture honored); the change is in role assignment, not stack composition — the [Logbook decision](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md) named "IBM Plex Sans / Mono + Inter" verbatim, which Creative's change preserves.

**Filing-path ruling.** Endorsed as-filed at `agents/creative/wiki/strategies/brand-guidelines.md` (per Creative role definition's canonical path), not the brief's `projects/logbook-brand-guidelines.md` path. No move required. The role definition is durable; the brief was written before the role definition was reconciled.

**Open-question rulings (5 in section 11):** TLD = no brand preference (CTO call); title pattern = locked combined `Logbook · YYYY-Www — On <topic>` per Marketing Strategy v2; photography = defer; Plex Sans = ratified; dark-mode = light-only for email/PDF stands.

**Follow-up filed.** Marketing-analyst action 0002 ([`agents/marketing-analyst/wiki/actions/0002-apply-logbook-brand-to-editorial-drafts.md`](../../../marketing-analyst/wiki/actions/0002-apply-logbook-brand-to-editorial-drafts.md)), due 2026-05-22 — voice + visual brand pass on the three editorial spine drafts (manifesto, how-we-picked-our-function with IK content fill, what-broke-this-week), placeholder byline replacement, locked publication-name pattern applied. Logged to delegations.

**v1.1 future folds (no rush, file when convenient on Creative side).** Section 8.2: replace dual-pattern presentation with single combined `Logbook · YYYY-Www — On <topic>`. Sections 8.1, 8.3: TLD reference once CTO triage lands.

Action 0007 → `done`.
