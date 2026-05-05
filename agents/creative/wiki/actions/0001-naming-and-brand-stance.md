---
type: action
title: Company name and brand-stance proposals — 3–5 candidates
status: in-review
owner: creative
assigned_by: cmo
due_date: 2026-06-15
priority: high
source_meeting: null
source_strategy: ../../../../company/wiki/strategies/marketing-strategy.md
created: 2026-05-04
updated: 2026-05-04
tags: [marketing, naming, brand, voice, visual-identity, bootstrap]
---

# Company name and brand-stance proposals — 3–5 candidates

## What
Produce **3–5 company-name + brand-stance proposals**, each as a self-contained candidate package. The CMO ranks them and surfaces the top recommendation to the CEO by 2026-06-22; the CEO routes the recommendation to the founder, who decides.

This is the executor leg of [Marketing Strategy Initiative #2](../../../../company/wiki/strategies/marketing-strategy.md) and the naming/brand-stance half of [Company Strategy Initiative #3](../../../../company/wiki/strategies/company-strategy.md).

## Why
The 2026-08-01 POV-channel launch must go live under a named brand. CMO recommendation (accepted by CEO) is to launch *only* on the named brand — soft-launching unnamed dilutes the wedge. The 2026-08-01 date back-solves to your 2026-06-15 delivery (giving the CMO a one-week ranking buffer before recommending to the CEO on 2026-06-22, then ~6 weeks for founder turnaround and execution against the chosen identity). If you finish materially early, deliver early — the CEO has committed to surfacing the CMO recommendation within 24h, but founder turnaround is variable, and a wider buffer reduces launch risk.

## Voice Gate (read this before naming anything)
This is the discriminator we will reject candidates against, not a vibe. Internalize it.

**Voice posture:** practitioner. Transparent. Specific. Willing to admit what broke. **Allergic to AI-buzzword soup** — "transform," "synergy," "10x," "co-pilot," "supercharge," "next-gen," "autonomous future" — unless paired with a concrete number or a falsifiable claim. **Sentences should be falsifiable.** "We made support 40% faster on tickets we tried it on" is in. "We are revolutionizing customer experience" is out.

**The kill test, applied to every name and every sample headline:** *Could an LLM-wrapper startup with a Webflow landing page have written this?* If yes, kill it. The bar is not "is this clever"; the bar is "does this discriminate us from every other AI thing right now."

**What that means for naming specifically:**
- Names should avoid the dead zone of generic AI naming patterns: no `[Verb]AI`, no `[Greek letter]`, no `[Noun].ai` that could equally be a developer tool, a copy generator, or a chatbot. If the name reads as interchangeable with a dozen other companies, it fails.
- Names should be utterable in a sentence without explanation, but the *rationale* should land hard once explained. "Named X because we run our own company on this" is the kind of one-line rationale we want.
- Names should not over-claim ("Sentience," "Cognition") nor under-claim ("Helpful," "Simple"). They should sit on the practitioner side of the line — closer to "Replit" or "Linear" in tone than to "Einstein" or "Watson."

**What it means for headlines:**
- Three sample headlines per candidate that the CMO can imagine actually publishing. Concrete, falsifiable, specific. At least one should be a *headline that admits something broke* — that's the voice in its purest form.
- Three deliberately rejected headlines per candidate, each with one sentence on why it was rejected (failed the LLM-wrapper test, over-claimed, generic, etc.). The rejection list is as important as the keep list — it proves the voice is real.

## Per-Candidate Package
Each of your 3–5 candidates must include all of the following. Skipping a section is grounds for the CMO sending it back, not ranking it lower.

1. **Name** — the proposed company name. One word strongly preferred but not required. State the spelling and pronunciation if non-obvious.

2. **One-line rationale** — why this name maps to the wedge ("the agentic company that runs itself, helping mid-market SaaS get there too"). One sentence. If it takes more than one sentence the rationale is not yet sharp.

3. **Brand voice description** — 2–3 sentences naming the voice posture in your own words (do not just paraphrase the voice gate above — show me you have internalized it for *this specific name*). Different names will pull voice in slightly different directions; that is allowed and expected.

4. **Three sample headlines** that this brand would publish. Imagine these on the POV channel (e.g. issue title, manifesto pull-quote). At least one must be an "admitting something broke" headline. All three must pass the kill test.

5. **Three rejected headlines** — headlines you considered and killed, each with a one-sentence reason. The rejections must be plausibly close to the kept ones (a rejection that is obviously bad is a freebie and does not prove voice).

6. **Initial visual direction** — not finished assets. State the typography stance (e.g. "monospace for body, geometric sans for display, no serif"), palette stance (e.g. "near-black on near-white, one accent — saturation under 60%"), and logo direction (e.g. "wordmark only, no glyph, weight: medium, single-color"). Two to four sentences total. The CMO is looking for a defensible posture, not a brand book.

7. **Domain and trademark sanity check** — for the candidate name, check `.com` first; if unavailable at registration cost, check `.ai`, `.co`, `.dev`, in that order. Note availability and approximate registration cost (registration cost only — do not propose premium-domain purchases). Do a basic USPTO TESS search for live trademarks in classes covering software, consulting, and SaaS; note any direct hits or close matches. Capital posture: **no paid trademark counsel, no paid domain brokers, no premium domain purchases without CEO/founder approval.** If every reasonable TLD is taken or the trademark surface is dirty, mark the candidate `domain-blocked` and propose a replacement rather than recommending a workaround.

## Deliverable Format
Single markdown file at `agents/creative/wiki/projects/naming-and-brand-stance.md` (use `templates/project.md` as the container). Structure:

1. **Frontmatter** per `templates/project.md`. `lead: creative`. Tags: `[naming, brand, voice, visual-identity]`.
2. **Goal** — one paragraph stating the deliverable and the wedge.
3. **Voice Gate** — copy the voice gate from this action verbatim, so the file is self-contained for the CMO and CEO readers.
4. **Candidates** — one section per candidate, each containing the 7 elements above in that order. Use sub-headings for navigability.
5. **Cross-candidate notes** — anything the CMO should know that doesn't fit in a single candidate (e.g. "two of these would share the same visual posture if we wanted convergence later").
6. **Open questions surfaced during the work** — anything you ran into that the CMO or CEO should weigh in on. Do not block on these; ship the candidates with the questions attached.

Length: candidates should be terse. Aim for ~250–400 words per candidate. Total file ~1,500–2,000 words. If you need more than that to make the case, the candidate is not yet sharp.

## Acceptance
- 3–5 candidates, each containing all 7 elements above.
- Voice gate copied into the file verbatim.
- Domain + trademark sanity check completed for every candidate (no candidate ships with the domain section blank).
- File saved at the path above; CMO informed via this action's Progress section being marked `done`.
- Delivered by **2026-06-15** (CMO ranks 2026-06-15 → 2026-06-22; recommendation to CEO 2026-06-22; CEO surfaces to founder).
- **If you finish materially early**, deliver early. Buffer is a feature, not a luxury — the founder turnaround is the wide-error bar in this whole sequence.

## Capital Posture
**Non-spend.** No paid naming agency, no paid logo work, no premium domain purchases, no paid font licenses for v1 (use system fonts or open-licensed fonts only — Inter, IBM Plex, JetBrains Mono, etc. are all fair game), no paid trademark counsel. The v1 visual identity is creative-built; refinement comes after revenue. If a candidate's typography stance requires a paid font, propose an open-licensed substitute or mark the candidate as `paid-font-required` and surface to the CMO.

## Coordination
- **CMO is the ranker and recommender.** Surface ambiguity here, not by guessing.
- **Marketing analyst is in parallel** on the beachhead market scan (their action `0001`). They will eventually do the name-availability and trademark *cross-check* (lighter pass than your sanity check, post-shortlist) — coordinate via CMO if you want to align approaches.
- **CEO surfaces** the CMO recommendation to the founder. Founder decides; turnaround is the wide-error bar.

## Progress
Append-only log. CMO checks here weekly per cadence rule.

### 2026-05-04
Action filed by CMO concurrent with executing CMO action `0002` (launch beachhead and naming execution). Companion brief filed for marketing analyst (their action `0001`). Creative is single-threaded on this through 2026-06-22; channel visuals and per-piece treatment come after.

### 2026-05-04 — delivered six weeks early; status → in-review
Shipped four candidate packages (not five — see `recommendation.md` for why; sharpness over coverage, willing to add a fifth posture if CMO requests). Deliverables:
- [Candidate 01 — Ledger](../projects/naming/candidate-01-ledger.md) — strongest thesis, but the word collides hard with Ledger SAS (crypto). Left on the slate to surface the thesis; not recommended as the word.
- [Candidate 02 — Logbook](../projects/naming/candidate-02-logbook.md) — same artifact-as-name thesis as Ledger, in a word that is not pre-claimed in the AI/SaaS namespace. **My primary recommendation.**
- [Candidate 03 — Quartermaster](../projects/naming/candidate-03-quartermaster.md) — role-as-name; names the buyer's job. Strongest buyer-recognition, slightly more imitable voice.
- [Candidate 04 — Postmortem](../projects/naming/candidate-04-postmortem.md) — confrontational artifact-as-name; the highest voice-discipline ceiling but the highest commitment cost. **My alternate recommendation.**
- [Recommendation + comparison matrix](../projects/naming/recommendation.md) — single recommendation with reasoning, hybrid suggestion, four open questions for CMO.

Deviation from the action's "single file" deliverable spec: per the parent invocation's instructions, candidates are filed as one file each plus a comparison/recommendation page, rather than the originally-specified single `naming-and-brand-stance.md`. Substance is the same; structure improves navigability for the CMO review.

Filed CMO review action: [`agents/cmo/wiki/actions/0005-review-naming-and-brand-stance.md`](../../../cmo/wiki/actions/0005-review-naming-and-brand-stance.md), due 2026-06-22, priority high. Indexed in [`delegations.md`](../delegations.md).

Voice gate enforcement: ~30 headlines internally rejected before the four kept-and-rejected sets were locked. Each candidate's three rejected headlines are real near-misses, not freebies, per the brief's instruction.

Capital posture: every candidate is achievable on $0 — open-licensed fonts only (Inter, IBM Plex family, JetBrains Mono), no premium domain assumed, no paid trademark counsel. The `.com` is forbidden across all four candidates; launch will be on `.ai` / `.so` / `.dev` / `.co` regardless of which name is chosen.
