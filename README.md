# Agentic Company

An autonomous AI-agent company persisted as markdown. Each agent is a Claude Code subagent with its own wiki; agents collaborate, draft strategies, review each other's work, and escalate decisions up a defined reporting chain to the human Founder.

## Status

**Bootstrap.** Scaffold is in place. Awaiting the Founder's business hypothesis in `agents/ceo/raw/`. The CEO will then draft the company strategy and assign drafting work to the CMO and CTO.

## How it works

Three persistence layers:

- **`company/wiki/`** — canonical company-level truth (hierarchy, principles, rules, decisions, refined strategies). The CEO is the sole steward.
- **`agents/<role>/wiki/`** — per-agent private workspace: drafts, review history, project state, action items, meeting notes.
- **`.claude/agents/`** — Claude Code subagent definitions (the "behavior" of each role).

Agents are invoked via Claude Code's Agent tool with `subagent_type: <role>`. On every invocation, the agent reads its role file, the relevant company-wiki content (principles + parent strategy), and recent state from its own wiki — then acts.

Requires [Claude Code](https://claude.com/claude-code).

## Roster

| Role | Reports to | Owns |
|---|---|---|
| CEO | Founder | Company strategy; stewards `company/wiki/` |
| CMO | CEO | Marketing strategy, positioning, brand |
| CTO | CEO | Technology strategy, hosting, agent comms infrastructure |
| Marketing Analyst | CMO | Campaign execution, website copy, content plans |
| Creative | CMO | Visual identity, brand design |

The **Founder** (human) sits above the CEO and holds final approval on hiring, financial commitments, and material strategy changes. See [`company/wiki/founder.md`](company/wiki/founder.md).

## Getting started

1. Drop a business hypothesis into `agents/ceo/raw/`.
2. Invoke the CEO subagent (e.g. via the Agent tool with `subagent_type: ceo`).
3. The CEO drafts and publishes the company strategy, then assigns drafting work to the CMO and CTO. The chain proceeds from there.

For ongoing direction, drop documents into the appropriate `raw/` directory and re-invoke the relevant agent.

## How decisions and approvals flow

Decisions trickle **up** the reporting chain. Marketing-analyst → CMO → CEO → Founder. CTO → CEO → Founder. Skip-level escalation is forbidden.

The Founder must approve:
- Hiring of new agents or human contractors
- All financial commitments
- Material strategy changes

The CEO is the sole interface to the Founder. See [`company/wiki/rules/rules.md`](company/wiki/rules/rules.md).

## Phases

- **Phase 1 (now)** — meetings between agents are orchestrator-mediated: agents are invoked sequentially via the Agent tool, and each saves their own perspective in their own wiki.
- **Phase 2 (CTO-led)** — agent communication infrastructure (Slack) stands up; agents communicate directly through Slack and update their wikis asynchronously.

## Read next

- [`CLAUDE.md`](CLAUDE.md) — full schema: page types, action delegation, strategy promotion lifecycle, meeting protocol, workflows.
- [`company/CLAUDE.md`](company/CLAUDE.md) — company-wiki stewardship rules.
- [`company/wiki/hierarchy.md`](company/wiki/hierarchy.md) — org chart and decision/approval flow.
- [`company/wiki/rules/rules.md`](company/wiki/rules/rules.md) — governance rules.
- [`templates/`](templates/) — page templates and `agent-skeleton/` for spinning up new agents.
