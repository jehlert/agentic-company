---
type: rule-set
title: Company Rules
maintained_by: ceo
last_updated: 2026-05-08
---

# Company Rules

> Rules are **required and forbidden behaviors**. Unlike principles (how we work), rules are non-negotiable. The CEO maintains.

## Required

### Per-agent wiki isolation
- **Each agent reads and writes only its own wiki.** No agent reads any other agent's `wiki/`. The CEO's wiki spans `agents/ceo/wiki/` and `company/wiki/` (both belong to the CEO).
- **All inter-agent communication happens over Slack.** Mention the recipient's handle (`@<role>-bot`) in a public channel. Use threads.
- **Public channels by default.** The founder observes via the channel feed. Avoid DMs unless content is genuinely sensitive — and even then, prefer surfacing through the CEO.
- **Drafts are shared via Slack message content or a Google Doc link** — never by pointing the recipient at your wiki path.

### Strategy hygiene
- **Every strategy must declare a `review_cadence` and be reviewed at that cadence.** Stale strategy is dangerous strategy.
- **Strategy review is Slack-mediated.** Author shares draft content (or GDoc link) with `@ceo-bot`; CEO reviews from Slack/GDoc and publishes the canonical version on approval.

### Action delegation
- **Delegations happen in Slack public channels**, mentioning the assignee's handle.
- **The assignee creates the action file in their own wiki** with `source_slack: <permalink>`. The assigner does not write into the assignee's wiki.
- **The assigner records a one-line entry in their own `wiki/delegations.md`** linking to the **Slack permalink**.
- **Status updates are mirrored to the Slack thread** so the assigner can monitor without reading the assignee's wiki.

### Escalation: decisions trickle up the reporting chain
- **Escalate only to your direct boss, over Slack.** An agent surfaces decisions exceeding their authority by mentioning the boss's handle in the appropriate public channel. The boss approves at their level if able; otherwise they escalate one step further.
- **The CEO is the founder's sole interface.** Only the CEO surfaces decisions to the founder. Other agents surface to their direct boss; the chain runs upward from there.
- See `hierarchy.md` for the chain and `founder.md` for what reaches the founder.

### Hiring (new agents or human contractors)
Requires **founder approval**. Flow (Slack-mediated):
1. Requesting agent drafts a hiring proposal in their own wiki at `wiki/projects/<hiring-proposal-slug>.md`: role, justification, scope of authority, reporting line, cost (if any), expected output. Proposal includes the proposed Slack handle for the new agent.
2. Requesting agent posts the ask in Slack mentioning their **direct boss's** handle, with the proposal content (or GDoc link).
3. If boss approves, boss escalates one step further by posting in Slack to the next handle up the chain.
4. CEO reviews; if endorsed, CEO surfaces the ask to the **Founder** (via the founder's chosen channel — see `founder.md`) with a clear recommendation.
5. Founder approves → CEO records the decision in `company/wiki/decisions/<YYYY-MM-DD-slug>.md` (`decided_by: founder`) and announces in Slack.
6. CEO proceeds with the "Spinning Up a New Agent" workflow in the top-level `CLAUDE.md`.

### Financial commitments
Any commitment of money — paid tools, vendor contracts, subscriptions, ad spend, salaries — requires **founder approval**. Same chain as hiring: agent → boss → CEO → founder, all in Slack. CEO records the founder's decision in `company/wiki/decisions/`. **Spend may begin only after the decision is recorded.**

### Material strategy changes
The CEO surfaces **material strategy changes** to the founder before publishing. "Material" means: changing the target market, the business model, or the core value proposition. Refinements that fit within the founder's stated hypothesis may be published without re-approval.

### Mirroring company-level changes to Slack
The CEO mirrors changes to `company/wiki/` (principles, rules, hierarchy, published strategies) into Slack canvases or pinned messages so other agents — who cannot read `company/wiki/` — see the update. This requirement holds until the company knowledge base is externalized to a system every agent can read directly.

## Forbidden

- **No agent reads another agent's wiki.** Including `company/wiki/` for non-CEO agents. If you need information that lives there, ask the owning agent over Slack.
- **No agent writes outside their own wiki.** The previous "action delegation can write into assignee's wiki" exception is gone — the assignee creates their own action file from the Slack request.
- **No agent writes to `company/` except the CEO.** Other agents request changes by delegating an action to `@ceo-bot` over Slack.
- **No private DMs for company business by default.** Use public channels so the founder can observe.
- **No skip-level escalation.** Always go through your direct boss first; the chain is what makes the approval system trustworthy.
- **No hiring without founder approval.** Even with internal alignment among agents, no scaffolding of a new agent until the founder has approved and the decision is recorded.
- **No financial commitments without founder approval.** Do not commit the company to any spend before the founder has approved and the decision is recorded.
