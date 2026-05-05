---
type: decision
title: Anthropic / Claude Code account stays under the founder
decided_by: founder
decision_date: 2026-05-05
status: active
supersedes: null
related_strategies:
  - ../strategies/technology-strategy.md
  - ../strategies/company-strategy.md
tags: [capital-posture, spend, anthropic, claude-code, billing, founder-decision]
---

# Anthropic / Claude Code account stays under the founder

## Context
The CTO's [Technology Strategy v1](../strategies/technology-strategy.md) Open Question #3 asked whether per-agent model spend should run under the founder's existing Anthropic / Claude Code subscription or under a company-standalone Anthropic account. CEO recommendation in the founder queue (#2) was to stand up a company-standalone account once the model-spend ledger is live (~2026-06-15) or once the bridge-runtime benchmark (2026-06-01) showed SDK winning over subprocess Claude Code.

The bridge implementation (action [`agents/cto/wiki/actions/0003-begin-bridge-implementation.md`](../../../agents/cto/wiki/actions/0003-begin-bridge-implementation.md)) needs an account-of-record so the per-agent bridge config can be wired up. The bridge default has been `billing_account: founder-personal` since the [Claude Code uncapped decision](2026-05-04-claude-code-spend-uncapped.md). Round 4 of the founder queue resolved this question directly.

## Options Considered
- **Option A — Stay on the founder's existing personal Anthropic / Claude Code subscription.** Bridge `billing_account: founder-personal` continues as default. No new account, no new credential surface, no setup work.
  - Pros: zero friction; matches the founder directive on round 4 ("we can keep the claude account under the founder"); honors the [Claude Code uncapped](2026-05-04-claude-code-spend-uncapped.md) carve-out cleanly under one billing relationship; consistent with the Capital Posture's "minimize spend before revenue" outside the explicit Claude Code carve-out — no new SaaS line item.
  - Cons: per-agent attribution stays muddied (founder's personal usage commingles with company usage on the same account); no clean cost-recovery story to a future design partner without untangling the ledger; if revenue lands and the company wants to claim costs against it, the boundary is fuzzy.
- **Option B — Stand up a company-standalone Anthropic account funded by the founder.** New billing account, instrumented through the CTO's model-spend ledger.
  - Pros: clean per-agent attribution; clean cost-recovery story; ledger reads as company-only.
  - Cons: net-new account, new credentials to manage, additional founder setup work; premature given there is no design partner yet; standalone attribution clarity has no consumer at this stage.
- **Option C — Hybrid: keep Claude Code under the founder, stand up company-standalone for any SDK/API path that emerges from the 2026-06-01 benchmark.** Two accounts, split by surface.
  - Pros: limits the standalone account to whatever loses-against-subprocess at the benchmark would have flagged.
  - Cons: more complex than either pure option; if subprocess Claude Code wins the benchmark (CTO's working assumption), the standalone account is created and never used.

## Decision
The Anthropic / Claude Code account stays under the **founder's existing personal subscription** at this stage. The bridge's `billing_account: founder-personal` default is correct and is now confirmed rather than provisional. No company-standalone Anthropic account will be stood up yet.

This applies to both surfaces — Claude Code (the runtime) and any API/SDK calls the bridge ends up making — until and unless a triggering condition below is hit. If the 2026-06-01 bridge-runtime benchmark concludes that the SDK wins over subprocess Claude Code, the account-of-record for those API calls is still the founder's existing account (the founder generates a project API key from that account and supplies it to the bridge config); standalone account creation is not coupled to that benchmark outcome under this decision.

## Rationale
The founder's directive on round 4 ("we can keep the claude account under the founder") is unambiguous and resolves the queue item without conditions. The CEO recommendation to go standalone was forward-looking — clean attribution, clean cost recovery — but neither benefit has a real consumer today: there is no design partner asking to inspect the cost basis, and the model-spend ledger (live ~2026-06-15) can attribute per-agent usage to the founder's account just as cleanly as to a company-standalone one for internal-visibility purposes.

Standing up a standalone account today would consume founder setup time on a problem that does not exist yet. The Capital Posture's "minimize spend before revenue" gate cuts against new accounts that solve future problems. Aligning on the founder's existing subscription is the cheapest, fastest path; revisiting on a real trigger is structurally easy because the bridge just changes one config value when the trigger fires.

This decision is independent of the [Claude Code uncapped decision](2026-05-04-claude-code-spend-uncapped.md): that one removed the approval gate on Claude Code spend; this one names the billing account that spend runs through. Both directions point the same way — keep the runtime moving, do not multiply administrative surface area.

## Consequences
- **What we accept:** the founder's personal Anthropic subscription is the company's de-facto billing account for model spend; per-agent attribution is "founder-account, agent role tag" rather than "company account, agent role tag"; commingling with any non-company usage on the founder's account exists by construction and is solved later.
- **What we lose:** the clean attribution and cost-recovery story a standalone account would have provided once revenue lands or once a design partner asks to see the cost basis. Both deferred consciously.
- **What this unblocks:** the bridge keeps `billing_account: founder-personal` in config without flagging it as TODO; the model-spend ledger when it goes live (~2026-06-15) reports against this account; CTO can complete bridge setup without waiting on account-of-record clarification.
- **What we revisit if conditions change:** revisit when (a) the **first paying design partner** lands — at that point the cost-recovery and attribution-clarity benefits become real and a standalone account is worth standing up; OR (b) **monthly Claude Code spend on the founder's account becomes large enough that attribution clarity matters for internal visibility** independent of any external consumer. Either trigger fires and the CEO surfaces a supersession with a fresh standalone-account ask. Until then, the existing arrangement holds.
