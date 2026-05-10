---
type: spec
title: Spend Ledger — CEO Publication Draft
owner: cto
status: published
version: 0.1
intended_destination: ../../../../../company/wiki/spend-ledger.md
published_to: ../../../../../company/wiki/spend-ledger.md
created: 2026-05-05
updated: 2026-05-08
related_specs:
  - ./model-spend-ledger.md
related_decisions:
  - ../../../../../company/wiki/decisions/2026-05-04-claude-code-spend-uncapped.md
  - ../../../../../company/wiki/decisions/2026-05-04-audit-layer.md
related_strategies:
  - ../../../strategies/technology-strategy.md
  - ../../../../../company/wiki/strategies/company-strategy.md
tags: [spec, ledger, spend, ceo-publishable, published]
---

# Spend Ledger — CEO Publication Draft

> **Purpose of this file.** This is the CTO's draft of the canonical
> `company/wiki/spend-ledger.md` for the CEO to publish. The spend ledger is
> a CEO-stewarded artifact (per `company/CLAUDE.md` — only the CEO writes
> under `company/wiki/`). The CTO drafts; the CEO publishes. When published,
> the CEO should set `maintained_by: ceo` in the frontmatter and add a
> `source_draft: ../../agents/cto/wiki/projects/agent-comms-infra/specs/spend-ledger-canonical.md`
> back-link.

## Why this exists

Per the [Company Strategy v3](../../../../../company/wiki/strategies/company-strategy.md) the
KPI **"cumulative founder-approved external spend tracked monthly"** must be
defensible with real numbers, not estimates. The
[Audit-Layer decision](../../../../../company/wiki/decisions/2026-05-04-audit-layer.md)
named git-committed JSONL as the firehose; this wiki page is its
human-readable summary. Per the
[Claude-Code spend uncapped decision](../../../../../company/wiki/decisions/2026-05-04-claude-code-spend-uncapped.md),
Claude Code spend is an explicit carve-out: uncapped within the bridge build
period; recorded here for transparency, not for budget enforcement.

The ledger answers two questions, fast:

1. *"How much have we spent this month, total, broken down by category?"*
2. *"Did any single category cross the founder-approved spend envelope?"*

Everything else (per-agent breakdowns, per-call latency, per-model cost) lives
in the [audit-dashboard](../../agents/cto/wiki/projects/agent-comms-infra/specs/audit-dashboard.md)
HTML output and the JSONL firehose. **This page is the executive summary.**

## Sources of spend

The bridge tracks four canonical spend categories. Each row in the monthly
table below is one category. Anything that doesn't fit becomes a fifth
catch-all "Other" row.

| Category | Source | Granularity | Captured by |
|---|---|---|---|
| **Claude Code subscription** | Founder's monthly Claude Pro / Max / Team subscription. Currently `founder-personal` per the [Anthropic-account question](../../agents/cto/wiki/strategies/technology-strategy.md). | Monthly flat fee | Manually entered (one row per month) |
| **Anthropic API usage** | Future `company-anthropic` account if/when the founder approves a company-standalone account. Until then, $0/mo. | Per call | Auto-populated from `company/raw/audit/spend/YYYY-MM.jsonl` (one row per `model_call` audit), aggregated to a monthly total |
| **Domain registration** | Annual registrar fee once a domain is registered. Pre-registration: $0. | Annual amortized monthly, or annual line | Manually entered the month registration occurs; either lump-sum that month or split across 12 months — TBD; see "Update protocol" below |
| **Slack** | Free tier through 2026-07-01 first cut per the substrate decision. If/when upgraded to Pro for retention/audit reasons, monthly per-active-user fee. | Monthly | Manually entered the month upgrade occurs |
| **Other** | Vault SaaS (Bitwarden free → paid tier later), VM/hosting, etc. Each line item explicitly named. | Per occurrence | Manually entered |

## Monthly attribution table

The canonical table aggregates by month, with one row per category. New months
are inserted at the top so the latest period is visible without scrolling.

```markdown
## YYYY-MM

| Category | Source | USD | Reconciled? | Notes |
|---|---|---:|:---:|---|
| Claude Code subscription | founder-personal | $X.XX | YYYY-MM-DD or no | Plan tier; any usage notes |
| Anthropic API usage | <account> | $Y.YY | YYYY-MM-DD or no | N model calls; mean $Z |
| Domain registration | <registrar> | $0.00 | n/a | Not yet registered |
| Slack | free tier | $0.00 | n/a | <users> active |
| Other — <item> | <vendor> | $W.WW | YYYY-MM-DD or no | One-line context |
| **Total** | | **$T.TT** | | |
```

The Anthropic API row's USD value is the sum of `estimated_usd` across all
JSONL records in the month, aggregated by `agent_role` underneath the table
when useful (drilldown to the audit dashboard for the per-agent view).

### Worked example (illustrative — fill in when 2026-05 closes)

```markdown
## 2026-05

| Category | Source | USD | Reconciled? | Notes |
|---|---|---:|:---:|---|
| Claude Code subscription | founder-personal | $20.00 | no | Pro tier; bridge build period; spend uncapped per 2026-05-04 decision |
| Anthropic API usage | n/a | $0.00 | n/a | Subprocess Claude Code only; no separate API account |
| Domain registration | n/a | $0.00 | n/a | Not yet registered |
| Slack | free tier | $0.00 | n/a | Thinktanktech workspace; 1 founder + 5 bots |
| Other | — | $0.00 | n/a | — |
| **Total** | | **$20.00** | | |
```

## Update protocol

**Frequency.** Monthly, on or before the 5th of each month for the prior
month's total. Catches reconciliation drift (the `estimated_usd` figures from
the JSONL get re-checked against Anthropic's actual invoice once it lands —
typically the 1st–3rd of the following month).

**Who does what.**

| Step | Owner | Trigger |
|---|---|---|
| 1. Append the new month's section template at the top of the page | CEO | Reminded by the audit-dashboard tool's monthly summary email/Slack post (Phase 2) or by the CTO (Phase 1) |
| 2. Pull `total_estimated_usd` for the month from the JSONL via the audit-dashboard generator | CTO | Generated on demand via `python scripts/audit_dashboard.py --start <YYYY-MM>-01 --end <YYYY-MM-end>` |
| 3. Enter the Claude Code subscription line ($20 Pro tier or current rate) | CEO | Once the founder confirms the actual subscription level |
| 4. Enter any new domain / Slack / vault / Other line items | CEO | When the founder commits the spend |
| 5. Reconcile estimated vs. actual | CEO | When Anthropic's monthly console export arrives |
| 6. Mark `Reconciled?` column to the date reconciliation completed | CEO | Per row |

**Mismatch handling.** If `estimated_usd` differs from the Anthropic invoice
by more than 10%, the CEO files a CTO action to investigate. Common causes:
new model not in `bridge/config/pricing.yaml`; unaccounted-for cache token
class; subscription discount applied at the API level. Either fix and bump
the pricing.yaml version, or note the variance in the row's "Notes" column
permanently.

**Pre-spend approval check.** When adding any non-zero row that wasn't
previously approved, the CEO must reference the founder approval in the
Notes column (decision file or founder-asks Slack thread). Per the
[`rules/rules.md`](../../../../../company/wiki/rules/rules.md) escalation
protocol, spend without recorded founder approval is not allowed.

## Maintainer

- **Page steward:** CEO. Only the CEO writes to `company/wiki/`.
- **Data feed (Anthropic API row):** CTO, via the audit-dashboard generator
  reading `company/raw/audit/spend/YYYY-MM.jsonl`. This is automated to the
  extent that the CTO regenerates the dashboard monthly; the values get
  copy-pasted into this page.
- **Manual entries (subscription, domain, Slack, Other):** CEO. Driven by
  founder confirmation of actual spend events.

## When this page should change

- **New spend category appears** (e.g. founder approves a Bitwarden paid
  tier, or a paid analytics tool). CEO adds a row in the current month's
  block. Categories never disappear — they go to $0 if dropped, with a
  Notes-column annotation explaining when and why.
- **A model is added or repriced.** No update here; update
  `bridge/config/pricing.yaml` instead. The change reflects in the next
  monthly Anthropic-API row total.
- **The reconciliation cadence changes.** Update the "Update protocol"
  section above. Bump the page's `version` in frontmatter.
- **Founder approves a new spend envelope.** Add a top-of-page
  "Spend envelope" section noting current limit + decision file. The
  monthly total row's color/flag (TBD when the dashboard generator covers
  this) lights up if the running total approaches the envelope.

## Frontmatter that the CEO should publish with

```yaml
---
type: ledger
title: Model-Spend Ledger
maintained_by: ceo
data_feed_owner: cto
source_draft: ../../agents/cto/wiki/projects/agent-comms-infra/specs/spend-ledger-canonical.md
status: active
version: 1
created: <date of CEO publication>
updated: <date of CEO publication>
review_cadence: monthly
related_decisions:
  - decisions/2026-05-04-claude-code-spend-uncapped.md
  - decisions/2026-05-04-audit-layer.md
related_specs:
  - ../agents/cto/wiki/projects/agent-comms-infra/specs/model-spend-ledger.md
tags: [ledger, spend, observability]
---
```

## Open issues for the CEO to resolve before publication

1. **Domain amortization.** Annual registrar fee — split across 12 months as
   a recurring row, or single lump-sum the month it occurred? Recommend
   **lump-sum the month registered** for now; revisit when the
   founder-approved spend envelope passes ~$500 cumulative and we want
   smoother monthly numbers.
2. **Subscription tier.** This draft assumes **$20/mo Pro**. Founder may be
   on Max ($100/mo) or Team ($25/seat). Resolve before the first
   2026-05 monthly close.
3. **Per-agent breakdown placement.** Two options: (a) collapse all five
   agents into one Anthropic-API row and link to the dashboard for
   per-agent splits; (b) one row per agent. Recommend **(a)** until per-agent
   spend variance demands otherwise — the 5-row table stays scannable.
4. **Reconciled-or-not column or section.** Two options: (a) `Reconciled?`
   per-row column as drafted; (b) a single "Reconciled through YYYY-MM-DD"
   line at the top of each month's section. Recommend **(a)**; lets the
   manual rows mark `n/a` and the API row mark a real date.
5. **Whether to include Phase-1 orchestrator-mediated invocations.**
   These are CTO/CEO subagent invocations made under the founder's
   personal Claude Code subscription; today they don't appear in the
   bridge JSONL because there's no bridge yet. Recommend the
   **subscription line item covers these implicitly until the bridge is
   live** (around 2026-06-01). After that, every model call should go
   through the bridge and appear in the JSONL — Phase-1 spend collapses
   into the subscription cost only.

The CEO can resolve any of these in published form, or push them back as
follow-up CTO actions before publishing.
