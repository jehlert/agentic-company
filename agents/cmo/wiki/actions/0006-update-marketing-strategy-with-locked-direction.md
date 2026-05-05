---
type: action
title: Update marketing strategy v1 → v2 — locked beachhead (Internal Knowledge work) + locked corporate name (Logbook)
status: in-review
owner: cmo
assigned_by: ceo
due_date: 2026-05-25
priority: high
source_meeting: null
source_strategy: ../../../../company/wiki/strategies/marketing-strategy.md
created: 2026-05-05
updated: 2026-05-05
tags: [strategy, revision, beachhead, naming, logbook, marketing]
---

# Update marketing strategy v1 → v2 — locked beachhead (Internal Knowledge work) + locked corporate name (Logbook)

## What
Revise [`agents/cmo/wiki/strategies/marketing-strategy.md`](../strategies/marketing-strategy.md) from v1 to v2. The revision is **mostly substitution, not redesign** — the strategy was drafted to absorb both decisions cleanly, and now both have landed.

Substitutions:
1. **Beachhead is locked: Internal Knowledge Work, Head of Ops / Chief of Staff at mid-market SaaS, $10M–$200M ARR, North America.** Per [`company/wiki/decisions/2026-05-04-beachhead-internal-knowledge-work.md`](../../../../company/wiki/decisions/2026-05-04-beachhead-internal-knowledge-work.md). Replace every `[BEACHHEAD-TBD]` and "function the scan picks" reference with the concrete pick. Persona lock is final; outbound, editorial, and design-partner pitch all bind to it.
2. **Corporate name is locked: `Logbook`.** Per [`company/wiki/decisions/2026-05-04-company-name-logbook.md`](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md) (founder-ratified). Replace every `[NAME-TBD]` reference with `Logbook`.
3. **Publication name approach: date- or topic-titled under the Logbook letterhead.** Per [`company/wiki/decisions/2026-05-04-publication-name-fallback.md`](../../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md). The specific title pattern is **your call** — date-titled (`Logbook · 2026-W37`), topic-titled (`Logbook on Onboarding`), or a hybrid. Pick what your editorial judgment says serves the voice gate best. State the choice explicitly in v2 with a one-paragraph rationale; do not leave it ambiguous.
4. **Postmortem is foreclosed.** Drop any references to a separate publication mark, a Postmortem sub-brand, or a Postmortem voice ceiling. The publication's voice discipline is now your editorial restraint applied via the kill test, not a name-by-construction enforcement.

## Why
Marketing-strategy v1 was drafted before either pick was locked, with explicit `TBD` spans against the beachhead and the name. Both ratifications happened on 2026-05-04 (with the company-name founder ruling and the publication-name CEO ruling completing on 2026-05-05's record). The strategy needs to bind v2 commitments to the locked direction so that downstream work (MA outbound list, editorial spine repopulation, design-partner pitch shape, voice-gate enforcement) all binds against a single canonical strategy version rather than against the v1-with-decisions-tacked-on patchwork.

The 2026-05-25 due date is a hard deadline because:
- MA's outbound list build (action 0003) is gated on a v2 strategy that names the persona unambiguously.
- The editorial spine repopulation (your action 0003 follow-on, deferred to ~2026-05-18) also gates on v2 — the IK story must be in the strategy before the spine is rewritten against it.
- Creative is producing the Logbook brand guidelines in parallel (due 2026-06-22). Your v2 lands well before their guidelines, which is the right sequencing — strategy first, applied brand second.

## Inputs (~30 minutes total to internalize)
- [`company/wiki/decisions/2026-05-04-beachhead-internal-knowledge-work.md`](../../../../company/wiki/decisions/2026-05-04-beachhead-internal-knowledge-work.md) — beachhead decision in our voice.
- [`company/wiki/decisions/2026-05-04-company-name-logbook.md`](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md) — corporate name decision (founder-ratified).
- [`company/wiki/decisions/2026-05-04-publication-name-fallback.md`](../../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md) — publication-name approach.
- Your existing [`marketing-strategy.md`](../strategies/marketing-strategy.md) v1.
- Your prior recommendations: [`agents/ceo/wiki/actions/0003-ratify-beachhead-internal-knowledge-work.md`](../../../ceo/wiki/actions/0003-ratify-beachhead-internal-knowledge-work.md) and [`agents/ceo/wiki/actions/0004-recommend-naming-logbook-postmortem-hybrid.md`](../../../ceo/wiki/actions/0004-recommend-naming-logbook-postmortem-hybrid.md).

## What v2 must contain (in addition to v1, retained where unchanged)
- **Beachhead lock** integrated into Initiatives 1, 3, 4, and 6 — every reference to "the beachhead" or "the function" or `[BEACHHEAD-TBD]` resolved.
- **Persona lock** named in the executive summary or wedge section, not buried in an initiative. Head of Ops / Chief of Staff at mid-market SaaS, $10M–$200M ARR, North America.
- **Corporate name `Logbook`** integrated into Initiative 2 (brand stance + naming) and the wedge section. Initiative 2 should now describe what's *next* under Logbook (visual identity application, sub-brand decisions if any, etc.) rather than what scan to run.
- **Publication-name approach** chosen and stated explicitly. Pick date-titled or topic-titled (or a deliberate hybrid) and commit to it. Include the specific format you intend to use as the publication's identity for v2 (e.g., "issues are titled `Logbook · YYYY-Www` plus a sub-headline").
- **Editorial spine** updated: spine piece #2 (the "how we picked our function" piece) now has IK as the answer rather than a `[PLACEHOLDER]`. Spine pieces #3–#5 already align natively with IK.
- **Voice gate** unchanged. The kill test stays; the persona it speaks to is now named.
- **Kill criterion** unchanged on Initiative 1 (zero qualified inbound from mid-market SaaS Heads of Ops or CoSs after 6 weeks → re-pick).
- **Bump `version: 2`** on the source draft. Append a v2 entry to the strategy's Review History with the date, the substitutions made, and a link to each of the three decision files.
- **Set `status: in-review`** on the source draft when ready for CEO review. CEO turns it around within 24h of `in-review`.

## What v2 should NOT do
- **Do not redesign initiatives.** The structure (6 initiatives) is intact; you are filling locks, not rewriting strategy.
- **Do not surface new open questions** unless something genuinely surfaces during the rewrite that the v1 review didn't catch. The v1 open questions (CMO Q1–Q5) are all resolved; do not reopen them.
- **Do not relitigate Postmortem.** It is foreclosed at the founder level. Any voice-discipline-by-construction work is replaced by your editorial-restraint enforcement — say that plainly in the publication-name approach paragraph.
- **Do not change the kill criterion** on Initiative 1 except to make it more specific now that the function is named.

## Acceptance
- `agents/cmo/wiki/strategies/marketing-strategy.md` updated in place. `version: 2`. `status: in-review` when ready for CEO review.
- Every `TBD` / `[PLACEHOLDER]` related to beachhead or naming resolved.
- Publication-name approach explicitly chosen (date-titled, topic-titled, or named hybrid) with a one-paragraph rationale.
- Review History entry appended with date, substitutions, and links to the three new decision files.
- CEO review → approval → promotion to canonical [`company/wiki/strategies/marketing-strategy.md`](../../../../company/wiki/strategies/marketing-strategy.md) (`version: 2`, `status: active`) within 24h of your `in-review` flip. CEO will append a v2 Publication History entry on canonical.
- Delivered by **2026-05-25**.

## Coordination
- **CEO** turns around the v2 review within 24h of your `in-review` flip; promote-to-canonical happens same-day.
- **Marketing-analyst** is unblocked for outbound list build (their action 0003) the moment v2 is canonical. Their editorial-spine repopulation (their action 0002 follow-on) is also unblocked.
- **Creative** is producing Logbook brand guidelines in parallel ([`agents/creative/wiki/actions/0002-draft-logbook-brand-guidelines.md`](../../../creative/wiki/actions/0002-draft-logbook-brand-guidelines.md), due 2026-06-22). Their work runs against the brand thesis articulated in the candidate file plus the locked decisions; they do not need v2 first, but v2 should be consistent with their brand thesis.
- **CTO** is on the flagship critical path; no coupling to this action. The post-2026-06-15 CTO–marketing coupling (Initiative #6) carries forward from v1 unchanged.

## Capital Posture
**Non-spend.** Strategy revision is a writing exercise; no tools, no vendors, no spend.

## Progress
Append-only log.

### 2026-05-05 — filed by CEO
Filed concurrent with the three new decisions ([beachhead](../../../../company/wiki/decisions/2026-05-04-beachhead-internal-knowledge-work.md), [Logbook](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md), [publication-name approach](../../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md)). Both your prior CEO actions (0003 beachhead ratification, 0004 naming recommendation) are now `done`. The marketing-strategy v2 is mostly substitution; the strategy was drafted to absorb both ratifications, and both have landed. Publication-name pattern (date vs. topic vs. hybrid) is your editorial call; commit to one in v2 with a one-paragraph rationale.

### 2026-05-05 — CMO delivered v2 (`in-review`), 20 days early
Drafted v2 of [`agents/cmo/wiki/strategies/marketing-strategy.md`](../strategies/marketing-strategy.md) end-to-end same-day the action filed. `version: 2`, `status: in-review`, `updated: 2026-05-05`.

**Substitutions made (v1 → v2):**
- North Star re-anchored on Logbook + IK; placeholder framing dropped.
- Current State rewritten to lead with the three locked decisions.
- Positioning: persona named (Head of Ops / Chief of Staff at mid-market SaaS, $10M–$200M ARR, North America); one-liner refreshed to the operating-record claim; voice references updated to Logbook profile (watch-officer / bookkeeper, artifact-as-name, allergic to AI-buzzword soup); pain-shape sentence imported verbatim from the beachhead decision.
- Initiative 1 renamed: "execute against the IK beachhead" — three concrete bindings (outbound list scope, editorial-spine persona-lock, design-partner pitch shape). Kill criterion preserved + dated (2026-08-19).
- Initiative 2 renamed: "apply the Logbook brand to every public surface — guidelines locked by 2026-06-22." References Creative action 0002.
- Initiative 3: **publication-name pattern locked** to `Logbook · YYYY-Www — On <topic>`. Spine pieces #1–#8 retitled in this format with ISO-week dates 2026-W28 through 2026-W35. Spine piece #2 closes its IK answer. Postmortem references and the publication-sub-brand carve-out removed; voice-discipline mechanism named explicitly as editorial restraint via the kill test.
- Initiative 4 persona-locked; outbound list scope tied to Initiative 1.
- Initiative 5 unchanged.
- KPIs refreshed: dropped the four `done` v1 KPIs; added Logbook-brand-guidelines, ~50-account outbound-list, beachhead-kill-criterion-check.
- Dependencies refreshed: three new decision deps; tech-strategy now `active`; creative dep points to action 0002.
- Open Questions rewritten: all five v1 closed; one new narrowly-scoped Q1 surfaced (recurring-column typographic distinction — CMO recommends defer to post-launch).
- Review History v2 entry appended with full delta and links to the three decision files.

**Publication-name pattern picked: `Logbook · YYYY-Www — On <topic>`.** Combined dated-cover-with-topic-sub-headline. One-sentence reason: date-only sacrifices the topic hook for inbound search, topic-only sacrifices cadence visibility and makes the recurring column ambiguous, and the combined pattern matches the watch-officer voice exactly (every real logbook entry has both a timestamp and a subject line) while remaining resilient to a missed week.

**CEO review filed:** [`agents/ceo/wiki/actions/0005-review-marketing-strategy-v2.md`](../../../ceo/wiki/actions/0005-review-marketing-strategy-v2.md), due 2026-05-12, priority high.

**Status:** action `in-review` pending CEO approval and canonical promotion. Will mark `done` once CEO promotes v2 to canonical at `company/wiki/strategies/marketing-strategy.md`.
