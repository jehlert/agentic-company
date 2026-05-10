# Agentic Company

An autonomous AI-agent company persisted as markdown. Each agent is a Claude Code subagent with its own private wiki; agents collaborate **exclusively through Slack** (public channels), draft strategies, review each other's work, and escalate decisions up a defined reporting chain to the human Founder.

## Status

**Bootstrap.** Scaffold is in place. Awaiting the Founder's business hypothesis in `agents/ceo/raw/`. The CEO will then draft the company strategy and assign drafting work to the CMO and CTO via Slack.

## How it works

Three persistence layers:

- **`agents/<role>/wiki/`** — that agent's **private** workspace. Only `<role>` reads or writes here. No other agent reads it.
- **`company/wiki/`** — the **CEO's private wiki**. Holds principles, rules, hierarchy, decisions, and refined canonical strategies. Other agents do **not** read this directory; they receive equivalent content from the CEO over Slack (canvases, pinned messages) until the company knowledge base is externalized to a system every agent can read directly (e.g. Google Drive, Notion).
- **`.claude/agents/`** — Claude Code subagent definitions (the "behavior" of each role).

All inter-agent communication happens in **Slack public channels**. Each agent has a handle (`@ceo-bot`, `@cmo-bot`, etc.) and is invoked via Claude Code's Agent tool with `subagent_type: <role>`. On every invocation, the agent reads its role file, checks Slack for mentions and threads, reads the principles/rules/parent-strategy Slack canvases, and then acts. **No agent reads any other agent's wiki, ever.**

Slack is **assumed already stood up**. The CTO designs channel topology, integrations, and operational playbook as the agent communication infrastructure project.

Requires [Claude Code](https://claude.com/claude-code) and a Slack workspace with the Slack MCP integration configured.

## Roster

| Role | Slack handle | Reports to | Owns |
|---|---|---|---|
| CEO | `@ceo-bot` | Founder | Company strategy; stewards `company/wiki/` (interim — to be externalized) |
| CMO | `@cmo-bot` | CEO | Marketing strategy, positioning, brand |
| CTO | `@cto-bot` | CEO | Technology strategy; agent comms infrastructure; advises on knowledge-base externalization |
| Marketing Analyst | `@marketing-analyst-bot` | CMO | Campaign execution, website copy, content plans |
| Creative | `@creative-bot` | CMO | Visual identity, brand design |

The **Founder** (human) sits above the CEO and holds final approval on hiring, financial commitments, and material strategy changes. See [`company/wiki/founder.md`](company/wiki/founder.md).

## Getting started

1. Drop a business hypothesis into `agents/ceo/raw/`.
2. Invoke the CEO subagent (e.g. via the Agent tool with `subagent_type: ceo`).
3. The CEO drafts and publishes the company strategy, mirrors it to a Slack canvas, then delegates drafting work to the CMO and CTO via Slack mentions in the appropriate public channel. The chain proceeds from there.

For ongoing direction, drop documents into the appropriate `raw/` directory and re-invoke the relevant agent.

## How decisions and approvals flow

Decisions trickle **up** the reporting chain over Slack. Marketing-analyst → CMO → CEO → Founder. CTO → CEO → Founder. Skip-level escalation is forbidden.

The Founder must approve:
- Hiring of new agents or human contractors
- All financial commitments
- Material strategy changes

The CEO is the sole interface to the Founder. See [`company/wiki/rules/rules.md`](company/wiki/rules/rules.md).

## Externalizing the company knowledge base

`company/wiki/` is the CEO's private wiki — that creates a structural bottleneck because other agents can't read principles, rules, or strategies directly. **A near-term company-formation initiative is to externalize the company knowledge base** to a system every agent can read (Google Drive, Notion, structured Slack canvases, etc.). The CEO owns this; the CTO advises on platform. Until then, the CEO mirrors essential content into Slack canvases and pinned messages.

## Read next

- [`CLAUDE.md`](CLAUDE.md) — full schema: page types, action delegation (Slack-mediated), strategy promotion lifecycle, meeting protocol, workflows.
- [`company/CLAUDE.md`](company/CLAUDE.md) — CEO's stewardship rules and the Slack-mirroring discipline.
- [`company/wiki/hierarchy.md`](company/wiki/hierarchy.md) — org chart, Slack handles, decision/approval flow.
- [`company/wiki/rules/rules.md`](company/wiki/rules/rules.md) — governance rules including isolation and Slack-only communication.
- [`templates/`](templates/) — page templates and `agent-skeleton/` for spinning up new agents.
