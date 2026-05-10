---
type: ledger
title: Spend Ledger
maintained_by: ceo
data_feed_owner: cto
source_draft: ../../agents/cto/wiki/projects/agent-comms-infra/specs/spend-ledger-canonical.md
status: active
version: 1
created: 2026-05-08
updated: 2026-05-08
review_cadence: monthly
related_decisions:
  - decisions/2026-05-04-claude-code-spend-uncapped.md
  - decisions/2026-05-08-claude-code-spend-non-binding.md
  - decisions/2026-05-04-audit-layer.md
  - decisions/2026-05-08-bridge-slack-integration-paused.md
related_strategies:
  - strategies/company-strategy.md
  - strategies/technology-strategy.md
tags: [ledger, spend, observability, ceo-stewardship]
---

# Spend Ledger

Canonical record of company external spend, by month, by category. Defends the [Company Strategy v3](strategies/company-strategy.md) KPI **"cumulative founder-approved external spend tracked monthly"** with real numbers, not estimates.

The bridge JSONL firehose at `company/raw/audit/spend/` is the data feed for the Anthropic API row (per the [Audit-Layer decision](decisions/2026-05-04-audit-layer.md)) — once the bridge is live. **The bridge is currently paused** ([2026-05-08 decision](decisions/2026-05-08-bridge-slack-integration-paused.md)); during the pause, all spend on this page is manually entered. This page is the human-readable summary; per-agent / per-call detail lives in the audit dashboard when the bridge resumes.

The ledger answers two questions, fast:

1. *"How much have we spent this month, total, broken down by category?"*
2. *"Did any single category cross a founder-approved spend envelope?"*

## Spend categories

The ledger tracks four canonical categories plus an "Other" catch-all. Each row in the monthly table below is one category.

| Category | Source | Captured by |
|---|---|---|
| **Claude Code subscription** | Founder's monthly Claude Pro / Max / Team subscription. Currently `founder-personal` per the [2026-05-05 Anthropic-account decision](decisions/2026-05-05-anthropic-account-founder.md). | Manually entered (one row per month). |
| **Anthropic API usage** | Future `company-anthropic` account if/when the founder approves a company-standalone account (revisit triggers in the [decision](decisions/2026-05-05-anthropic-account-founder.md)). Until then, $0/mo. | Auto-populated from the bridge JSONL firehose (`company/raw/audit/spend/YYYY-MM.jsonl`) when the bridge is live; aggregated to a single monthly total here, with per-agent splits visible in the audit dashboard. |
| **Domain registration** | Annual registrar fee once a domain is registered. Pre-registration: $0. **Lump-summed in the month registration occurs** — see "Update protocol" below. | Manually entered the month registration occurs. |
| **Slack** | Free tier through 2026-07-01 first cut per the [substrate decision](decisions/2026-05-04-slack-as-substrate.md). If/when upgraded to Pro, monthly per-active-user fee. | Manually entered the month upgrade occurs. |
| **Other** | Vault SaaS, VM/hosting, paid analytics, etc. Each line item explicitly named. | Manually entered. |

### Conventions

- **Per-agent Anthropic API breakdown** lives in the audit dashboard, not here. The ledger keeps one aggregated Anthropic API row per month so the table stays scannable. If per-agent variance becomes load-bearing (one agent burning disproportionately), revisit.
- **Reconciliation is tracked per row.** Manual-entry rows (subscription, domain, Slack, Other) mark `n/a`. The Anthropic API row marks the date the JSONL `estimated_usd` was reconciled against Anthropic's actual invoice.
- **Phase-1 orchestrator-mediated invocations** (CEO/CMO/CTO/etc. subagent invocations made under the founder's personal Claude Code subscription, before the bridge JSONL is live) are implicitly covered by the Claude Code subscription line. They do not appear as separate rows. With the [bridge paused 2026-05-08](decisions/2026-05-08-bridge-slack-integration-paused.md), this is the indefinite posture; revisit when the bridge resumes.

## Monthly totals

New months are inserted at the top so the latest period is visible without scrolling.

### 2026-05

| Category | Source | USD | Reconciled? | Notes |
|---|---|---:|:---:|---|
| Claude Code subscription | founder-personal | $20.00 | n/a | **Founder-confirmed: ample headroom; track usage, don't gate on cost** ([2026-05-08 decision](decisions/2026-05-08-claude-code-spend-non-binding.md), amplifies [2026-05-04 uncapped decision](decisions/2026-05-04-claude-code-spend-uncapped.md)). Tier placeholder $20.00 (Pro) retained for record-keeping; actual tier informational only — this row does not gate any decision. |
| Anthropic API usage | n/a | $0.00 | n/a | No separate API account; bridge paused 2026-05-08, so no JSONL feed yet. Subprocess Claude Code runs under the founder's subscription (above). |
| Domain registration | n/a | $0.00 | n/a | Not yet registered. |
| Slack | free tier | $0.00 | n/a | Thinktanktech workspace; founder + 5 bot apps planned; [setup paused 2026-05-08](decisions/2026-05-08-bridge-slack-integration-paused.md). |
| Other | — | $0.00 | n/a | — |
| **Total** | | **$20.00** | | _Claude Code subscription line is informational only per [2026-05-08 decision](decisions/2026-05-08-claude-code-spend-non-binding.md); the total reflects placeholder Pro tier and does not gate any decision. All other categories at $0._ |

## Update protocol

**Frequency.** Monthly, on or before the 5th of each month for the prior month's total. Catches reconciliation drift between bridge `estimated_usd` and Anthropic's actual invoice (typically lands the 1st–3rd of the following month).

**Steps.**

| Step | Owner | Trigger |
|---|---|---|
| 1. Append the new month's section template at the top of the page | CEO | Reminded by the audit-dashboard (Phase 2) or CTO (Phase 1, manual) |
| 2. Pull `total_estimated_usd` for the month from the JSONL via the audit-dashboard generator | CTO | Generated on demand via `python scripts/audit_dashboard.py --start <YYYY-MM>-01 --end <YYYY-MM-end>` (when bridge is live) |
| 3. Enter the Claude Code subscription line | CEO | Per founder's confirmed subscription tier |
| 4. Enter any new domain / Slack / vault / Other line items | CEO | When the founder commits the spend |
| 5. Reconcile estimated vs. actual on the Anthropic API row | CEO | When Anthropic's monthly console export arrives |
| 6. Mark `Reconciled?` per row to the date reconciliation completed | CEO | Per row |

**Mismatch handling.** If `estimated_usd` differs from the Anthropic invoice by more than 10%, the CEO files a CTO action to investigate. Common causes: new model not in `bridge/config/pricing.yaml`; unaccounted-for cache token class; subscription discount applied at the API level. Either fix and bump the pricing.yaml version, or note the variance in the row's "Notes" column permanently.

**Pre-spend approval check.** When adding any non-zero row that wasn't previously approved, the CEO must reference the founder approval in the Notes column (decision file or founder-asks thread). Per [`rules/rules.md`](rules/rules.md), spend without recorded founder approval is not allowed (Claude Code is the carve-out — uncapped on approval but still recorded here).

**Domain amortization.** The annual registrar fee is **lump-summed in the month registration occurs**, not amortized across 12 months. Lump-sum is honest about when the spend hit; amortization only buys smoother monthly numbers and we don't have enough volume to need them. Revisit if cumulative spend passes ~$500 and monthly smoothness becomes useful for trend reading.

## Maintainer

- **Page steward:** CEO. Only the CEO writes to `company/wiki/`.
- **Data feed (Anthropic API row):** CTO, via the audit-dashboard generator reading `company/raw/audit/spend/YYYY-MM.jsonl` — once the bridge is live. Currently paused.
- **Manual entries (subscription, domain, Slack, Other):** CEO. Driven by founder confirmation of actual spend events.

## When this page changes

- **New spend category appears** (e.g. founder approves a Bitwarden paid tier, or a paid analytics tool). CEO adds a row in the current month's block. Categories never disappear — they go to $0 if dropped, with a Notes-column annotation explaining when and why.
- **A model is added or repriced.** No update here; update `bridge/config/pricing.yaml` instead. The change reflects in the next monthly Anthropic-API row total.
- **The reconciliation cadence changes.** Update the "Update protocol" section above. Bump the page's `version` in frontmatter.
- **Founder approves a new spend envelope.** Add a top-of-page "Spend envelope" section noting current limit + decision file. The monthly total row's color/flag (TBD when the dashboard generator covers this) lights up if the running total approaches the envelope.
- **Bridge resumes from pause.** Revise the Anthropic API row guidance to reflect live JSONL feed; revise the Phase-1-invocations convention if Phase-1 spend should split out from subscription.

## Publication history

### v1 — 2026-05-08 (CEO)
- Published from CTO source draft `agents/cto/wiki/projects/agent-comms-infra/specs/spend-ledger-canonical.md` (v0.1, 2026-05-05).
- Five open issues from the draft resolved in this publication: (1) domain amortization → lump-sum; (2) subscription tier → Pro $20 placeholder pending founder confirmation; (3) per-agent breakdown → one aggregated Anthropic API row, dashboard handles splits; (4) reconciliation tracking → per-row column; (5) Phase-1 orchestrator-mediated invocations → implicit in subscription line, indefinite posture given bridge pause.
- 2026-05 month section initialized with $20.00 placeholder total (Claude Code Pro), all other categories $0.00.
- Subscription tier confirmation queued to founder as a low-priority operational ask.

### Amendment — 2026-05-08 (CEO) — Claude Code subscription line reframed as informational
- Amended the Claude Code subscription row's Notes column and Total-row note per the [2026-05-08 Claude Code spend non-binding decision](decisions/2026-05-08-claude-code-spend-non-binding.md). Founder verbatim ([round 6](../../agents/ceo/raw/founder-answers-round-6-2026-05-08.md)): "we have plenty of claude code tokens, don't worry." The subscription line continues to record actual spend (disclosure principle preserved from the [2026-05-04 uncapped decision](decisions/2026-05-04-claude-code-spend-uncapped.md)) but does not gate any decision on cost. Reconciliation column on this row set to `n/a` — there is nothing to reconcile against a non-binding budget. Frontmatter `related_decisions` extended with the new decision. No structural change to the page; one-line edit on the table row plus the Total-row note plus this amendment entry. Founder queue item #10 closes; the placeholder tier reading $20 (Pro) stays in place as a record keeping convention.
