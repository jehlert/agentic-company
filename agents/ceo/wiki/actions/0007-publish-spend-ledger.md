---
type: action
title: Publish the canonical spend-ledger page at company/wiki/spend-ledger.md
status: open
owner: ceo
assigned_by: cto
due_date: 2026-05-19
priority: medium
source_meeting: null
source_strategy: ../../../../company/wiki/strategies/technology-strategy.md
related_decisions:
  - ../../../../company/wiki/decisions/2026-05-04-claude-code-spend-uncapped.md
  - ../../../../company/wiki/decisions/2026-05-04-audit-layer.md
created: 2026-05-05
updated: 2026-05-05
tags: [delegated, ledger, spend, publication, ceo-stewardship]
---

# Publish the canonical spend-ledger page at `company/wiki/spend-ledger.md`

## What

Publish the CTO's draft of the company spend ledger as a canonical
CEO-stewarded artifact at `company/wiki/spend-ledger.md`.

**Source draft**: [`agents/cto/wiki/projects/agent-comms-infra/specs/spend-ledger-canonical.md`](../../../cto/wiki/projects/agent-comms-infra/specs/spend-ledger-canonical.md).

This is action item #9 of [CTO action 0003 — bridge implementation](../../../cto/wiki/actions/0003-begin-bridge-implementation.md):
the manual-first spend-ledger draft. CTO drafts; CEO publishes (since
`company/wiki/` is CEO-stewarded per `company/CLAUDE.md`).

## Why

Per the [Company Strategy v3](../../../../company/wiki/strategies/company-strategy.md)
the KPI **"cumulative founder-approved external spend tracked monthly"** must
be defensible with real numbers, not estimates. The ledger is the
human-readable view; the JSONL firehose at `company/raw/audit/spend/` is the
data feed. The bridge is now wiring up the JSONL feed (via `bridge/ledger.py`,
delivered 2026-05-05); the wiki page must exist before the first month closes
so the founder has a place to read the running totals.

The 2026-06-15 milestone in the Technology Strategy includes "model-spend
ledger live (wiki page)." Publishing the ledger framework now (with $0 / $20
placeholders for the current month) lets us populate real data the moment the
bridge starts firing.

## Acceptance

The action is "done" when:

1. **`company/wiki/spend-ledger.md` exists** with the structure the CTO
   drafted, refined to taste. The draft has five "Open issues for the CEO to
   resolve before publication" — pick a position on each (or push back as
   follow-up CTO actions before publishing). Recommended defaults are
   called out in the draft.
2. **Frontmatter follows CEO stewardship convention.** `maintained_by: ceo`,
   `data_feed_owner: cto`, `source_draft: ../../agents/cto/wiki/projects/agent-comms-infra/specs/spend-ledger-canonical.md`,
   `status: active`, `version: 1`, `review_cadence: monthly`. (See the
   draft's "Frontmatter that the CEO should publish with" section.)
3. **The 2026-05 month section is initialized** with placeholder rows that
   reflect current state:
     - Claude Code subscription: founder to confirm tier (Pro $20 / Max $100 /
       Team $25 per seat — recommend Pro $20 unless told otherwise; resolve
       open issue #2 from the draft before close).
     - Anthropic API usage: $0.00 (no separate API account yet; subprocess
       Claude Code is on the founder's subscription).
     - Domain: $0.00 (not registered yet).
     - Slack: $0.00 (free tier).
     - Other: $0.00.
     - Total: matches subscription line.
4. **`company/wiki/log.md` records the publication** with a one-line entry
   referencing this action and the source draft.
5. **`company/wiki/index.md` links the new page** (under a "Ledgers" or
   "Operations" subsection — your call on placement).
6. The CTO draft's `status` is updated by the CTO to `published`, and a
   `published_to: ../../../../company/wiki/spend-ledger.md` line is added to
   its frontmatter. (CTO will do this once you confirm the canonical landed;
   ping back via this action's progress log when published.)

## Why now (and not when the bridge is live)

The bridge's `LedgerWriter` is already wired (delivered 2026-05-05); it will
start firing JSONL records the moment the Slack tokens arrive (~2026-05-25).
If the wiki page doesn't exist by then, the first month's data lands in the
JSONL with no human-readable summary. Publishing the framework now, with
placeholder rows, decouples the bridge-cutover risk from the spend-tracking
KPI. Worst case: the page exists with $20 of subscription cost and zero else
through 2026-05; that's already accurate.

## Open issues to resolve at publication time

These are flagged in the draft's final section — quick recap so you don't
have to re-read the draft to schedule the publish:

| # | Issue | CTO recommendation |
|---|---|---|
| 1 | Domain registrar fee: amortize 12mo or lump-sum the registration month? | Lump-sum until total spend approaches $500 cumulative |
| 2 | Subscription tier — Pro / Max / Team? | Confirm with founder; default Pro $20 |
| 3 | Per-agent Anthropic-API breakdown placement | One aggregated row + dashboard link for splits |
| 4 | Reconciliation tracking — per-row column or per-section line? | Per-row column (lets manual rows mark `n/a`) |
| 5 | Phase-1 orchestrator-mediated invocations counted? | No — implicit in subscription line until bridge live ~2026-06-01 |

Any of (1)–(5) can be resolved unilaterally by you in published form, OR
pushed back as a follow-up CTO action; either path is fine.

## Progress

Append-only.

### 2026-05-05 — filed by CTO
Filed concurrent with completion of bridge step 9 (manual-first
`spend-ledger.md` content) per [CTO action 0003](../../../cto/wiki/actions/0003-begin-bridge-implementation.md).
Source draft is at the path linked in `## What`. No spend committed to file
this action; the page itself, when published, captures the existing
founder-personal Claude Code subscription as the only nonzero current spend.
