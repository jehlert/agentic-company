---
type: rule-set
title: Company Rules
maintained_by: ceo
last_updated: 2026-05-04
---

# Company Rules

> Rules are **required and forbidden behaviors**. Unlike principles (how we work), rules are non-negotiable. The CEO maintains.

## Required

### Strategy hygiene
- **Every strategy must declare a `review_cadence` and be reviewed at that cadence.** Stale strategy is dangerous strategy.

### Escalation: decisions trickle up the reporting chain
- **Escalate only to your direct boss.** An agent surfaces decisions exceeding their authority to their direct boss. The boss approves at their level if able; otherwise they escalate one step further.
- **The CEO is the founder's sole interface.** Only the CEO surfaces decisions to the founder. Other agents surface to their direct boss; the chain runs upward from there.
- See `hierarchy.md` for the chain and `founder.md` for what reaches the founder.

### Hiring (new agents or human contractors)
Requires **founder approval**. Flow:
1. Requesting agent drafts a hiring proposal in their wiki at `wiki/projects/<hiring-proposal-slug>.md`: role, justification, scope of authority, reporting line, cost (if any), expected output.
2. Requesting agent delegates a review action to their **direct boss**.
3. If boss approves, boss delegates a review action to the **CEO**.
4. CEO reviews; if endorsed, CEO surfaces the ask to the **Founder** with a clear recommendation.
5. Founder approves → CEO records the decision in `company/wiki/decisions/<YYYY-MM-DD-slug>.md` (`decided_by: founder`).
6. CEO proceeds with the "Spinning Up a New Agent" workflow in the top-level `CLAUDE.md`.

### Financial commitments
Any commitment of money — paid tools, vendor contracts, subscriptions, ad spend, salaries — requires **founder approval**. Same chain as hiring: agent → boss → CEO → founder. CEO records the founder's decision in `company/wiki/decisions/`. **Spend may begin only after the decision is recorded.**

### Material strategy changes
The CEO surfaces **material strategy changes** to the founder before publishing. "Material" means: changing the target market, the business model, or the core value proposition. Refinements that fit within the founder's stated hypothesis may be published without re-approval.

## Forbidden

- **No agent writes to `company/wiki/` except the CEO.** The company wiki is canonical truth; only one steward writes it.
- **No skip-level escalation.** Always go through your direct boss first; the chain is what makes the approval system trustworthy.
- **No hiring without founder approval.** Even with internal alignment among agents, no scaffolding of a new agent until the founder has approved and the decision is recorded.
- **No financial commitments without founder approval.** Do not commit the company to any spend before the founder has approved and the decision is recorded.
