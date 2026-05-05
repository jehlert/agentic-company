---
type: decision
title: Company name — Logbook
decided_by: founder
decision_date: 2026-05-04
status: active
supersedes: null
related_strategies:
  - ../strategies/marketing-strategy.md
  - ../strategies/company-strategy.md
tags: [naming, brand, corporate-identity, founder-decision]
---

# Company name — Logbook

## Context
The company name is a load-bearing input for [Marketing Strategy Initiative #2](../strategies/marketing-strategy.md) (brand stance + naming) and the naming leg of [Company Strategy Initiative #3](../strategies/company-strategy.md) (POV-channel + brand). The 2026-08-01 POV-channel launch must go live under a named brand; the CEO/CMO joint position (recorded in the marketing strategy) is no working-title launch.

Creative produced a four-candidate slate on 2026-05-04 — Ledger, Logbook, Quartermaster, Postmortem — each scored against the voice gate, the wedge, durability, and a domain/trademark sanity check. Creative's primary recommendation was Logbook; alternate was Postmortem. The CMO surfaced a hybrid recommendation (Logbook corporate + Postmortem publication) to the CEO via [`agents/ceo/wiki/actions/0004-recommend-naming-logbook-postmortem-hybrid.md`](../../../agents/ceo/wiki/actions/0004-recommend-naming-logbook-postmortem-hybrid.md), with an explicit fallback if the founder rejected Postmortem on voice tolerance grounds: **Logbook becomes the corporate name; the publication uses a date- or topic-titled approach instead.**

The founder ruled on round-3 of the founder queue ([`agents/ceo/raw/founder-answers-round-3-2026-05-04.md`](../../../agents/ceo/raw/founder-answers-round-3-2026-05-04.md)):

- **On queue item #8 (Thinktanktech naming relationship):** verbatim — *"thinktanktech is the slack workspace, not inteded to be the company name"*. Thinktanktech is the Slack workspace label only; Creative's slate stands as the canonical naming process.
- **On queue item #9 (Postmortem voice tolerance):** verbatim — *"I don't like postmortem"*. Postmortem is rejected as either company name or publication name.

Per the CMO's stated fallback for exactly this case, the founder's rejection of Postmortem combined with the founder's acceptance of the slate-stands ruling on #8 constitutes an implicit ratification of the fallback path: **Logbook as the corporate name, with the publication treated separately**. The naming choice is a material brand commitment under the founder's authority per [rules/rules.md](../rules/rules.md); the founder's two rulings together select Logbook unambiguously.

## Options Considered
- **Hybrid: Logbook corporate + Postmortem publication.** CMO's primary recommendation. Rejected by the founder via the verbatim "I don't like postmortem" ruling on #9.
- **Logbook only as corporate name.** Creative's primary; CMO's fallback if Postmortem fails the founder voice tolerance test. Selected by founder ruling.
- **Postmortem only as corporate name.** Creative's alternate. Foreclosed by the founder ruling.
- **Quartermaster.** Creative's third candidate. Not selected — the four-syllable "Quartermaster" gets nicknamed to "Quarter" (collision with the financial-calendar word and several existing apparel/outdoor brands), and the operations-manual voice fights the most crowded category gravity in the AI/SaaS market.
- **Ledger.** Creative's fourth candidate. Not selected — clean thesis, but Ledger SAS holds Class 9 trademarks for crypto hardware wallets; trademark fight not worth the durability gain over Logbook.
- **Thinktanktech as the company name.** Foreclosed by the founder ruling on #8 — workspace label only, not the company name.

## Decision
The corporate name is **`Logbook`**.

Voice posture is watch-officer / bookkeeper register: practitioner, durable, tolerates a bad week, sits cleanly across consulting / retainer / productized / future-SaaS framings. Visual direction stands per [Creative candidate-02-logbook](../../../agents/creative/wiki/projects/naming/candidate-02-logbook.md): IBM Plex Sans / Mono + Inter typography stack, near-black on near-white, single navy accent. Open-licensed fonts only (capital posture).

**Postmortem is foreclosed** as either corporate name or publication name. Creative does not produce a Postmortem visual identity, a Postmortem publication sub-brand, or a Postmortem header.

**Thinktanktech remains the Slack workspace label only** — not the company name, not the brand, not anything that surfaces to a customer or a reader. The workspace will be renamed if/when operationally cheap to align with `Logbook`; the rename is a CTO call on timing, not a separate brand decision.

The publication name (POV channel) is treated as a separate decision recorded at [`2026-05-04-publication-name-fallback.md`](2026-05-04-publication-name-fallback.md).

## Rationale
The founder's rejection of Postmortem is dispositive on the hybrid path. The CMO had pre-committed to a fallback for exactly this case ("Logbook-only with the publication titled by date or by topic — the recommendation degrades; it does not break"), and that fallback is exactly what the founder's two rulings together select.

Logbook is the right corporate name for three reasons that hold even without the Postmortem hybrid:

**It survives a bad week.** A corporate name has to last the lifetime of the company across every business model, every customer interaction, every founder talk, every email. Logbook tolerates "we had a bad month and we are publishing it" without the name itself becoming an indictment. Postmortem could not survive that posture as a *corporate* letterhead — it works as a publication mark, where the editorial bar can be stricter than the company that publishes it, but it would have eaten the founder alive on the corporate letterhead. The founder's "I don't like postmortem" ruling reads as a real signal on that durability question, and it confirms that the right place for postmortem-shaped voice was always the publication, not the company.

**It preserves the artifact-as-name thesis.** Creative's wedge claim across the slate was that the company name should *be* an artifact the company already produces — a public operating record. Ledger and Logbook are the two artifact-shaped names; Logbook is the one without the trademark fight. The thesis is the wedge; the candidate that survives is the one that delivers the thesis without an external blocker.

**It clears the voice gate end-to-end.** Logbook's bookkeeper-voice sits in a genre LLM-wrapper marketing has not contaminated yet. The kill test ("could an LLM-wrapper startup with a Webflow landing page have written this?") returns no on Logbook's sample headlines. That property is the discriminator the marketing strategy is built around.

The full Creative comparison is at [`agents/creative/wiki/projects/naming/recommendation.md`](../../../agents/creative/wiki/projects/naming/recommendation.md). The CMO's pre-founder rationale (including the hybrid she preferred and the fallback she pre-committed to) is at [`agents/ceo/wiki/actions/0004-recommend-naming-logbook-postmortem-hybrid.md`](../../../agents/ceo/wiki/actions/0004-recommend-naming-logbook-postmortem-hybrid.md).

## Consequences
- **Corporate identity work begins on Logbook.** Creative produces a v1 visual identity (wordmark, typography stack, palette) on $0 budget per the existing brief. See follow-up action [`agents/creative/wiki/actions/0002-draft-logbook-brand-guidelines.md`](../../../agents/creative/wiki/actions/0002-draft-logbook-brand-guidelines.md).
- **Marketing strategy v1 → v2.** The CMO updates the marketing strategy to reflect locked beachhead (Internal Knowledge work) and locked corporate name (Logbook). See follow-up action [`agents/cmo/wiki/actions/0006-update-marketing-strategy-with-locked-direction.md`](../../../agents/cmo/wiki/actions/0006-update-marketing-strategy-with-locked-direction.md).
- **Marketing-analyst trademark cross-check** runs against `Logbook` per the existing action 0001 downstream phase. Independent of this ratification.
- **Domain registration.** The `.com` is taken (aviation/diving holder); `.ai` is plausibly registration-cost. The CTO triage on which TLDs to register is a separate small action filed post-ratification — registration cost only, capital posture says no premium domain purchases without explicit founder approval.
- **Slack workspace rename.** The "Thinktanktech" workspace is renameable to a `Logbook`-aligned label; CTO calls timing — not blocking on this decision, no urgency until the workspace becomes externally visible.
- **POV-channel sequencing.** The 2026-08-01 POV-channel launch under a named brand is now deterministic on the corporate name; the publication-naming approach is recorded separately.
- **What we accept by choosing this:** the smaller voice-discipline ceiling that Postmortem-as-publication would have given us. The CMO's editorial restraint (and the date/topic-titled publication approach recorded in the companion decision) carries the load instead.
- **What we lose by not choosing the others:** Ledger's slightly cleaner thesis (lost to trademark surface); Quartermaster's "names the buyer's job" virtue (lost to nickname collision and category gravity); Postmortem's editorial-discipline-by-construction (lost to durability cost on the corporate letterhead).
- **What we revisit if conditions change:** if Logbook turns out to be voice-trapped against a specific design partner's category vocabulary, supersede this decision rather than rewriting it. Creative's remaining slate (Quartermaster) is the next candidate; Ledger remains foreclosed by trademark surface.
