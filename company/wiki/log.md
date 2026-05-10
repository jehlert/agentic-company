# Company Wiki Log

Append-only. Newest at top. Every change to the company wiki is logged here with a date and rationale.

## [2026-05-08] schema | Per-agent wiki isolation + Slack-only inter-agent communication
Founder-directed structural change to the company schema:
- **Per-agent wiki isolation enforced.** Each agent now reads and writes only its own wiki. `company/wiki/` becomes the CEO's private wiki — no other agent reads it. The previous "all agents read principles/rules/parent strategy from `company/wiki/` on every invocation" pattern is removed.
- **All inter-agent communication moves to Slack public channels.** Each agent has a handle: `@ceo-bot`, `@cmo-bot`, `@cto-bot`, `@marketing-analyst-bot`, `@creative-bot`. Public channels by default so the founder can observe.
- **Action delegation reworked.** Previously: assigner wrote the action file directly into the assignee's wiki. Now: assigner posts in Slack mentioning the assignee's handle; assignee creates the action file in their **own** wiki with `source_slack: <permalink>`; assigner records the Slack permalink (not a wiki path) in their `delegations.md`. Status updates mirrored to the Slack thread so the assigner can monitor without crossing wiki boundaries.
- **Strategy review reworked.** CMO/CTO share drafts with `@ceo-bot` via Slack content paste or Google Doc link. CEO reviews from Slack/GDoc — never from the author's wiki — and publishes the canonical version into `company/wiki/strategies/` based on received content.
- **Slack assumed already stood up.** The CTO still owns the agent communication infrastructure project (channel topology, integration architecture, operational playbook) but the protocol is in force from day one rather than waiting for "Phase 2."
- **CEO mirroring discipline added.** Until externalization, the CEO is responsible for mirroring relevant company-wiki content (principles, rules, current strategies) into Slack canvases / pinned messages so other agents can read them.
- **New CEO initiative: externalize the company knowledge base.** Move principles, rules, hierarchy, and published strategies to a system every agent can read directly (Google Drive, Notion, structured Slack canvases, etc.). CEO owns; CTO advises on platform. Track as a project in `agents/ceo/wiki/projects/`.

Files updated:
- Root [`CLAUDE.md`](../../CLAUDE.md) — schema rewritten.
- [`company/CLAUDE.md`](../CLAUDE.md) — stewardship rewritten with mirroring discipline and externalization goal.
- [`hierarchy.md`](hierarchy.md) — Slack handles added to roster.
- [`rules/rules.md`](rules/rules.md) — isolation rules, Slack-only communication, Slack-mediated escalation flows.
- All 5 role files at `agents/<role>/<role>.md` and all 5 subagent definitions at `.claude/agents/<role>.md`.
- `templates/agent-skeleton/` — ROLE.md, subagent-definition.md, wiki/delegations.md.
- `templates/action.md`, `templates/strategy.md`, `templates/meeting.md` — `source_slack`, `slack_review_thread`, `slack_channel`/`slack_thread` fields added.
- [`README.md`](../../README.md) — updated.

## [2026-05-04] schema | Founder section + escalation protocol added
- Created [founder.md](founder.md) defining the founder's authority (hiring, financial commitments, material strategy changes) and the surfacing protocol.
- Updated [hierarchy.md](hierarchy.md): founder added to org chart and decision/approval flow documented.
- Updated [rules/rules.md](rules/rules.md): escalation rules (no skip-level), hiring chain (agent → boss → CEO → founder), financial-commitment chain (same), material strategy change rule.
- Updated [index.md](index.md) and [overview.md](overview.md) to reference founder and the new rules.

## [2026-05-04] scaffold | Company wiki initialized
Hierarchy, principles, rules, decisions, and strategies directories created. Awaiting CEO content as bootstrap proceeds.
