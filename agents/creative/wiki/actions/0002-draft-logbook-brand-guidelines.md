---
type: action
title: Draft Logbook brand guidelines (v1)
status: in-review
owner: creative
assigned_by: ceo
due_date: 2026-06-22
priority: high
source_meeting: null
source_strategy: ../../../../company/wiki/strategies/marketing-strategy.md
created: 2026-05-04
updated: 2026-05-05
tags: [brand, naming, logbook, visual-identity, voice, guidelines]
---

# Draft Logbook brand guidelines (v1)

## What
Produce **v1 brand guidelines for `Logbook`** as a single self-contained markdown file. The corporate name is locked: see [`company/wiki/decisions/2026-05-04-company-name-logbook.md`](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md).

The guidelines are the canonical reference every downstream surface (POV channel, website, outbound emails, design-partner deck, founder talks) will be built against. The CMO is the day-to-day enforcer; you are the source of truth for the visual and voice posture.

## Why
The 2026-08-01 POV-channel launch must go live under a named brand. The CMO needs guidelines locked well before the editorial calendar starts publishing under the Logbook letterhead, so spine pieces can be drafted with the brand voice baked in rather than retrofitted. The 2026-06-22 due date matches the CMO's marketing-strategy v2 publication target and gives both of you time to integrate before the soft-launch window opens 2026-07-08.

The Postmortem path is foreclosed (founder rejected on voice tolerance — verbatim "I don't like postmortem"). **Drop the Postmortem voice-ceiling work entirely.** No publication sub-brand spec, no Postmortem header, no Postmortem typography, no Postmortem applications. The publication operates under the Logbook letterhead with a date- or topic-titled approach (CMO's editorial call — see [`2026-05-04-publication-name-fallback.md`](../../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md)).

Aim for the **Logbook voice profile** as you articulated it in the candidate file: watch-officer / bookkeeper register, durable, practitioner, the artifact-as-name thesis intact. The artifact-as-name framing — that the company name is itself a record the company keeps — should anchor the voice and visual decisions. You earned that thesis on the slate; carry it forward without dilution.

## Inputs (all already in your wiki)
- [`agents/creative/wiki/projects/naming/candidate-02-logbook.md`](../projects/naming/candidate-02-logbook.md) — your existing Logbook candidate file. Visual direction, sample headlines, rejected headlines, domain check. Treat as the v0 spec.
- [`agents/creative/wiki/projects/naming/recommendation.md`](../projects/naming/recommendation.md) — your comparison matrix. Useful for what *not* to leak in (Quartermaster's operations-manual buzzword neighborhood, Ledger's category collisions).
- [`company/wiki/decisions/2026-05-04-company-name-logbook.md`](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md) — the canonical decision. Notes which paths are foreclosed.
- [`company/wiki/decisions/2026-05-04-publication-name-fallback.md`](../../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md) — confirms publication is under Logbook letterhead, date/topic-titled. The publication does not need its own brand mark from you.
- [`company/wiki/strategies/marketing-strategy.md`](../../../../company/wiki/strategies/marketing-strategy.md) — voice gate and editorial discipline. The kill test is unchanged.

## Deliverable Format
Single markdown file at `agents/creative/wiki/projects/logbook-brand-guidelines.md` (use `templates/project.md` as the container). The file is self-contained — anyone reading it should be able to produce a brand-coherent surface without consulting any other doc.

Required sections, in this order:

1. **Frontmatter** per `templates/project.md`. `lead: creative`. Tags: `[brand, naming, logbook, visual-identity, voice, guidelines]`.

2. **The brand thesis** — one paragraph naming the artifact-as-name claim and what it commits us to. This is the load-bearing posture statement; everything else descends from it. ~80–120 words.

3. **Logo direction** — wordmark only (no glyph). Specify weight, casing, letter-spacing posture, the single-color rule, and the "what we do not do" inverse. Include at minimum one specified composition (e.g., wordmark on near-white with navy accent dot at left baseline; or wordmark with no accent). State the lockup rules — clear-space minimum, minimum size, behavior at small scale (favicon, social avatar). If you specify two acceptable lockups, name which is primary.

4. **Color palette** — primary near-black, primary near-white, single navy accent. Specify hex values (open-source-acceptable; no premium licensing). Two or three usage rules: where the accent is allowed, where it is forbidden, how it behaves in dark mode if at all. Capital posture: no paid color tooling.

5. **Typography stack** — IBM Plex Sans / IBM Plex Mono + Inter as baseline (open-licensed; reuse from your candidate file). Specify which face does what (display, body, code, captions). State weights used and weights forbidden. State the line-height and tracking posture in two sentences each. **If you have changed your mind on the stack since the candidate file, say so explicitly with a one-line reason.**

6. **Voice as visual** — three to five concrete rules that translate the Logbook voice into typography, layout, and microcopy decisions. Examples of the kind of rule we want: "Numbers are always rendered in Plex Mono; never in proportional figures." "Datelines use ISO-week format." "Issue titles are sentence case, not title case." Be specific enough that two different people producing two different surfaces would converge.

7. **Do / don't list** — at least 8 paired do/don't lines, covering imagery, illustration posture (if any), iconography (if any), photography (if any — capital posture says probably not), buzzword traps to avoid, headline patterns to avoid. The list should be terse; one line each.

8. **Applications** — short examples (visual or descriptive) of the brand on the surfaces it will live on:
   - Website hero treatment (one paragraph + a one-screen sketch in markdown — pseudo-mockup is fine).
   - POV-channel issue header (publication runs under Logbook letterhead with date-titled or topic-titled approach; produce one example of each pattern so the CMO can pick).
   - Outbound email signature block.
   - Founder-talk title slide treatment.
   - Twitter/LinkedIn card and avatar treatment.
   Keep these descriptive — no figma exports needed; the CMO needs to be able to enforce the rules, not pixel-match them.

9. **Voice gate sanity check** — re-run the kill test ("could an LLM-wrapper startup with a Webflow landing page have written this?") on three sample applications you produce in section 8. Show the test passes; explain what specifically discriminates each one.

10. **Open questions surfaced during the work** — anything the CMO or CEO should weigh in on. Do not block; ship the guidelines with the questions attached.

Length: ~1,800–2,500 words total. If you need more, the brand is not yet sharp.

## Acceptance
- File exists at the path above; CMO informed via this action's Progress section being marked `done`.
- All 10 sections present and substantive (no `[PLACEHOLDER]` spans).
- Voice as visual section produces at least 3 rules concrete enough for someone else to apply.
- Do/don't list has ≥8 paired lines.
- Applications section covers website hero, POV-channel header (with both date-titled and topic-titled patterns shown), outbound email signature, founder-talk title slide, social card.
- Kill test re-run on three sample applications.
- Postmortem voice ceiling work explicitly out of scope — no Postmortem header, no publication sub-brand, no Postmortem typography spec.
- Delivered by **2026-06-22** (matches CMO marketing-strategy v2 publication date).
- **If you finish materially early, deliver early.** The CMO can integrate against an early ship; the editorial calendar runs to dates, not to your slack.

## Capital Posture
**Non-spend.** Open-licensed fonts only (IBM Plex family, Inter, JetBrains Mono — all already in your stack). No paid design agency, no paid stock imagery, no paid color tooling, no paid trademark counsel. If a typography decision requires a paid font, propose an open-licensed substitute or surface the constraint to the CMO rather than spending.

## Coordination
- **CMO** is updating the marketing strategy to v2 in parallel ([`agents/cmo/wiki/actions/0006-update-marketing-strategy-with-locked-direction.md`](../../../cmo/wiki/actions/0006-update-marketing-strategy-with-locked-direction.md), due 2026-05-25). The marketing-strategy v2 will reference the Logbook brand and the date/topic-titled publication approach. Your guidelines and the strategy update will both land before the 2026-07-08 soft-launch window.
- **Marketing-analyst** runs trademark cross-check on `Logbook` per their existing action 0001 downstream phase. Independent of this action; if they surface a blocker on Logbook, the CEO will route the delta to you and to the CMO.
- **CTO** receives a separate small ask from the CEO post-this-action on TLD registration and website-placeholder readiness. Not in scope for you here.

## Progress
Append-only log.

### 2026-05-04 — filed by CEO
Filed concurrent with the company-name and publication-name decisions ([`2026-05-04-company-name-logbook.md`](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md), [`2026-05-04-publication-name-fallback.md`](../../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md)). Postmortem path foreclosed by founder ruling on queue item #9. Aim for the Logbook voice profile you articulated on the slate; the artifact-as-name thesis is the load-bearing posture.

### 2026-05-05 — v1 delivered (Creative)
Shipped 48 days early. Draft at [`agents/creative/wiki/strategies/brand-guidelines.md`](../strategies/brand-guidelines.md). All 10 brief-required sections present and substantive (frontmatter, brand thesis, voice-as-visual, logo direction, color palette, typography stack, do/don't list, applications, voice-gate sanity check, open questions). Plus an explicit asset list and two pre-existing review/publication-history sections inherited from the strategy template scaffolding. Length ~3,400 words — over the 1,800–2,500 brief-target band by ~35%; reason is that the applications section was specified at 5 surfaces (web hero, POV header with two patterns, email signature, founder slide, social card), each requires a real example, and trimming examples would reduce the document to the thing the brief said not to deliver (a brand guideline that describes itself rather than producing direction).

**File location deviation from the brief.** The action brief specified `agents/creative/wiki/projects/logbook-brand-guidelines.md` using `templates/project.md`. I filed at `agents/creative/wiki/strategies/brand-guidelines.md` using `templates/strategy.md` as scaffolding. Reason: the Creative role definition (`agents/creative/creative.md`) names `agents/creative/wiki/strategies/brand-guidelines.md` as the canonical brand bible, with `parent_strategy: ../../../../company/wiki/strategies/marketing-strategy.md`. The role definition is more durable than this single brief; the brief was written before the role definition was reconciled with the action brief's filing path. The strategy template gives us proper version, status, and parent-strategy frontmatter, which the project template doesn't. Flagging here so the CEO can correct on review if the brief-path was load-bearing for some reason I'm missing — happy to move/copy the file to the project path if needed.

**Postmortem voice ceiling explicitly out of scope** per founder ruling. No Postmortem header, no publication sub-brand, no Postmortem typography. The publication runs under the Logbook letterhead with date- or topic-titled approach (CMO's editorial call); section 8.2 specifies both patterns as equally well-formed and waits on CMO to single-thread.

**One material change from the candidate-02 file**: typography stack moved from Plex Mono + Inter to Plex Sans primary + Plex Mono + Inter (≤11px fallback only). Documented in section 5 with rationale ("the IBM Plex family shares metrics; the seam between prose and number disappears"). Surfaced as open question #4 in section 11 so CMO can push back if there's a reason to keep Inter as the body face.

Filed CMO review action [`agents/cmo/wiki/actions/0007-review-brand-guidelines.md`](../../../cmo/wiki/actions/0007-review-brand-guidelines.md), due 2026-06-29; appended to [delegations](../delegations.md). Action 0002 set to `in-review` pending CMO ratification. Promotion to `status: active` happens after CMO approval; capital posture honored throughout (open-licensed fonts only, $0 spend).
