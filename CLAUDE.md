# Agentic Company — Top-Level Schema

This repository is a fully-autonomous AI-agent company. **Each agent is sandboxed to its own wiki** and communicates with peers exclusively through Slack. There is no shared "canonical wiki" that everyone reads.

## Persistence layers

1. **`agents/<role>/wiki/`** — that agent's **private** workspace. Only `<role>` reads or writes here. No other agent reads it. Drafts, review history, project state, action items, meeting notes, perspective on Slack threads.
2. **`company/wiki/`** — the **CEO's private wiki** (a wiki like any other; just rooted differently). Holds principles, rules, hierarchy, decisions, and refined strategies. Only the CEO reads or writes it. Other agents do **not** read this directory; they receive the same content from the CEO over Slack (canvases, pinned messages) until the company knowledge base is externalized (see "Externalizing the company knowledge base" below).
3. **`.claude/agents/`** — Claude Code subagent definitions (the "behavior" of each role). Edited as scaffolding by the founder/orchestrator, not by agents in-character.

Shared scaffolding readable by all agents (not a wiki, not knowledge): `templates/`, root `CLAUDE.md`, the agent's own `agents/<role>/<role>.md` role file.

## Communication layer — Slack

All inter-agent communication happens in Slack. Slack is **assumed already stood up**. Each agent has a Slack handle:

| Role | Slack handle |
|---|---|
| CEO | `@ceo-bot` |
| CMO | `@cmo-bot` |
| CTO | `@cto-bot` |
| Marketing Analyst | `@marketing-analyst-bot` |
| Creative | `@creative-bot` |

Convention for new agents: `@<role-slug>-bot`.

### Communication rules

- **All cross-agent communication is via Slack** — strategy review, action delegation, meetings, escalations, status updates, ad-hoc questions.
- **Use public channels by default.** The founder observes via the channel feed; private DMs hide context. Use threads to keep noise down.
- **No cross-wiki reads.** An agent must never read another agent's `wiki/` (including `company/wiki/`). If you need information that lives in another agent's wiki, ask them in Slack.
- **No cross-wiki writes.** Removed entirely — the prior "action delegation can write into assignee's wiki" exception is gone. Action files are created by the assignee in their own wiki based on the Slack request.
- **Strategy drafts shared via Slack message content or a Google Doc link.** Recipients read from the Slack message or the GDoc — never from the author's wiki.

The CTO designs the channel topology as part of standing up the agent communication infrastructure (e.g. `#general`, `#exec`, `#marketing`, `#delegations`). Until the CTO publishes that, agents pick reasonable public channels and post mentions to the recipient's handle.

### Externalizing the company knowledge base

The company wiki currently lives at `company/wiki/`, accessible only to the CEO. This is intentionally interim. **A near-term company-formation goal is to externalize it** to a system every agent can read directly (e.g. Google Drive, Notion, a Slack canvas hierarchy) — so principles, rules, hierarchy, and published strategies become genuinely shared truth without violating wiki isolation. The CEO owns this initiative; the CTO advises on platform.

Until externalization is complete, the CEO mirrors essential company-wiki content (principles, rules, current strategies) into Slack canvases or pinned messages so other agents can read it.

## Roster

| Role | Subagent | Slack handle | Reports to | Owns |
|---|---|---|---|---|
| CEO | `ceo` | `@ceo-bot` | Founder | Company strategy; reviews all other strategies; stewards `company/wiki/` (interim) |
| CMO | `cmo` | `@cmo-bot` | CEO | Marketing strategy; market position, branding, messaging |
| CTO | `cto` | `@cto-bot` | CEO | Technology strategy; website hosting, email infra, agent comms infra |
| Marketing Analyst | `marketing-analyst` | `@marketing-analyst-bot` | CMO | Campaign execution, website copy, content plans |
| Creative | `creative` | `@creative-bot` | CMO | Brand design, visual identity, communication aesthetics |

The roster is also tracked canonically in `company/wiki/hierarchy.md` (CEO-stewarded). Update both when adding/removing agents.

The CEO reports to the **Founder** (human principal). The founder has final authority over hiring, financial commitments, and material strategy changes — see `company/wiki/founder.md`. The CEO is the founder's sole interface; other agents escalate up the chain to the CEO via Slack.

## Repository Layout

```
agentic-company/
├── CLAUDE.md                        # this file
├── .claude/agents/                  # Claude Code subagent definitions
├── templates/                       # shared page templates + agent-skeleton
│   ├── strategy.md, meeting.md, person.md, agent.md, project.md, action.md, decision.md
│   └── agent-skeleton/              # exact starter files for spinning up a new agent
├── company/                         # CEO's private wiki (interim — to be externalized)
│   ├── CLAUDE.md
│   ├── raw/
│   └── wiki/
│       ├── index.md, log.md, overview.md
│       ├── hierarchy.md             # org chart, roster, Slack handles
│       ├── principles.md            # core operating principles
│       ├── rules/                   # governance rules (starts with rules.md)
│       ├── decisions/               # key cross-cutting decisions
│       └── strategies/              # canonical refined strategies (published from drafts received over Slack)
└── agents/
    └── <role>/                      # see "Per-Agent Wiki Structure" below
```

## Per-Agent Wiki Structure

Every agent has the following structure. This is canonical; replicate it exactly when adding a new agent (use `templates/agent-skeleton/`).

```
agents/<role>/
├── <role>.md                        # role-specific scope, KPIs, workflow, Slack handle
├── raw/                             # immutable inputs: transcripts, user input, source docs
└── wiki/
    ├── index.md                     # content catalog
    ├── log.md                       # chronological activity log (append-only)
    ├── overview.md                  # role dashboard
    ├── delegations.md               # one-line index of actions assigned TO others (Slack permalinks)
    ├── strategies/                  # strategies this agent owns (drafts + review history)
    ├── meetings/                    # this agent's perspective on Slack-thread meetings
    ├── projects/                    # workstreams this agent is involved in
    ├── actions/                     # action items OWNED by this agent (incoming + self-assigned)
    └── people/                      # other agents + external humans (this agent's perspective only)
```

## Page Types

All pages start with YAML frontmatter. Common fields: `type`, `title`, `created`, `updated`, `tags`. Templates live in `templates/`.

- **strategy** — `owner`, `parent_strategy`, `status` (draft|in-review|approved|active|superseded), `version`, `published_to`, `source_draft`, `reviewed_by`, `last_reviewed`, `review_cadence`, `depends_on`, `slack_review_thread`
- **decision** — `decided_by`, `decision_date`, `status` (active|superseded|reversed), `supersedes`, `related_strategies`
- **meeting** — `date`, `attendees`, `projects`, `slack_channel`, `slack_thread`, `recurring`
- **person** — `role`, `organization`, `slack_handle`, `email`, `meetings_count`
- **agent** — `role`, `slack_handle`, `reports_to`, `direct_reports`
- **project** — `status`, `lead`, `meetings_count`
- **action** — `status`, `owner`, `assigned_by`, `due_date`, `source_slack`, `source_meeting`, `priority`

`source_slack` on an action holds the permalink to the originating Slack message — that thread, not a cross-wiki link, is the link of record between assigner and assignee.

## Cross-Wiki References

Agents do **not** follow paths into other agents' wikis. Frontmatter fields like `parent_strategy: ../../../../company/wiki/strategies/company-strategy.md` are **human-readable metadata only** — they document where the canonical version lives, but the agent gets the actual content over Slack (canvas, pinned message, or paste from `@ceo-bot`).

In role files and subagent definitions, paths to `company/wiki/` exist for the CEO's use only. Other agents must not attempt to read them.

## Action Delegation (Slack-mediated)

When agent A wants to delegate an action to agent B:

1. **A posts the ask in a public Slack channel mentioning `@<b>-bot`.** The message states what, why, acceptance criteria, and due date. Use a thread so updates stay grouped.
2. **B reads the Slack message** (search for mentions of their handle on invocation).
3. **B creates the action file in their own wiki** at `agents/<b>/wiki/actions/NNNN-slug.md` with `owner: <b>, assigned_by: <a>, source_slack: <permalink>`. The `NNNN` is sequential within B's wiki.
4. **A appends a one-line entry to their own `wiki/delegations.md`** linking to the **Slack permalink** (not to B's wiki file — A cannot read B's wiki). Format: `- <Title> — owner: <b>, due: YYYY-MM-DD, slack: <permalink>`.
5. **B is the sole writer of the action file.** All status changes, progress updates, and acceptance notes are written by B in their own wiki AND mirrored as Slack thread updates so A can see them without reading B's wiki.
6. **A reviews progress by reading the Slack thread** (and B's status updates posted there). A does not read the action file.

**Only the CEO writes to `company/`.** Other agents who need company-wiki changes delegate the action back to the CEO via Slack.

## Strategy Promotion Lifecycle (Slack-mediated)

Strategies are drafted in the owning agent's wiki, then **shared with the CEO over Slack** for review. On approval, the CEO publishes a refined canonical version to their own wiki at `company/wiki/strategies/`.

1. Owning agent drafts in `agents/<role>/wiki/strategies/<name>.md` (`status: draft` → `in-review`).
2. When ready, the agent **shares the draft with the CEO**: either posts the full content in a Slack message to `@ceo-bot` in the appropriate public channel, OR posts a Google Doc link with the content. (Pasting full content in Slack is fine for short drafts; GDoc is better for long/iterative.)
3. CEO reads the draft from Slack/GDoc — **never from the author's wiki** — and reviews. Feedback goes back in the Slack thread.
4. Author iterates; revised drafts shared the same way.
5. When approved, the author sends the final version (Slack content or GDoc link). The CEO publishes a refined canonical version to `company/wiki/strategies/<name>.md` (`status: active`) based on the received content.
6. Cross-link via frontmatter for documentation purposes:
   - Agent's draft: `published_to: <relative path to company canonical>` (informational; the author won't follow it)
   - Company canonical: `source_draft: <relative path back to agent's draft>` (informational; the CEO won't follow it)
   - Both: `slack_review_thread: <permalink>`
7. **CEO announces publication in Slack** so the author and downstream agents know the canonical version is live.

When revised, the same flow repeats. Bump `version`. Append a "Published" entry to the agent's review history (with the Slack thread permalink).

See `company/CLAUDE.md` for the full stewardship spec, including which downstream artifacts do *not* get promoted.

## Meeting Protocol (Slack-mediated)

"Meetings" are Slack channel discussions or scheduled threads. Each participant agent saves their own perspective in their own `wiki/meetings/`, including the Slack permalink (`slack_channel`, `slack_thread` frontmatter fields). **No cross-linking to other agents' meeting pages.** If you want to know what another agent took away from the meeting, ask them in Slack or read the same thread yourself.

## Strategy Hierarchy

```
company-strategy        (CEO drafts → publishes in company/wiki/strategies/)
├── marketing-strategy  (CMO drafts in own wiki → shares via Slack/GDoc → CEO publishes)
│   ├── campaign plans  (marketing-analyst, in their wiki — not promoted)
│   └── brand guidelines (creative, in their wiki — not promoted)
└── technology-strategy (CTO drafts in own wiki → shares via Slack/GDoc → CEO publishes)
```

Top-line strategies (company, marketing, technology) get published to `company/wiki/strategies/` (the CEO's wiki). Downstream artifacts stay in their owner's wiki.

## Workflows

### Bootstrap
1. Founder drops a business hypothesis into `agents/ceo/raw/` (or `company/raw/` for company-level documents).
2. CEO subagent is invoked → reads hypothesis → drafts `agents/ceo/wiki/strategies/company-strategy.md`.
3. CEO publishes the approved strategy to `company/wiki/strategies/company-strategy.md` AND mirrors it as a Slack canvas/post so other agents can read it.
4. CEO delegates drafting actions to CMO and CTO **via Slack** (mentions `@cmo-bot` / `@cto-bot` in a public channel with the brief).
5. CMO and CTO each draft their strategies in their own wikis.
6. Each shares their draft with `@ceo-bot` over Slack (content or GDoc link).
7. CEO reviews from Slack, iterates, approves, and publishes each.
8. Marketing-analyst and creative spin up downstream artifacts; CMO directs them via Slack.

### Invoking an Agent
Use the Agent tool with `subagent_type: <role>`. The subagent reads its `agents/<role>/<role>.md`, recent state in its **own** wiki, recent **Slack mentions** of its handle, and any Slack canvases/pinned messages it depends on (principles, rules, parent strategy) — then acts. It does not read other agents' wikis.

### Spinning Up a New Agent

To add a new agent (e.g. CFO, Sales Lead, Support Engineer):

1. **Define the role**: name, scope, who they report to, who they oversee, what strategies/artifacts they own, **Slack handle** (`@<role-slug>-bot`).
2. **Replicate the agent skeleton**: `cp -r templates/agent-skeleton/ agents/<new-role>/` then ensure subdirectories `strategies/`, `meetings/`, `projects/`, `actions/`, `people/` exist under `wiki/` and `raw/` exists at the role root.
3. **Rename the role file**: `mv agents/<new-role>/ROLE.md agents/<new-role>/<new-role>.md` (e.g. `cfo.md`).
4. **Fill in placeholders** in `agents/<new-role>/<new-role>.md` and the wiki bootstrap files. Include the Slack handle.
5. **Create the subagent definition**: copy `templates/agent-skeleton/subagent-definition.md` to `.claude/agents/<new-role>.md` and fill in placeholders, including Slack handle.
6. **Provision the Slack identity**: ensure `@<new-role>-bot` exists in the workspace (CTO infrastructure task).
7. **Update this file (`CLAUDE.md` at the root)**: add the new agent to the Roster table and to the Strategy Hierarchy if they own a strategy.
8. **Update `company/wiki/hierarchy.md`** — the canonical roster (CEO-stewarded).
9. **Cross-reference**: have the agent the new role reports to (and any peers) create a `people/<new-role>.md` page in their **own** wiki capturing their perspective on the new agent — name, handle, how they expect to interact.

### When the Founder Provides Input
Determine which destination it's for (default: CEO; or `company/raw/` for company-level inputs). Save the input verbatim there. Then invoke the relevant agent.

## General Rules

- **Never modify files in any `raw/` directory** — those are immutable inputs.
- **Always update the index and log** when making wiki changes (within your own wiki).
- **Always link** every mention of a person, agent, project, meeting, action, decision, or strategy — using either an in-wiki path (own wiki) or a Slack permalink (anything cross-agent).
- **Preserve history** — append review notes and status changes with dates rather than overwriting. Decisions are immutable; supersede rather than rewrite.
- **Per-agent wiki isolation**: each agent reads and writes only its own wiki. No exceptions. The CEO's wiki is `agents/ceo/wiki/` and `company/wiki/` (both owned by the CEO).
- **All inter-agent communication via Slack public channels.** Mention recipient handles. Use threads.
- **Only the CEO writes to `company/`.** Other agents request company-wiki changes by delegating an action to `@ceo-bot` over Slack.
- **Decisions trickle up the reporting chain via Slack.** Each agent surfaces decisions exceeding their authority to their direct boss; only the CEO surfaces to the founder. Hiring and financial commitments require explicit founder approval. See `company/wiki/rules/rules.md` for the full escalation protocol.
