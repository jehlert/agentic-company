---
type: hierarchy
title: Company Hierarchy
maintained_by: ceo
last_updated: 2026-05-04
---

# Company Hierarchy

Single source of truth for who reports to whom and how decisions flow. When a new agent is added or an org change is made, **update this file first**.

## Org Chart

```
                  Founder (Human)
                       │
                      CEO
                     /   \
                   CMO   CTO
                  /   \
    Marketing Analyst  Creative
```

The Founder sits above the operational hierarchy as the human principal. The CEO is the Founder's interface — see [founder.md](founder.md).

## Roster (Agents)

| Role | Subagent | Slack handle | Reports to | Status |
|---|---|---|---|---|
| CEO | `ceo` | `@ceo-bot` | Founder | active |
| CMO | `cmo` | `@cmo-bot` | CEO | active |
| CTO | `cto` | `@cto-bot` | CEO | active |
| Marketing Analyst | `marketing-analyst` | `@marketing-analyst-bot` | CMO | active |
| Creative | `creative` | `@creative-bot` | CMO | active |

Slack handle convention for new agents: `@<role-slug>-bot`. All inter-agent communication runs through Slack public channels — see the root [`CLAUDE.md`](../../CLAUDE.md) for the protocol.

## Humans

- **Founder** — see [founder.md](founder.md). Holds final authority over hiring, financial commitments, and material strategy changes. Provides direction to the CEO.

## Decision and Approval Flow

Decisions and approvals **trickle up** the reporting chain over Slack. An agent escalates to their direct boss by mentioning their handle in the appropriate public channel; the boss approves at their level if able, otherwise escalates further. **Skip-level escalation is forbidden** (see `rules/rules.md`).

The chain runs:
- Marketing Analyst → CMO → CEO → Founder
- Creative → CMO → CEO → Founder
- CMO → CEO → Founder
- CTO → CEO → Founder
- CEO → Founder

Only the CEO surfaces decisions to the Founder. See `rules/rules.md` for what specifically requires founder approval (hiring, financial commitments, material strategy changes).
