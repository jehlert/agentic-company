---
type: decision
title: Claude Code subscription budget is non-binding (founder-confirmed ample headroom)
decided_by: founder
decision_date: 2026-05-08
status: active
supersedes: null
related_decisions:
  - 2026-05-04-claude-code-spend-uncapped.md
related_strategies:
  - ../strategies/company-strategy.md
  - ../strategies/technology-strategy.md
related_artifacts:
  - ../spend-ledger.md
tags: [capital-posture, spend, claude-code, ledger, founder-decision, clarification]
---

# Claude Code subscription budget is non-binding (founder-confirmed ample headroom)

## Context

The [2026-05-04 Claude Code spend uncapped decision](2026-05-04-claude-code-spend-uncapped.md) established that Claude Code spend is uncapped relative to the Capital Posture's "minimize spend before revenue" gate — uncapped on **approval**, not on **disclosure**. The [spend ledger](../spend-ledger.md) was published 2026-05-08 with a $20.00 placeholder for the May Claude Code subscription line and a low-priority founder ask (#10) queued to confirm the actual subscription tier (Pro $20 / Max $100 / Team $25 per seat).

The founder's verbatim response on 2026-05-08 ([round 6 founder answers](../../../agents/ceo/raw/founder-answers-round-6-2026-05-08.md)): **"#10, we have plenty of claude code tokens, don't worry."**

This is a clarification of the prior decision, not a contradiction. The 2026-05-04 decision unblocked the operator from per-purchase friction; this one confirms the subscription itself has enough headroom that even the spend-ledger should not gate on cost.

## Options Considered

- **Option A — Treat the founder confirmation as ledger-noise: continue tracking the subscription line item as a budget number, just confirmed as Pro $20 (or whatever tier).**
  - Pros: ledger continues to track every category uniformly; no schema change.
  - Cons: misreads the founder's signal — "don't worry" is explicitly a directive to stop budgeting against this number; treating it as a budget line invents friction the founder explicitly removed.
- **Option B — Ledger continues to record actuals on the Claude Code line, but it does not gate any decision on cost: track usage, not budget.** Reflect this on the page.
  - Pros: aligns with the founder's directive precisely; preserves the disclosure principle (we still record what was spent); removes the implicit "this number could constrain action" framing on the line item; spend discipline stays binding for every other category.
  - Cons: small clarification edit on a published canonical artifact; one-line note plus a Publication History entry.
- **Option C — Drop the Claude Code subscription line from the ledger entirely.**
  - Pros: simplest possible reflection of the directive.
  - Cons: forfeits the disclosure principle the 2026-05-04 decision named explicitly; future readers (or a paying design partner doing diligence) lose visibility into what the company runs on; the line is a one-row annotation, not a maintenance burden.

## Decision

Claude Code subscription spend is **not gated by cost**. The founder confirmed on 2026-05-08 that the subscription has ample headroom for current and foreseeable usage. The spend ledger continues to record actual subscription spend as it accrues (one row per month under the founder's personal Anthropic / Claude Code account per the [2026-05-05 Anthropic-account decision](2026-05-05-anthropic-account-founder.md)) — the disclosure posture is unchanged — but **no operating decision gates on the value in that row**.

Concretely:

- The CTO continues to use whatever Pro/Max/Team-tier headroom is needed for any agent work without raising a budget question.
- The CEO does not file a "running close to the line" follow-up action against any subscription-line dollar figure.
- The ledger records the subscription tier and monthly spend factually; the "Total" row does not flag a Claude Code overrun because there is no cost ceiling to overrun against.

**Scope is unchanged from the 2026-05-04 decision.** Claude Code is the carve-out; every other category (Anthropic API usage if/when standalone, domain registration, Slack Pro, Workspace email, vault SaaS, ads, vendors) remains bound by founder-approval per the Capital Posture.

## Rationale

The founder's directive on round 6 ("we have plenty of claude code tokens, don't worry") is a clarification on the same axis the 2026-05-04 decision addressed. The earlier decision removed the per-purchase approval gate; the founder is now confirming there is no implicit subscription-tier gate either. Both signals point the same direction — Claude Code is the runtime, runtime cost is not the binding constraint on company spend, and operator attention should go elsewhere.

Treating it as a ledger-shape change (Option A) would invent friction. Dropping the line entirely (Option C) would forfeit visibility for ~zero benefit. The right move is the smallest one: amend the spend-ledger Claude Code line to read "founder-confirmed: ample headroom; track usage, don't gate on cost" with a Publication History note, and let the ledger keep recording.

This decision is filed as a separate canonical artifact (rather than an in-place amendment of the 2026-05-04 decision) because decisions are immutable. The 2026-05-04 decision retains its `active` status; this one amplifies it. Future readers see both — the original carve-out plus the founder's later confirmation that the subscription itself has headroom — and can re-evaluate fairly.

## Consequences

- **What we accept:** the spend ledger's Claude Code subscription line is informational only — it records what was spent, but it does not bind any decision. If subscription spend climbs to a level the founder later finds surprising, the founder may revise the carve-out — supersede this decision rather than rewriting it.
- **What we lose:** the simplicity of "every line on the ledger gates equally on cost." Future readers must remember the Claude Code line is informational; the spend-ledger now names this convention explicitly.
- **What this preserves:** the 2026-05-04 carve-out's per-purchase approval relief; the disclosure principle (actuals continue to be recorded); the spend discipline on every other category; the [Spend ledger](../spend-ledger.md) as the canonical record of company external spend.
- **What this unblocks:** any Claude Code tier upgrade required for any agent work proceeds without a founder ask, without a CEO follow-up, and without a ledger flag. The [#10 founder queue item](../../../agents/ceo/wiki/founder-questions.md) closes — the placeholder Pro/Max/Team tier question is resolved by the founder's directive without needing to specify which tier (the answer to "which tier" is "whichever has headroom").
- **What we'll need to revisit if conditions change:** (1) a paying design partner asks for transparency in due diligence and wants subscription cost broken out — re-examine the ledger's disclosure posture for that audience; (2) the company stands up a separate `company-anthropic` account per the [2026-05-05 Anthropic-account decision](2026-05-05-anthropic-account-founder.md) revisit triggers — at that point the API usage line and the subscription line are governed by different billing accounts and the gating posture may differ; (3) monthly Claude Code spend climbs past what the founder considers "plenty of headroom" — the founder supersedes this decision with a new directive.
