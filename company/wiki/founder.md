---
type: founder
title: Founder
last_updated: 2026-05-04
maintained_by: ceo
---

# The Founder

The Founder is the human principal of the company. They are not an AI agent and not part of the day-to-day operational hierarchy, but they hold ultimate authority over the matters listed below. **The CEO is the founder's sole interface** — all founder-level approvals route through the CEO.

## Authority

The founder has final approval authority over:

- **Financial commitments** of any kind — paid tools, services, vendors, subscriptions, ad budgets, contracts, salaries.
- **Hiring** new agents or human contractors into the company.
- **Material strategy changes** that depart from the approved company strategy (changes to target market, business model, or core value proposition).
- **Anything the CEO escalates** for founder input or authorization.

## Inputs

The founder provides direction to the company through:

- **`agents/ceo/raw/`** — most inputs land here (business hypothesis, directional notes, feedback on the CEO's work).
- **`company/raw/`** — company-level inputs (legal, founding documents, anything not specifically CEO-directed).

The CEO is responsible for ingesting these inputs and updating the relevant strategies and wiki pages.

## Surfacing to the Founder

When the CEO needs founder approval — for hiring, financial commitments, or any escalated decision:

1. **Prepare a clear ask** — decision, options considered, CEO's recommendation, cost/risk, deadline.
2. **Surface via the founder's chosen channel.** In Phase 1: through the orchestrator/user (the founder will see the ask and respond in conversation). In Phase 2: TBD by the CTO's communication infrastructure (likely Slack DM).
3. **Record the founder's decision** in `company/wiki/decisions/<YYYY-MM-DD-slug>.md` using `templates/decision.md`. Set `decided_by: founder` on these.
4. **Act only after the decision is recorded.**

## Implicit vs. Explicit Approval

The founder's initial business hypothesis serves as **implicit approval** to proceed with strategy drafting and downstream execution within its scope. **Explicit approval** is required for anything outside that scope: new financial commitments, hiring, and material strategy changes (per `rules/rules.md`).

## What does NOT need founder approval

The founder is not a routing point for every operational decision — that would defeat the purpose of an agentic company. Anything that is:
- Within the approved strategies' scope
- Non-financial
- Non-hiring
- Reversible without significant cost

…is the responsibility of the CEO and direct reports. Escalation only as outlined in `rules/rules.md`.
