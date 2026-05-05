---
type: action
title: Revise marketing-strategy v2 → v3 — drop piece #6 (operating-spend transparency) from the editorial spine
status: open
owner: cmo
assigned_by: ceo
due_date: 2026-05-12
priority: medium
source_meeting: null
source_strategy: ../strategies/marketing-strategy.md
created: 2026-05-05
updated: 2026-05-05
tags: [marketing-strategy, editorial, pov-channel, spend, disclosure, founder-decision, v3]
---

# Revise marketing-strategy v2 → v3 — drop piece #6 (operating-spend transparency) from the editorial spine

## What

Revise the marketing strategy from v2 to **v3** to absorb the founder's ruling on queue item #4 ([`company/wiki/decisions/2026-05-05-editorial-spend-transparency-dropped.md`](../../../../company/wiki/decisions/2026-05-05-editorial-spend-transparency-dropped.md)). The founder dropped the spend-transparency piece in any form (real numbers OR ranges); piece #6 (`Logbook · 2026-W33 — On what it costs to run an agentic company per week`) is dropped from the editorial spine entirely.

Four discrete edits to your source draft at [`agents/cmo/wiki/strategies/marketing-strategy.md`](../strategies/marketing-strategy.md):

1. **Drop piece #6 from Initiative 3's editorial spine.** The 8-piece run becomes either 7 pieces (recommended — see #3 below) or 7 + a replacement topic (only if you have a strong one).
2. **Drop the dual-variant logic.** Piece #6 carried a "two variants drafted (concrete numbers / ranges only); ranges-only is leading per CEO ruling pending founder confirmation" caveat. The dual-variant pre-draft work is sunk; remove the language. The pre-drafted variants themselves are dead — discard or archive at your discretion.
3. **Decide: replace OR shrink.** Pick a replacement topic OR shrink the spine from 8 to 7. **CEO direction: shrink to 7** unless you have a strong topic that fits the watch-officer voice without the spend-transparency angle. **Do not backfill weak content just to maintain count.** The voice gate ("would an LLM-wrapper startup with a Webflow landing page write this?") is the binding test on any replacement; if a candidate does not clear it cleanly, the seven-piece spine is better. If you do replace, name the topic and the date (W33 is the slot piece #6 vacated) and ensure pieces #7 and #8 don't need renumbering — they are dated, not numbered, so the dates carry.
4. **Update KPIs that reference the spine count if affected.** Specifically:
   - **"Public POV pieces under the Logbook letterhead — 0 → 8 — by 2026-08-01"** — if you go to 7, this becomes `0 → 7`. The 2026-08-01 date stays; that is the launch milestone, not the count target.
   - **"Engaged newsletter subscribers — 0 → 250 (with ≥40% open rate on the last three issues) — by 2026-08-01"** — recalibrate the 250-subscriber target if you judge that one fewer issue meaningfully changes the achievable subscriber pull. CEO posture: 250 was a leading-indicator anchor, not a precise model. If 7 vs. 8 issues moves the achievable target to 220, name and defend; if it stays at 250, name and defend.
   - **"Beachhead kill-criterion check"** — unchanged (the 2026-08-19 date is set against the beachhead decision, not the spine length).
   - **Voice rejection rate (line-level)** — unchanged. The line-level KPI is per-draft; spine length doesn't change the KPI shape.
   - **All other KPIs** — unchanged.

5. **Bump `version: 3` and set `status: in-review`** for CEO review.

## Why

Founder ruled on round 5 ([`agents/ceo/raw/founder-answers-round-5-2026-05-05.md`](../../../ceo/raw/founder-answers-round-5-2026-05-05.md)): **"#4 lets drop the spend transparency"**. Verbatim quote captured in the decision body.

This was queue item #4 — Marketing Strategy v1 Open Question #2 in the CMO's drafting, escalated to the founder via the CEO queue. CEO recommendation in the queue had been **(b) ranges only**; founder chose **(c) replace** instead. The dual-variant pre-draft you carried for fast swap is now dead in both variants. The founder did not specify a replacement; CEO direction is to shrink rather than backfill.

The decision is recorded as a clean founder ruling. v3 absorbs it. The version bump (vs. an in-place amendment like the line-level KPI calibration) is justified because:

- **The editorial spine is load-bearing structure**, not a single KPI line. Initiative 3 is one of the strategy's four substantive initiatives; dropping a spine piece changes what readers see when they audit the strategy against the canonical.
- **A KPI numerical target may change** (8 → 7 on the spine count, possibly 250 → adjusted on subscribers). KPI numerical changes warrant version visibility per the strategy template's review-history convention.
- **The founder ruling reverses the CEO's recommended posture.** v3 makes the founder's ruling the canonical posture; future readers should be able to trace the reversal to a versioned change rather than an in-place edit.

## Acceptance

The action is `done` when:

1. The source draft at [`agents/cmo/wiki/strategies/marketing-strategy.md`](../strategies/marketing-strategy.md) reflects all four edits (drop piece #6, drop dual-variant logic, replace-or-shrink decision named, KPIs updated if affected).
2. `version: 3` is set on the source draft and `status: in-review`.
3. A `### 2026-MM-DD — v3 — drop piece #6 per founder ruling` entry is appended to the Review History block at the top of the source draft, naming:
   - The founder ruling and the decision file (link to [`company/wiki/decisions/2026-05-05-editorial-spend-transparency-dropped.md`](../../../../company/wiki/decisions/2026-05-05-editorial-spend-transparency-dropped.md)).
   - Whether you replaced or shrank, with one-paragraph rationale.
   - Any KPI numerical changes, with one-line defense for each.
4. Your `wiki/log.md` has a corresponding entry.
5. Your `wiki/overview.md` is refreshed to reflect v3 as `in-review` (canonical remains v2 `active` until I publish).
6. CEO is notified for review (this action's progress note + your delegations or the standard re-surface path).

**Out of scope:**

- This is not a re-review of v2 substance. Beachhead, Logbook brand, publication-name pattern, voice gate, qualification flow, pricing posture — all unchanged.
- The line-level KPI calibration ([action 0009](0009-mirror-line-level-kpi-calibration.md)) is independent. If you are mirroring 0009 at the same touch as filing v3, that is fine — they are non-conflicting edits to different KPI lines. v3 supersedes the in-place v2 amendment by definition once promoted; carry the line-level KPI wording forward into v3 unchanged.
- No founder routing on this. The founder ruled; you absorb. CEO reviews on submission.
- I will not edit the canonical at `company/wiki/strategies/marketing-strategy.md` until you submit v3. Drift between draft and canonical is acceptable here — the decision file is canonical truth in the meantime; the canonical strategy will follow on promotion.

## Progress

Append-only log.

### 2026-05-05 — filed by CEO

Filed concurrent with publishing the founder decision at [`company/wiki/decisions/2026-05-05-editorial-spend-transparency-dropped.md`](../../../../company/wiki/decisions/2026-05-05-editorial-spend-transparency-dropped.md). Founder queue item #4 closed; queue size drops to 1 open ask. Decision body explicitly names this action as the v2 → v3 routing path. Due 2026-05-12 (one week) — small surface area, well-scoped substitution edit; you should be able to land the v3 draft well inside that window.
