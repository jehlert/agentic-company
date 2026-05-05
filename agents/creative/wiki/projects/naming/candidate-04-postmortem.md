---
type: project
title: Naming Candidate 04 — Postmortem
status: in-review
lead: creative
meetings_count: 0
created: 2026-05-04
updated: 2026-05-04
tags: [naming, brand, voice, visual-identity, candidate]
---

# Candidate 04 — Postmortem

## Thesis (one sentence)
Name the company after the artifact that *only practitioners write* — the post-mortem — because the brand stance is "we admit what broke, on the record, by default," and putting that word on the company logo is the most expensive (and therefore most credible) commitment we can make to that stance.

## Name
**Postmortem.** One word, written as one word (not "Post-Mortem" or "Post Mortem"). Pronunciation obvious. The word is intentionally heavy — it is the word a serious operations team uses for the document they write after something went wrong. Naming the company this is a deliberate provocation: it tells the buyer "we will publish ours, and we will help you publish yours."

## One-line rationale
We named the company after the document we publish about ourselves every time something breaks, because it is the artifact that most cleanly proves we are practitioners and not pitch-deck operators.

## Brand voice description
SRE voice. The voice of a senior engineer writing the incident report at 11pm — calm, structured, blameless on people but ruthless on systems, and absolutely unwilling to soften the wording. Where Logbook is on the watch and Quartermaster is in the supply tent, Postmortem is in the room two days after the incident, with the timeline on the whiteboard, deciding what changes. The voice never uses the word "challenge" when it means "failure." The voice's signature move is to lead with the bad news — the headline tells you what broke, and the article tells you what we changed. Marketing-as-incident-report.

## Three sample headlines
1. **Postmortem: our CEO agent approved a $4,000 spend that violated our own capital-posture rule. Timeline, root cause, the rule we added, the agent we re-prompted.**
2. **Six things our agentic company has broken in the last 30 days, ranked by how embarrassing they were to fix.**
3. **The first time a customer asked us "did your agents catch that?" and the answer was no. Full transcript, with permission.**

## Three rejected headlines
1. **"Postmortem: making AI failures a feature, not a bug."** — Pun-on-pun. The headline is trying to be clever about the brand name itself, which is exactly the move that signals to a sophisticated buyer that the brand is performance, not practice. The whole point of the name is that we don't make jokes about it.
2. **"Why every AI company should publish their failures."** — Thought leadership about an obvious thesis we should be *demonstrating*, not *advocating*. If we have to tell people why this matters, the brand has already failed at its one job.
3. **"Postmortem closes $X seed round to bring radical transparency to AI."** — Press-release voice plus "radical transparency" plus "to AI." Three voice failures stacked. (Listed deliberately because it is the headline our brand will be *most tempted* to write the day there is news to announce — and the candidate is dead the moment it does.)

## Initial visual direction
Typography: monospace dominant (JetBrains Mono is the right call here — its disambiguated `1lI`/`0O` glyph design carries the "this is data, read it carefully" register that suits incident-report aesthetics). Display in a neutral geometric sans (Inter or Söhne-like substitute from open-licensed alternatives). No serif. No italics for emphasis — use weight, ALL CAPS sparingly for severity labels (`SEV-1`, `SEV-2`), or a colored severity bar. Palette: near-black on cool near-white, plus a deliberately uncomfortable accent — a muted alert-amber (~#a06a1a, saturation ~50%) used only on severity markers and never as decoration. Logo: wordmark only, no glyph, lowercase `postmortem` in JetBrains Mono medium, single color, no italic — the logo reads as if it were a filename: `postmortem.md`. Optional secondary lockup: the wordmark followed by a date stamp (`postmortem · 2026-05-04`) used as a publication header. The whole system should make the buyer slightly nervous in a productive way; if it ever feels safe or pretty, we have lost the brand.

## Domain and trademark sanity check
- **`.com`** — `postmortem.com` is held (long-standing parking / occasional content site, plus general "post-mortem" semantic value). Realistic acquisition cost is premium-domain territory; capital posture forbids the buy.
- **`.ai`** — `postmortem.ai` plausibly available; needs lookup. Strong fit for the brand, fits the audience.
- **`.dev`** — `postmortem.dev` plausibly available; would correctly signal the SRE-adjacent register, though it skews us slightly developer for a mid-market SaaS ops buyer.
- **`.report`** — `postmortem.report` plausibly available, semantically perfect, and worth flagging as a candidate — but unconventional TLDs hurt mid-market trust, so I would treat this as a secondary surface (e.g. for the publication itself) rather than the corporate domain.
- **`.co`** — likely available or low-cost; needs lookup.
- **USPTO TESS (sanity, not legal advice):** "Postmortem" / "Post-Mortem" has live marks scattered across publishing, podcasts, and entertainment (the word is in heavy cultural circulation). In Class 9 / 42 (software/SaaS) I see no dominant holder that would foreclose a stylized mark, though an examiner may push back on descriptiveness in incident-management software contexts (where "post-mortem" is a literal practice). The realistic path is a stylized wordmark plus a specific service description, similar to Logbook.
- **One non-trademark risk worth surfacing:** there is a well-known game-industry podcast called "Post Mortem" and several incident-management / SRE products use "post-mortem" as a feature name (Jeli, FireHydrant, Rootly, etc.). None of these *are* "Postmortem the company," but a buyer who lives in that adjacent space may need a beat to understand we are not one of those products.

**Status: `.com` blocked, `.ai` and `.dev` plausible, trademark surface workable, audience-confusion risk in adjacent SRE-tooling space is the real cost.** Strongest voice-coherence of the four candidates; biggest risk of being read as "edgy" rather than "honest" if the rest of the brand doesn't carry the weight.
