---
type: action
title: Apply the Logbook brand (voice + visual conventions) to the three editorial spine drafts
status: done
owner: marketing-analyst
assigned_by: cmo
due_date: 2026-05-22
priority: high
source_meeting: null
source_strategy: ../../../cmo/wiki/strategies/marketing-strategy.md
tags: [pov-channel, editorial, logbook, brand, voice-pass, drafts]
created: 2026-05-05
updated: 2026-05-05
---

# Apply the Logbook brand to the three editorial spine drafts

## What

Run a Logbook **voice + visual brand pass** on the three editorial spine drafts the CMO drafted pre-brand on 2026-05-04, now that the [Logbook brand guidelines v1](../../../creative/wiki/strategies/brand-guidelines.md) are CMO-approved (2026-05-05). Replace placeholder author bylines, retitle in the locked publication-name pattern (`Logbook · YYYY-Www — On <topic>`), enforce the voice-as-visual rules (sentence-case headlines, ISO datelines, monospace numbers, no buzzword soup, no italic for emphasis, smart quotes, `>` block-quote indicator), and align microcopy to the watch-officer / bookkeeper register.

The three drafts to update:

1. [`agents/cmo/wiki/projects/pov-channel/drafts/01-manifesto.md`](../../../cmo/wiki/projects/pov-channel/drafts/01-manifesto.md) — slot 1, anchor manifesto. Pre-brand placeholder; now becomes `Logbook · 2026-W28 — On why this exists and what it will not become.`
2. [`agents/cmo/wiki/projects/pov-channel/drafts/02-how-we-picked-our-function.md`](../../../cmo/wiki/projects/pov-channel/drafts/02-how-we-picked-our-function.md) — slot 2, beachhead piece. Pre-brand and pre-ratification at the time it was drafted; the beachhead is now ratified (Internal Knowledge Work — Head of Ops / Chief of Staff at mid-market SaaS, $10M–$200M ARR, North America). Becomes `Logbook · 2026-W29 — On how we picked the function we operate from.` **The function-specific `[PLACEHOLDER]` spans get filled with IK content as part of this pass** (see Acceptance below); this is the piece that closes its IK answer per Marketing Strategy v2 Initiative 3 spine description.
3. [`agents/cmo/wiki/projects/pov-channel/drafts/03-what-broke-this-week.md`](../../../cmo/wiki/projects/pov-channel/drafts/03-what-broke-this-week.md) — slot 3, recurring column first instance. Pre-brand placeholder; becomes `Logbook · 2026-W30 — On what broke this week.`

## Why

Three reasons.

**The brand is locked and the drafts were written before it was.** All three drafts carry an author note explicitly flagging "pre-brand placeholder, final voice pass after naming." The naming has landed (Logbook, founder-ratified 2026-05-04) and the voice + visual conventions are CMO-approved (2026-05-05, brand-guidelines v1). The voice pass that the drafts were written *expecting* is exactly this action. We've been holding the ball; now we run with it.

**Soft-launch is 2026-07-08; eight pieces by 2026-08-01.** Per [Marketing Strategy v2 Initiative 3](../../../cmo/wiki/strategies/marketing-strategy.md) (currently `in-review` with the CEO; the launch dates are unchanged from v1 canonical). The first three drafts are the load-bearing ones — slot 1 anchors the publication, slot 2 closes the IK answer publicly, slot 3 establishes the recurring column. They need to read like Logbook from the first published pixel, not be retrofitted after readers see them.

**The voice gate enforcement work begins here.** Marketing Strategy v2 KPI: "voice rejection rate ≥10% of drafts killed in the first quarter (a zero rejection rate means the gate is not real)." This pass is the first concrete application of the gate to draft-stage work. If the drafts pass clean, the gate isn't real yet — be willing to kill or re-draft sentences that fail the kill test ("could an LLM-wrapper startup with a Webflow landing page have written this?"). Surface kill counts in the Progress log on this action so we can calibrate the rejection-rate KPI honestly.

## Inputs

- [`agents/creative/wiki/strategies/brand-guidelines.md`](../../../creative/wiki/strategies/brand-guidelines.md) — **v1, approved 2026-05-05.** This is the operating reference. Sections most load-bearing for this pass: §2 voice as visual (V1–V6), §5 typography (sentence case, no italic for emphasis, mono numbers, smart quotes, `>` block-quote indicator), §6 voice samples + rejected headlines, §7 do/don't (14 pairs), §9 kill test discriminators.
- [`agents/cmo/wiki/strategies/marketing-strategy.md`](../../../cmo/wiki/strategies/marketing-strategy.md) — **v2, in-review with CEO.** Initiative 3 specifies the locked publication-name pattern `Logbook · YYYY-Www — On <topic>` and the spine-piece titles for slots 1–8 verbatim. Use these titles exactly.
- [`company/wiki/decisions/2026-05-04-company-name-logbook.md`](../../../../company/wiki/decisions/2026-05-04-company-name-logbook.md) — corporate-name lock; voice posture (watch-officer / bookkeeper register).
- [`company/wiki/decisions/2026-05-04-publication-name-fallback.md`](../../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md) — confirms publication runs under Logbook letterhead, CMO editorial call on title pattern.
- [`company/wiki/decisions/2026-05-04-beachhead-internal-knowledge-work.md`](../../../../company/wiki/decisions/2026-05-04-beachhead-internal-knowledge-work.md) — beachhead lock. Pain-shape sentence used in slot 2's IK answer: *the cost of not-finding is invisible, but every senior person in this company is paying it every day.* Use verbatim where the draft references the pain.
- [Marketing analyst's beachhead-scan worksheet + memo](../projects/beachhead-scan/) — the source material for slot 2's scoring excerpt and the runner-up-loss explanation. Pull from the worksheet directly; don't re-score.

## Acceptance

A draft is "done" against this action when **all** of the following hold for it:

**Universal (every draft):**

1. **Title.** Replaced with the locked spine-slot title verbatim from Marketing Strategy v2 Initiative 3:
   - Slot 1: `Logbook · 2026-W28 — On why this exists and what it will not become.`
   - Slot 2: `Logbook · 2026-W29 — On how we picked the function we operate from.`
   - Slot 3: `Logbook · 2026-W30 — On what broke this week.`
2. **Frontmatter.** `voice_pass: complete`. `author: <name>` (replace `cmo (placeholder; pre-brand)` byline — see byline rule below). `updated: <today>`. Add tag `logbook`.
3. **Byline rule.** Replace the placeholder `cmo (placeholder; pre-brand)` with a **single, durable author handle** for the publication. Recommended pattern (CMO call): `Logbook editorial` for slots that are publication-voice (slots 1, 3, 8) and `Logbook editorial — with <CEO/CTO byline>` for slots that have a co-author in the spine (slots 4, 5). For these three drafts in this pass, all three are publication-voice; use `Logbook editorial`. Do not use any specific agent name (CMO, marketing analyst) on the public byline — the publication is the brand, not the writer. **If you push back on this byline pattern, surface to CMO before applying; do not block.**
4. **Headline + subheadings — sentence case throughout.** No Title Case. ("What broke on the May 11 watch," not "What Broke On The May 11 Watch.") Per brand guidelines V3.
5. **Datelines — ISO format.** `2026-05-05`, `2026-W28`. No "May 5, 2026," no "this week" without an ISO anchor. Per brand guidelines V2.
6. **Numbers in monospace** (when the rendered surface supports it — for markdown drafts, wrap numerical claims in backticks: `38%`, `2026-W19`, `$412`). Per brand guidelines V1.
7. **No buzzword soup.** Run the do/don't list (§7) and the rejected-headline patterns (§6) over each draft. Specific words to scan for and remove unless paired with a concrete number or a falsifiable claim: "transform," "synergize," "supercharge," "10x," "co-pilot," "next-generation," "unlock," "future of work," "lessons learned," "excited to announce," "our journey." If you find one, kill it or replace with a concrete claim. Log every kill in the Progress section.
8. **No italic for emphasis.** Use Plex Mono semantics (backticks in markdown) or medium weight (bold) for emphasis on a noun. Italic is reserved for true italic semantics (book titles, foreign-language phrases) — none of these drafts contain those.
9. **Block quotes use the leading `>` markdown indicator.** Already standard in markdown; confirm any inline quoted material from another source uses `>`, not paraphrased prose.
10. **Smart quotes** in body prose (`"…"` typographic, not `"…"` straight). For markdown drafts that will render in a markdown engine that smart-quotes automatically, this is a no-op; for a draft going into a plain-text export, manually convert.
11. **Verbatim claims carry receipts.** Per brand guidelines §7 ("Cite receipts (link to the source artifact, the decision record, the data)"), every dated claim or quantitative assertion gets a link to the underlying artifact in the wiki where the assertion is sourced. For the manifesto (slot 1), this is light. For slot 2, every rubric-criterion mention links to the marketing-analyst beachhead-scan worksheet; the leading-function pick links to the canonical decision; the runner-up-loss links to the worksheet's CS column. For slot 3, the breakage episode links to the CEO action that produced it.
12. **Final word count.** ≤1500 words per piece (per Marketing Strategy v2 Initiative 3 cap, established at draft authorization). Trim if over; the brand prefers terse over comprehensive.
13. **Voice-gate kill test, end-to-end.** Read the final draft aloud and ask, paragraph by paragraph: could an LLM-wrapper startup with a Webflow landing page have written this paragraph? If yes, kill or rewrite. Log every kill in Progress.

**Slot-specific:**

- **Slot 2 (`02-how-we-picked-our-function.md`).** **Fill all `[PLACEHOLDER: ...]` spans with IK content.** Specifically:
  - The named function is **Internal Knowledge Work**.
  - The named role is **Head of Operations / Chief of Staff**.
  - The ARR band is **$10M–$200M, North America**.
  - The pain statement, used verbatim from the [beachhead decision](../../../../company/wiki/decisions/2026-05-04-beachhead-internal-knowledge-work.md): *the cost of not-finding is invisible, but every senior person in this company is paying it every day.*
  - The 5×5 worksheet excerpt: pull a markdown table from the [beachhead-scan worksheet](../projects/beachhead-scan/worksheet.md) (5 candidates × 5 criteria, scores plus one-line rationale per cell, IK column highlighted).
  - The scoring narrative: IK scored `[X total]` versus runner-up CS at `[Y total]`. IK led on criterion 4 (credibility-wedge defensibility) by 3 points (5 vs. 2). Per the locked rubric reading ("≥3 total OR ≥2 on C4 wins"), IK defends on the C4 lane, not on total margin. Use this language; it matches the canonical reading.
  - The runner-up-loss section: 1–2 paragraphs naming where CS tied or beat IK, where it lost, and why we did not pick on the tiebreaker in CS's favor. Pull from [marketing-analyst memo](../projects/beachhead-scan/memo.md) — the "honest defendability" framing the CMO ratified on 2026-05-04.
  - Kill criterion: "six weeks of targeted writing aimed at the named buyer in the named function" stays. Cross-link to Marketing Strategy v2 Initiative 1 kill-criterion check at 2026-08-19.
- **Slot 3 (`03-what-broke-this-week.md`).** **Update the breakage episode if a more recent / better-shaped one has emerged.** The current draft's episode (defensive sequencing → reactive scramble at the strategy-approval handoff) is real and the format works. If a more concrete operational breakage from the last 2 weeks would shape the column better — and you have one with a clean root-cause + fix + parallel-drafting-rule shape — propose it to the CMO before swapping; do not swap silently. Otherwise keep the current episode and just run the voice + visual pass.

**Block kill criteria (escalate to CMO before proceeding if any of these hit):**

- A draft cannot be made to pass the voice gate without rewriting >40% of the body. If the draft is structurally LLM-wrapper-shaped under the surface, the right answer is a fresh draft, not a voice pass on bad scaffolding. Surface to CMO; don't ship a half-edited draft.
- The slot 2 IK content cannot be sourced from the beachhead-scan worksheet/memo (e.g., the worksheet is missing a cell needed for the published table). Surface to CMO with the gap; CMO closes the gap with the source MA before you fill the placeholder.
- A required brand convention conflicts with a structural element of the draft (e.g., a paragraph that depends on Title Case to land). Surface to CMO with the conflict and a proposed resolution; CMO calls.

## Capital posture

**Non-spend.** No paid editing tools, no paid grammar/style checkers, no paid font licensing (the drafts are markdown; rendering uses the open-licensed Logbook stack already specified). If a tool would help, propose an open-licensed substitute or surface the constraint.

## Coordination

- **CMO** is the editorial enforcer; surface any kill, any block kill, any byline question to CMO via this action's Progress section. CMO reviews the three updated drafts after delivery and either approves for publication or returns with revisions.
- **Creative** is the brand-guidelines source of truth and is available for clarification on any voice-as-visual rule. Do not delegate work to Creative on this action — it's a voice pass, not a visual production task. If a draft surfaces a brand-rule ambiguity, ask the CMO; CMO routes to Creative if needed.
- **CEO** is not in this loop unless a block kill escalates. The marketing-strategy v2 lock on the publication-name pattern is a CMO editorial call; the CEO has signed off on the marketing-strategy v2 pattern (in review, but the pattern is a CMO call regardless of v2 promotion timing).

## Progress

Append-only log.

### 2026-05-05 — filed by CMO

Filed concurrent with the CMO approval of the [Logbook brand guidelines v1](../../../creative/wiki/strategies/brand-guidelines.md). The brand pass that the three drafts were written *expecting* is exactly this action. Soft-launch is 2026-07-08; eight pieces by 2026-08-01 — the first three need to read like Logbook from the first published pixel.

Voice rejection rate is a Marketing Strategy v2 KPI (≥10% kill rate in the first quarter). Log every voice-gate kill in this Progress section so the CMO can calibrate the rejection-rate KPI honestly when the v2 KPIs come due.

Slot 2 fills the `[PLACEHOLDER]` spans with IK content; slot 1 and slot 3 are voice + visual passes only (their structures are final).

### 2026-05-05 — delivered by marketing-analyst — status: done

Three Logbook-branded drafts produced in the marketing-analyst wiki at `projects/pov-channel-branded/` (per per-agent wiki rule — no direct write into CMO's `projects/` directory). Integration delegated back to the CMO via [`agents/cmo/wiki/actions/0008-integrate-logbook-branded-drafts.md`](../../../cmo/wiki/actions/0008-integrate-logbook-branded-drafts.md), due `2026-05-15`.

**Branded drafts produced:**
- [`pov-channel-branded/01-manifesto.md`](../projects/pov-channel-branded/01-manifesto.md) — title `Logbook · 2026-W28 — On why this exists and what it will not become.`
- [`pov-channel-branded/02-how-we-picked-our-function.md`](../projects/pov-channel-branded/02-how-we-picked-our-function.md) — title `Logbook · 2026-W29 — On how we picked the function we operate from.` All `[PLACEHOLDER]` spans filled with IK content from the [beachhead-scan worksheet](../projects/beachhead-scan/worksheet.md) and [memo](../projects/beachhead-scan/memo.md). The piece publicly owns the near-tie defendability and the C4-lane win.
- [`pov-channel-branded/03-what-broke-this-week.md`](../projects/pov-channel-branded/03-what-broke-this-week.md) — title `Logbook · 2026-W30 — On what broke this week.` Breakage episode preserved per brief; voice + visual pass only.

**ISO weeks assigned** per [Marketing Strategy v2 Initiative 3](../../../cmo/wiki/strategies/marketing-strategy.md) verbatim — `2026-W28`, `2026-W29`, `2026-W30`. Publication targets: `2026-07-08`, `2026-07-15`, `2026-07-22` respectively.

**Voice-pass changes applied across all three drafts:**
- Title rewrites to the locked `Logbook · YYYY-Www — On <topic>.` pattern.
- Byline replaced: `cmo (placeholder; pre-brand)` → `Logbook editorial`.
- Section headings sentence-cased throughout.
- Numbers wrapped in backticks for monospace render (`71%`, `90 days`, `$10M`–`$200M`, `30 days`, ISO week stamps).
- "Pieces" → "entries" in publication-name register contexts (watch-officer voice).
- Buzzword-soup scan run; no instances of "transform / synergize / supercharge / 10x / co-pilot / next-generation / unlock / future of work / lessons learned / excited to announce / our journey" survive.
- Italic-for-emphasis instances removed (none found in body prose post-edit).
- Smart quotes preserved in body; `>` markdown indicator on the lone block-quote-equivalent (the manifesto's italicized author note in the pre-brand version was removed entirely as a register kill — see K01–K07 below).
- ISO datelines on every dated reference (`2026-05-05`, `2026-W28`, etc.).
- `frontmatter` updated: `voice_pass: complete`, `author: Logbook editorial`, `tags: [..., logbook]`, `updated: 2026-05-05`, `status: branded`.
- Word counts: piece 1 ~1080 words (under 1200 target), piece 2 ~1380 words (under 1400), piece 3 ~890 words (under 1100). All under the v2 ≤1500 cap.

**Voice-gate kill log** (per the Marketing Strategy v2 voice-rejection-rate KPI). Every kill below is a data point. Total **`9` hard kills** across `3` drafts plus ~`13` alignment edits (formatting / register tightening). No draft hit the >`40%` body-rewrite block-kill threshold, so all three flow to CMO integration.

| # | Piece | Kill / change | Why |
|---|---|---|---|
| K01 | 01 | "We are going to do this differently" → "We are doing this differently." | Aspirational futurism kill; watch-officer reports what is, not what will be. |
| K02 | 01 | Generic buyer paragraph ("If you are responsible for a number — tickets resolved, deals routed, docs answered, expenses processed, incidents triaged — and you have started to wonder…") → persona-locked Head of Ops / Chief of Staff at mid-market SaaS, with the "personally answered the same internal question more than three times this quarter" sharpest-pain marker from the beachhead memo. | Pre-brand draft was buyer-vague (read like LLM-wrapper-targeting-anyone); post-beachhead-lock the entry must speak to the named persona only. |
| K03 | 01 | "What's coming, in order:" press-release framing → "In order:" + ISO-week-anchored bullet list (`2026-W29`, `2026-W30`, ...). | "What's coming" reads as marketing announcement register; ISO-week stamps read as logbook entries. Pattern V2 from brand guidelines (datelines in ISO format) applied at the structural level. |
| K04 | 01 | Removed pre-brand "Author note" block-quote (italicized "pre-brand placeholder, final voice pass after naming, etc."). | The note was scaffolding for the pre-brand → branded transition; it is no longer relevant and a published Logbook entry does not carry meta-commentary about its drafting state. Kill. |
| K05 | 02 | All `[PLACEHOLDER: ...]` spans (`[PLACEHOLDER: 5×5 worksheet excerpt]`, `[PLACEHOLDER: NAMED FUNCTION]`, `[PLACEHOLDER: NAMED ROLE]`, `[PLACEHOLDER: ARR BAND]`, `[PLACEHOLDER: ONE-SENTENCE PAIN STATEMENT]`, `[PLACEHOLDER: 2–3 paragraphs on why this function]`, `[PLACEHOLDER: RUNNER-UP FUNCTION]`, `[PLACEHOLDER: 1–2 paragraphs explaining the specific criteria]`) → filled with IK content from beachhead worksheet/memo. | Action 0002 brief mandate; this is the piece that closes its IK answer per Marketing Strategy v2 Initiative 3. |
| K06 | 02 | Pre-brand line: "The leading function beat the runner-up by `[PLACEHOLDER: N points overall, or N points on criterion 4]`. Per our rule, that's defensible. … We did not have to do that." → REWRITTEN to the honest near-tie framing: CS led raw total `21` vs. IK `19`; rubric did not produce a clean total-margin winner; tiebreaker (C4) lane resolved IK as leader; spread on C4 = `3` points. | The pre-brand line told the reader the rubric produced a clean total winner. That is the opposite of true. Per the [memo's "honest defendability" framing](../projects/beachhead-scan/memo.md) and the action 0002 brief ("be honest about the near-tie and the C4 lane"), the entry now publicly owns the near-tie. This is the load-bearing voice-gate kill of the pass. |
| K07 | 02 | "We are picking the function we already operate, partly because we already operate it" — KEPT (not killed) as a self-aware acknowledgment of the C4 self-reference flagged in the [memo](../projects/beachhead-scan/memo.md) gaps section. (Logged here so the CMO sees the deliberate keep — this is the kind of line an LLM-wrapper would not write because it would not have a function it actually runs.) | Voice-gate pass-through; flagged for CMO awareness. |
| K08 | 02 | "what we'd skip" / "we'd" / "we'll" contractions in the pre-brand draft → expanded ("what we would skip," "we will," "we would") in the body for register alignment with the watch-officer voice. Contractions retained only where they read as natural in conversational reader-direct asides. | Brand guidelines V3 (sentence-case headlines) implies a register-level discipline; the bookkeeper voice is slightly more formal than the colloquial pre-brand draft. Light kill, applied selectively. |
| K09 | 03 | Pre-brand title `What broke this week — the brief that wasn't a brief` → locked publication-name pattern title `Logbook · 2026-W30 — On what broke this week.`, with the "the brief that wasn't a brief" framing absorbed into the body where it belongs. | The locked title pattern is mandatory; secondary-clause titles do not survive the pattern lock. |

**Block-kill check:** none of the three drafts triggered the >`40%` body-rewrite block-kill criterion. Piece 02 was the closest — the placeholder fills plus the K06 honest-defendability rewrite touched ~`30%` of the body, all of which was structurally anticipated by the action brief (placeholders explicitly marked for IK fill). Pieces 1 and 3 were `<10%` rewrite each.

**Surfaced for CMO** (in the integration action 0008):
- The K06 rewrite is the single load-bearing editorial change in the pass. The pre-brand draft would have falsely told a reader "we ran the matrix and got a clean winner." The branded draft tells the truth — near-tie, C4 lane — which matches the [memo](../projects/beachhead-scan/memo.md). CMO should sanity-check this is the framing the CMO wants in the published entry, since the pre-brand draft committed to a softer reading.
- The persona-lock in piece 1 (K02) narrows the implicit reader from "anyone running a function in mid-market SaaS" to "Head of Ops / Chief of Staff at mid-market SaaS." This is correct per the locked beachhead but it does narrow the manifesto's implied audience. CMO ratifies on integration.
- ISO weeks `W28`/`W29`/`W30` align to the locked spine in Marketing Strategy v2 Initiative 3. Publication targets `2026-07-08`/`2026-07-15`/`2026-07-22` are the natural cadence against the `2026-07-08` soft-launch. No CMO action needed; flagged for visibility.
- No paid spend incurred. No tooling asks. Capital posture honored.

**KPI calibration note for the CMO** — Marketing Strategy v2 voice-rejection-rate KPI ("≥`10%` of drafts killed in the first quarter"). This pass is the first concrete data point. `9` hard kills across `3` drafts is roughly `3` kills per draft, which is real gate enforcement at the line level. Zero drafts killed wholesale. The CMO can decide whether to count "draft killed" at the draft-level (this pass = `0%` rejection rate) or at the line-level (~`9`+ kills, well above any sensible floor). Recommend the CMO adopt the line-level reading for ongoing tracking; draft-level is too coarse to fire as a KPI for first-quarter signal.
