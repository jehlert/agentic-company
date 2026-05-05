# Agentic Company — Top-Level Schema

This repository is a fully-autonomous AI-agent company. There are three persistence layers:

1. **`company/wiki/`** — canonical company-level truth (hierarchy, principles, rules, decisions, refined strategies). The CEO is the **sole steward**; only the CEO writes here. All other agents read from it on every invocation.
2. **`agents/<role>/wiki/`** — per-agent private workspace: drafts, review history, meeting notes, project state, action items.
3. **`.claude/agents/`** — Claude Code subagent definitions (the "behavior" of each role).

Agents collaborate through real conversations (orchestrator-mediated in Phase 1, Slack in Phase 2) and persist their knowledge as wiki pages.

## Roster

| Role | Subagent | Reports to | Owns |
|---|---|---|---|
| CEO | `ceo` | — | Company strategy; reviews all other strategies; stewards `company/wiki/` |
| CMO | `cmo` | CEO | Marketing strategy; market position, branding, messaging |
| CTO | `cto` | CEO | Technology strategy; website hosting, email infra, agent comms infra |
| Marketing Analyst | `marketing-analyst` | CMO | Campaign execution, website copy, content plans |
| Creative | `creative` | CMO | Brand design, visual identity, communication aesthetics |

The roster is also tracked canonically in `company/wiki/hierarchy.md`. Update both when adding/removing agents.

The CEO reports to the **Founder** (human principal). The founder has final authority over hiring, financial commitments, and material strategy changes — see `company/wiki/founder.md`. The CEO is the founder's sole interface; other agents escalate up the chain to the CEO.

## Repository Layout

```
agentic-company/
├── CLAUDE.md                        # this file
├── .claude/agents/                  # Claude Code subagent definitions
├── templates/                       # shared page templates + agent-skeleton
│   ├── strategy.md, meeting.md, person.md, agent.md, project.md, action.md, decision.md
│   └── agent-skeleton/              # exact starter files for spinning up a new agent
├── company/                         # canonical company-level truth (CEO-stewarded)
│   ├── CLAUDE.md
│   ├── raw/
│   └── wiki/
│       ├── index.md, log.md, overview.md
│       ├── hierarchy.md             # org chart and roster
│       ├── principles.md            # core operating principles
│       ├── rules/                   # governance rules (starts with rules.md)
│       ├── decisions/               # key cross-cutting decisions
│       └── strategies/              # canonical refined strategies (promoted from agent wikis)
└── agents/
    └── <role>/                      # see "Per-Agent Wiki Structure" below
```

## Company Wiki

The company wiki is canonical truth. It holds the **hierarchy, principles, rules, decisions, and refined strategies.** Every agent reads from it on every invocation. Only the CEO writes to it.

### Strategy Promotion Lifecycle

Strategies are drafted in the owning agent's wiki, then **promoted** to the company wiki on approval.

1. Owning agent drafts in `agents/<role>/wiki/strategies/<name>.md` (`status: draft` → `in-review`).
2. CEO reviews. If approved, sets the agent's strategy `status: approved`.
3. CEO publishes the refined canonical version to `company/wiki/strategies/<name>.md` (`status: active`).
4. Both files cross-link via frontmatter:
   - Agent's draft: `published_to: <relative path to company canonical>`
   - Company canonical: `source_draft: <relative path back to agent draft>`
5. Other agents reference the **company canonical** version everywhere (in `parent_strategy`, in workflow reads, etc.).

When revised, the same flow repeats. Bump `version`. Append a "Published" entry to the agent's review history.

See `company/CLAUDE.md` for the full stewardship spec, including which downstream artifacts do *not* get promoted.

## Per-Agent Wiki Structure

Every agent has the following structure. This is canonical; replicate it exactly when adding a new agent (use `templates/agent-skeleton/`).

```
agents/<role>/
├── <role>.md                        # role-specific scope, KPIs, workflow (e.g. ceo.md, cmo.md)
├── raw/                             # immutable inputs: transcripts, user input, source docs
└── wiki/
    ├── index.md                     # content catalog
    ├── log.md                       # chronological activity log (append-only)
    ├── overview.md                  # role dashboard
    ├── delegations.md               # one-line index of actions assigned TO others
    ├── strategies/                  # strategies this agent owns (drafts + review history)
    ├── meetings/                    # this agent's perspective on meetings attended
    ├── projects/                    # workstreams this agent is involved in
    ├── actions/                     # action items OWNED by this agent (incoming + self-assigned)
    └── people/                      # other agents + external humans the agent interacts with
```

## Page Types

All pages start with YAML frontmatter. Common fields: `type`, `title`, `created`, `updated`, `tags`. Templates live in `templates/`.

- **strategy** — `owner`, `parent_strategy`, `status` (draft|in-review|approved|active|superseded), `version`, `published_to`, `source_draft`, `reviewed_by`, `last_reviewed`, `review_cadence`, `depends_on`
- **decision** — `decided_by`, `decision_date`, `status` (active|superseded|reversed), `supersedes`, `related_strategies`
- **meeting** — `date`, `attendees`, `projects`, `recurring`
- **person** — `role`, `organization`, `email`, `meetings_count`
- **agent** — `role`, `reports_to`, `direct_reports`, `wiki_path`
- **project** — `status`, `lead`, `meetings_count`
- **action** — `status`, `owner`, `assigned_by`, `due_date`, `source_meeting`, `priority`

## Cross-Wiki Linking

Use relative paths in frontmatter (`parent_strategy`, `published_to`, etc.). Use absolute-from-project-root paths (e.g. `company/wiki/strategies/company-strategy.md`) in instructional text inside role files and subagent definitions, since subagents run from the project root.

Examples:
- Agent strategy → company canonical (frontmatter): `parent_strategy: ../../../../company/wiki/strategies/company-strategy.md`
- Role file text → company strategy: ``Read `company/wiki/strategies/company-strategy.md` ``

## Action Delegation

Action items have **a single canonical file** in the assignee's wiki. The assigner keeps a thin index linking to it.

When agent A assigns an action to agent B:
1. **A creates the action file directly in B's wiki** at `agents/<B>/wiki/actions/NNNN-slug.md` with `owner: <B>, assigned_by: <A>`. This is the only sanctioned cross-wiki write between agent wikis.
2. **A appends a one-line entry to their own `wiki/delegations.md`** linking to the new action.
3. **From this point forward, the action file is B's.** All status changes, progress log entries, and acceptance notes are written by B in their own wiki.
4. **A reviews** by following the link from their `delegations.md`.

The `NNNN` action number is sequential within the assignee's wiki.

**Only the CEO writes to `company/`.** Other agents who need company-wiki changes delegate the action back to the CEO.

## Meeting Protocol

Agents meet through real conversation. Each participant agent saves their own perspective in their own `meetings/` directory. Cross-link, don't merge.

**Phase 1 (now)**: orchestrator-mediated.  
**Phase 2 (CTO-led)**: Slack-mediated, once the agent communication infrastructure is stood up.

## Strategy Hierarchy

```
company-strategy        (CEO drafts → promoted to company/wiki/strategies/)
├── marketing-strategy  (CMO drafts → promoted to company/wiki/strategies/)
│   ├── campaign plans  (marketing-analyst, in their wiki — not promoted)
│   └── brand guidelines (creative, in their wiki — not promoted)
└── technology-strategy (CTO drafts → promoted to company/wiki/strategies/)
```

Top-line strategies (company, marketing, technology) get promoted to `company/wiki/strategies/` on approval. Downstream artifacts stay in their owner's wiki and reference the company canonical via `parent_strategy`.

## Workflows

### Bootstrap
1. User drops business hypothesis into `agents/ceo/raw/` (or `company/raw/` for company-level documents).
2. CEO subagent is invoked → reads hypothesis → drafts `agents/ceo/wiki/strategies/company-strategy.md`.
3. CEO promotes the approved strategy to `company/wiki/strategies/company-strategy.md`.
4. CEO assigns drafting actions to CMO and CTO.
5. CMO and CTO each draft their strategies with `parent_strategy: ../../../../company/wiki/strategies/company-strategy.md`.
6. CEO reviews, approves, and promotes each.
7. Marketing-analyst and creative spin up downstream artifacts.

### Invoking an Agent
Use the Agent tool with `subagent_type: <role>`. The subagent reads its `agents/<role>/<role>.md`, the company wiki (principles + relevant strategy), and recent agent wiki state on every invocation.

### Spinning Up a New Agent

To add a new agent (e.g. CFO, Sales Lead, Support Engineer):

1. **Define the role**: name, scope, who they report to, who they oversee, what strategies/artifacts they own.
2. **Replicate the agent skeleton**: `cp -r templates/agent-skeleton/ agents/<new-role>/` then ensure subdirectories `strategies/`, `meetings/`, `projects/`, `actions/`, `people/` exist under `wiki/` and `raw/` exists at the role root.
3. **Rename the role file**: `mv agents/<new-role>/ROLE.md agents/<new-role>/<new-role>.md` (e.g. `cfo.md`).
4. **Fill in placeholders** in `agents/<new-role>/<new-role>.md` and the wiki bootstrap files.
5. **Create the subagent definition**: copy `templates/agent-skeleton/subagent-definition.md` to `.claude/agents/<new-role>.md` and fill in placeholders.
6. **Update this file (`CLAUDE.md` at the root)**: add the new agent to the Roster table, and to the Strategy Hierarchy if they own a strategy.
7. **Update `company/wiki/hierarchy.md`** — the canonical roster.
8. **Cross-reference**: have the agent the new role reports to (and any peers) create a `people/<new-role>.md` page in their own wiki.

### When the User Provides Input
Determine which destination it's for (default: CEO; or `company/raw/` for company-level inputs). Save the input verbatim there. Then invoke the relevant agent.

## General Rules

- **Never modify files in any `raw/` directory** — those are immutable inputs.
- **Always update the index and log** when making wiki changes.
- **Always link** every mention of a person, agent, project, meeting, action, decision, or strategy.
- **Preserve history** — append review notes and status changes with dates rather than overwriting. Decisions are immutable; supersede rather than rewrite.
- **Each agent writes primarily in their own wiki**, with one exception: action delegation (assigner writes the action file in assignee's `wiki/actions/`).
- **Only the CEO writes to `company/`.** Other agents delegate company-wiki changes back to the CEO.
- **Decisions trickle up the reporting chain.** Each agent surfaces decisions exceeding their authority to their direct boss; only the CEO surfaces to the founder. Hiring and financial commitments require explicit founder approval. See `company/wiki/rules/rules.md` for the full escalation protocol.
