---
type: queue
title: Open questions for the founder
maintained_by: ceo
last_updated: 2026-05-04
tags: [founder, escalation, queue]
---

# Open questions for the founder

Surface as a batch on the next founder interaction. Each is pre-classified `[SPEND]`, `[DIRECTIONAL]`, `[DISCLOSURE]`, or `[FOUNDER ACTION]` with a CEO recommendation and what is blocked until answered. Queue size: **7 open asks.**

## 1. [SPEND] Flagship spend envelope (consolidated)
**Source:** CTO Open Question #1, Technology Strategy v1.

**Concrete asks, in priority order:**
- **Slack workspace creation.** $0 (founder action — workspace signup must be a human). Blocks: bridge prototype on the *production* workspace; CTO can run the prototype on the founder's developer workspace until then so this does not block the 2026-06-01 single-agent-bridge milestone.
- **Domain registration.** ~$10–15/year. Blocks: real-name placeholder website (Initiative #2 of technology strategy). Workaround: publish on `*.pages.dev` / `*.github.io` until approved.
- **Slack Pro tier.** ~$8.75/user/month × 5 agents ≈ $45/month. Triggered only when free-tier message-retention or app limits force it (likely before 2026-07-01). Blocks: nothing until limits actually bite.
- **Bridge VM.** $5–10/month if always-on becomes blocking. Deferrable past 2026-07-01.
- **Custom-domain email (Google Workspace or equivalent).** $6/user/month, ~1 user initially. Deferrable until first design-partner conversation.

**CEO recommendation:** approve a **$200/year envelope** covering domain (~$15) + Workspace email (~$72/year) + ~3 months of Slack Pro (~$135) with a refresh review at first paying design partner. Approve workspace creation as a discrete action. Defer the VM until founder's local machine becomes blocking. Do not pre-approve unbounded spend; each line item lands as a recorded decision in `company/wiki/decisions/` before spend begins.

**Blocked until answered:** workspace creation; real-name domain; any Slack Pro upgrade. **Not blocked:** all 2026-05-18 and 2026-06-01 CTO milestones.

## 2. [SPEND/DIRECTIONAL] Anthropic account ownership for per-agent model spend
**Source:** CTO Open Question #3, Technology Strategy v1.

Today the founder's existing Claude subscription covers per-agent model spend via Claude Code. As we move to per-agent bridges (which may use the Claude Agent SDK with API keys), do we (a) continue under the founder's account with API keys, or (b) stand up a separate company-standalone Anthropic account?

**CEO recommendation:** stand up a **company-standalone Anthropic account** funded by the founder, instrumented through the CTO's model-spend ledger. Reads cleanly on the ledger; any future revenue can offset it explicitly; cleaner cost-recovery story with a design partner. Defer actual account creation until the model-spend ledger is live (2026-06-15).

**Blocked until answered:** the model-spend ledger's account-of-record. **Not blocked:** today's runs (founder's subscription continues).

## 3. [DISCLOSURE] Naming turnaround SLA after CMO recommendation
**Source:** CMO Open Question #1, Marketing Strategy v1.

The CMO will deliver 3–5 named candidates with a ranked recommendation by 2026-06-22 (or earlier if creative finishes early). The 2026-08-01 POV-channel-under-named-brand date is at risk if founder turnaround on the recommendation exceeds ~2 weeks.

**CEO recommendation:** ask the founder to commit to a **≤7-day turnaround** on the naming recommendation when it lands, OR sign off on a "soft launch under a working title and rebrand on approval" fallback — but NOT both. CEO/CMO recommendation: launch on the named brand only (no working-title launch) — soft-launching unnamed dilutes the wedge. CMO will de-risk by trying to deliver early.

**Blocked until answered:** none until 2026-06-22 (delivery date). After that, the channel-launch date is at risk if turnaround exceeds the SLA.

## 4. [DISCLOSURE] Public spend transparency for editorial-spine piece #6
**Source:** CMO Open Question #2, Marketing Strategy v1.

POV-channel piece #6 is "what it costs to run an agentic company per week." Publishing actual figures is founder territory (financial disclosure). Three options: (a) real numbers, (b) ranges only, (c) replace the piece with a non-spend alternative.

**CEO recommendation:** **ranges only.** Real numbers expose negotiating leverage and competitor visibility we do not need at this stage; "no figures at all" forfeits the credibility wedge that makes the piece worth running. CMO is drafting two variants (concrete and ranges) so the swap is fast.

**Blocked until answered:** publication of editorial-spine piece #6 (target ~mid-July 2026). **Not blocked:** all other 7 pieces.

## 5. [SPEND/DIRECTIONAL] Vault choice for secrets posture
**Source:** CTO secrets-posture spec (action 0002 batch 1, 2026-05-04). Companion to the per-agent identity decision (5 OAuth tokens to manage).

The flagship needs a vault to hold five Slack OAuth tokens, the Anthropic API key (if/when stood up), and any future per-agent secrets. The CTO spec assumes Bitwarden free tier as the default.

**CEO recommendation:** **Bitwarden free** unless the founder already has 1Password, in which case use the existing 1Password account (no new SaaS line item). Both meet the bar (encrypted-at-rest, browser/CLI integration, audited rotation runbook). Bitwarden free is sufficient for ≤1 user with unlimited items. Picking the founder's existing vault, if one exists, eliminates a new credential surface.

**Blocked until answered:** secrets-posture spec finalization (CTO can proceed against Bitwarden free as the default and switch trivially if 1Password is preferred — minor doc update only). **Not blocked:** any 2026-05-18 / 2026-06-01 milestone.

## 6. [SPEND/DISCLOSURE] Spend-ledger Claude Code subscription line item
**Source:** CTO model-spend-ledger spec (action 0002 batch 1, 2026-05-04).

The model-spend ledger needs a line item per agent for model spend. We do not have per-call telemetry for Claude Code subscription usage (the founder's existing subscription is the runtime). The CTO recommends booking a single attributed monthly line at $N (the subscription cost) rather than attempting per-call telemetry we cannot produce.

**CEO recommendation:** confirm the monthly figure and the attribution rule. Suggested attribution: split the monthly cost across active agents pro-rata by message volume from the audit JSONL (the bridge counts messages per agent natively — this is free to compute). If the founder prefers a flat split (1/N per agent), accept that — the ledger is still honest as long as the rule is recorded.

This question is two questions in one — (a) what's the dollar figure? (b) what attribution rule? — answered together in one founder turnaround.

**Blocked until answered:** the model-spend ledger goes live with a placeholder figure and a "founder-confirmed-pending" tag. **Not blocked:** any 2026-05-18 / 2026-06-01 / 2026-06-15 milestone — the ledger ships with a placeholder and gets back-corrected on the founder's answer.

## 7. [FOUNDER ACTION] Recovery-drill participation before 2026-07-01
**Source:** CTO secrets-posture spec, recovery runbook (action 0002 batch 1, 2026-05-04).

Before the 2026-07-01 first-cut milestone we need to run one "laptop-gone" recovery drill: assume the founder's local machine is lost, walk through restoring vault access from the recovery code, restoring the Slack OAuth tokens, restoring the Anthropic key (if stood up), and getting at least one agent's bridge running again from a clean checkout. The CTO leads the drill; the founder is the only person who can exercise the recovery-code path on the founder's vault.

**CEO recommendation:** schedule a ~1-hour walkthrough with the CTO before 2026-07-01. Either an actual drill on a spare machine, or a tabletop walkthrough where the founder reads each recovery step aloud to confirm they have the artifacts. The kill criterion: if any step requires the original (lost) machine, that step is a bug and goes back to the CTO to fix before the flagship ships.

**Blocked until answered:** the technology strategy KPI on recovery-drill completion. **Not blocked:** flagship build itself.

---

## Format for next interaction

When surfacing to the founder: present all seven asks together as a single "founder docket" so the founder can answer in one session and the resulting decisions can be recorded in `company/wiki/decisions/` per the 24h-turnaround KPI. Recovery drill (#7) gets a separate calendar action; the other six are answered in-thread.
