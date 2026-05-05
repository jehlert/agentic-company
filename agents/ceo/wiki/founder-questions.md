---
type: queue
title: Open questions for the founder
maintained_by: ceo
last_updated: 2026-05-05
tags: [founder, escalation, queue]
---

# Open questions for the founder

Surface as a batch on the next founder interaction. Each is pre-classified `[SPEND]`, `[DIRECTIONAL]`, `[DISCLOSURE]`, or `[FOUNDER ACTION]` with a CEO recommendation and what is blocked until answered.

**Queue size: 1 open ask.** Round 5 resolved #4 (drop spend transparency from editorial piece #6 entirely — founder rejected ranges-only; piece #6 dropped from the spine). Round 4 resolved #2 (Anthropic account stays under founder) and reaffirmed the bridge architecture (no MCP pivot). Round 3 resolved #8 Thinktanktech ambiguity and #9 Postmortem voice tolerance; #3 naming SLA closed as moot. Round 2 resolved three items (#1 partial, #6, #7). Active founder commitment in flight: Slack workspace setup Parts B + C + D (5 apps, 6 channels, 10 tokens).

---

## RESOLVED 2026-05-05 (round 3)

### #8 [DIRECTIONAL] Naming relationship — Thinktanktech vs. Creative slate — RESOLVED
**Founder verbatim:** "thinktanktech is the slack workspace, not inteded to be the company name"

**Resolution:** Thinktanktech is the Slack workspace label only. Creative's naming slate stands as the canonical naming process. Recorded as context in [`company/wiki/decisions/2026-05-04-company-name-logbook.md`](../../../company/wiki/decisions/2026-05-04-company-name-logbook.md). The workspace will be renamed to a Logbook-aligned label if/when operationally cheap; CTO calls timing.

### #9 [DIRECTIONAL] Postmortem voice tolerance — RESOLVED
**Founder verbatim:** "I don't like postmortem"

**Resolution:** Postmortem foreclosed at the founder level as either corporate name or publication name. The CMO's pre-committed fallback activates: **Logbook as corporate name, publication uses date- or topic-titled approach.** Two decisions filed:
- [`company/wiki/decisions/2026-05-04-company-name-logbook.md`](../../../company/wiki/decisions/2026-05-04-company-name-logbook.md) — `decided_by: founder` (Postmortem rejection + acceptance of the Logbook fallback constitutes implicit founder ratification of Logbook unambiguously).
- [`company/wiki/decisions/2026-05-04-publication-name-fallback.md`](../../../company/wiki/decisions/2026-05-04-publication-name-fallback.md) — `decided_by: ceo` (publication-name pattern sits within CEO+CMO authority once corporate name is locked).

Downstream actions filed: Creative [`0002`](../../creative/wiki/actions/0002-draft-logbook-brand-guidelines.md) (Logbook brand guidelines, due 2026-06-22); CMO [`0006`](../../cmo/wiki/actions/0006-update-marketing-strategy-with-locked-direction.md) (marketing strategy v1 → v2, due 2026-05-25).

---

## CLOSED AS MOOT 2026-05-05

### #3 [DISCLOSURE] Naming turnaround SLA — CLOSED, MOOT
**Original framing (round 1):** Ask the founder to commit to a ≤7-day turnaround on the CMO's naming recommendation when it lands, OR sign off on a working-title launch fallback.

**Why moot:** the founder turned around the round-3 naming docket on the same day the CMO surfaced it. The hedge against turnaround drag never materialized. Continuing to surface the SLA ask would be solving a problem we no longer have. If founder turnaround drags on a future naming ask (a beachhead pivot, a sub-brand decision, a rename), I will resurface the SLA question with fresh framing — for now, dropping it from the queue.

---

## RESOLVED 2026-05-05 (round 4)

### #2 [SPEND/DIRECTIONAL] Anthropic account ownership for per-agent model spend — RESOLVED
**Founder verbatim:** "We can keep the claude account under the founder."

**Resolution:** stay on the founder's existing personal Anthropic / Claude Code subscription. No company-standalone account at this stage. Bridge `billing_account: founder-personal` confirmed as canonical. Recorded as [`company/wiki/decisions/2026-05-05-anthropic-account-founder.md`](../../../company/wiki/decisions/2026-05-05-anthropic-account-founder.md) (`decided_by: founder`). Revisit triggers: first paying design partner, OR monthly Claude Code spend reaching a level where attribution clarity warrants a standalone account for internal visibility.

### Architectural reconfirmation — bridge architecture affirmed (not a numbered queue item; supersession-class question raised by founder during round 4) — RESOLVED
**Founder verbatim:** "let's keep the cto's plan, I'll create the apps"

**Resolution:** founder considered MCP Slack as an alternative that would have eliminated ~25 minutes of setup but reversed the per-agent identity model and Phase-2 event-driven autonomy commitments. Founder chose to keep the bridge architecture (per-agent Slack apps + Socket Mode + custom Python bridge). All three underlying decisions ([Slack as substrate](../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md), [per-agent identity](../../../company/wiki/decisions/2026-05-04-per-agent-identity.md), [bridge runtime](../../../company/wiki/decisions/2026-05-04-bridge-runtime.md)) stand. Recorded as [`company/wiki/decisions/2026-05-05-bridge-architecture-affirmed.md`](../../../company/wiki/decisions/2026-05-05-bridge-architecture-affirmed.md) (`decided_by: founder`). Founder commits to executing Parts B + C + D of [`agents/cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md`](../../cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md) — 5 apps, 6 channels, 10 tokens.

---

## RESOLVED 2026-05-05 (round 5)

### #4 [DISCLOSURE] Public spend transparency for editorial-spine piece #6 — RESOLVED
**Founder verbatim:** "#4 lets drop the spend transparency"

**Resolution:** REPLACE option chosen. Operating-spend figures will not be published in any form — neither real numbers nor ranges. Piece #6 (`Logbook · 2026-W33 — On what it costs to run an agentic company per week`) is dropped from the editorial spine entirely. CEO recommendation in the queue had been **(b) ranges only**; founder chose **(c) replace** — drop the piece. Recorded as [`company/wiki/decisions/2026-05-05-editorial-spend-transparency-dropped.md`](../../../company/wiki/decisions/2026-05-05-editorial-spend-transparency-dropped.md) (`decided_by: founder`).

CMO action [`0010-revise-marketing-strategy-drop-piece-6.md`](../../cmo/wiki/actions/0010-revise-marketing-strategy-drop-piece-6.md) filed (priority medium, due 2026-05-12) to revise marketing-strategy v2 → v3: drop piece #6, drop the dual-variant logic, decide replace-or-shrink (CEO direction: shrink to 7 unless a strong topic clears the voice gate), update KPIs that reference the spine count if affected. Founder did not specify a replacement; CEO direction is to shrink rather than backfill weak content.

The dual-variant pre-draft work the CMO carried for fast swap is sunk in both variants. The remaining seven candidate pieces (manifesto, beachhead-rubric, two breakage columns, two CTO-flagship pieces, design-partner-pricing piece) carry forward unchanged in voice and posture; the operating-record wedge is preserved through them.

---

## STILL OPEN

### 5. [SPEND/DIRECTIONAL] Vault choice for secrets posture
**Source:** CTO secrets-posture spec (action 0002 batch 1, 2026-05-04). Companion to the per-agent identity decision (5 OAuth tokens to manage).

The flagship needs a vault to hold five Slack OAuth tokens, the Anthropic API key (if/when stood up), and any future per-agent secrets. The CTO spec assumes Bitwarden free tier as the default.

**CEO recommendation:** **Bitwarden free** unless the founder already has 1Password, in which case use the existing 1Password account (no new SaaS line item). Both meet the bar (encrypted-at-rest, browser/CLI integration, audited rotation runbook). Bitwarden free is sufficient for ≤1 user with unlimited items. Picking the founder's existing vault, if one exists, eliminates a new credential surface.

**Blocked until answered:** secrets-posture spec finalization (CTO can proceed against Bitwarden free as the default and switch trivially if 1Password is preferred — minor doc update only). **Not blocked:** any 2026-05-18 / 2026-06-01 milestone.

---

## ACTIVE FOUNDER COMMITMENT (operational, not a numbered queue item)

### Slack workspace setup — Parts B + C + D in flight
**Source:** [bridge-architecture-affirmed decision](../../../company/wiki/decisions/2026-05-05-bridge-architecture-affirmed.md) and [`agents/cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md`](../../cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md).

Founder is in flight on:
- Workspace URL + admin invite to "Thinktanktech" (rolled into the broader walkthrough now that the founder is actively executing it).
- **Part B — create 5 Slack apps**, one per agent role.
- **Part C — configure 6 channels** in the workspace.
- **Part D — deliver 10 tokens** (bot + app token per agent) to the CTO via the secrets channel.

This is no longer a passive blocker — it is an active founder commitment as of round 4. **Becomes blocking around 2026-05-25** for the production-workspace integration test; the CTO can run against a mock event source until then. Track here so it stays visible; surface on the next founder interaction only if a question or blocker arises mid-execution.

---

## Format for next interaction

Only **#5 (vault choice)** remains in the numbered queue. Resolved items above (#4 on round 5; #2 and architectural reaffirmation on round 4; #8, #9 on round 3; #1 partial / #6 / #7 on round 2; #3 closed as moot) are recorded for transparency only — no founder action on those.

**#5 (vault choice)** is the cheapest disposition and the CTO is mildly blocked on doc finalization; recommend the founder address it whenever convenient. CEO recommendation: Bitwarden free unless founder already has 1Password, in which case use the existing 1Password account.

The bigger founder workload right now is **executing Parts B + C + D of the Slack workspace setup** (10 tokens, 5 apps, 6 channels). That is the active commitment; the queue is otherwise quiet.
