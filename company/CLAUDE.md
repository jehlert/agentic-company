# Company Wiki — CEO's Stewardship and Schema

This is the CEO's wiki for company-level governance. It holds the org hierarchy, principles, rules, decisions, and refined canonical strategies. **It is the CEO's private wiki — only the CEO reads or writes here.** Other agents do not access this directory; they receive equivalent content from the CEO over Slack (canvases, pinned messages) until the company knowledge base is externalized.

## Externalization goal

`company/wiki/` is interim. The CEO is responsible for **externalizing the company knowledge base** to a system every agent can read directly (e.g. Google Drive, Notion, a structured Slack canvas hierarchy). Until that lands, the CEO is responsible for mirroring relevant company-wiki content into Slack so the other agents can do their work without reading these files.

## What lives here

- **`hierarchy.md`** — org chart, reporting lines, roster, Slack handles (single source of truth)
- **`principles.md`** — core operating principles ("how we do things")
- **`rules/`** — governance rules ("what's required, what's forbidden") — starts with `rules.md`, can split into multiple files later
- **`decisions/`** — key cross-cutting decisions, one file per decision (`YYYY-MM-DD-decision-slug.md`)
- **`strategies/`** — canonical refined strategies (approved/active versions only), published by the CEO from drafts received over Slack
- **`raw/`** — founder-level inputs not yet ingested (vision docs, legal, etc.)
- **`overview.md`**, **`index.md`**, **`log.md`** — same conventions as per-agent wikis

## Strategy Promotion Lifecycle (Slack-mediated)

Strategies are drafted in the owning agent's wiki, **shared with the CEO over Slack** (full message content or Google Doc link), and on approval the CEO publishes a refined canonical version here.

1. Owning agent drafts in `agents/<role>/wiki/strategies/<name>.md` (`status: draft` → `in-review`).
2. Author shares the draft with `@ceo-bot` in Slack (content paste or GDoc link). The CEO **does not read the author's wiki**.
3. CEO reviews from Slack/GDoc, posts feedback in the same Slack thread, iterates with author.
4. On approval, author sends the final version. CEO publishes a refined canonical version to `company/wiki/strategies/<name>.md` (`status: active`) based on the received content.
5. Both files cross-link via frontmatter (informational):
   - Agent's draft: `published_to: <relative path to company canonical>`
   - Company canonical: `source_draft: <relative path back to agent draft>`
   - Both: `slack_review_thread: <permalink>`
6. **CEO announces publication in Slack** so the author and downstream agents know the canonical version is live, and the CEO mirrors it (or a summary) to a Slack canvas readable by the relevant agents.

When a strategy is revised, the same flow repeats. Bump `version` on the canonical. Append a "Published" entry (dated) to the agent's strategy review history.

## What does NOT get promoted

Downstream artifacts stay in their owner's wiki and never come into `company/wiki/`. Examples:
- Marketing-analyst's campaign plans
- Creative's brand guidelines (treated as a CMO-supporting artifact, not a top-line strategy)
- Project pages, action items, meeting notes

Top-line strategies (company, marketing, technology) get published. Others don't, unless the CEO decides a particular artifact is canonical enough to belong here.

## Decision Records

One file per cross-cutting decision in `decisions/`. Use `templates/decision.md`. Decisions are **immutable** once recorded — if reversed, create a new decision that supersedes the old one (set `supersedes:` and update the old decision's `status: superseded`). Founder-approved decisions (hiring, financial commitments, material strategy changes) live here with `decided_by: founder`.

## Mirroring to Slack

When the CEO publishes or updates anything in `company/wiki/` that other agents depend on (principles, rules, hierarchy, a published strategy), the CEO is responsible for mirroring it to Slack so those agents can read it without violating wiki isolation. Mechanisms:
- **Slack canvases** for living documents (principles, rules, current strategies). Update the canvas when the source changes.
- **Pinned messages** in the relevant channels for stable announcements.
- **Posts in the appropriate channel** announcing changes, with content or canvas link.

The Slack mirror is the authoritative source for non-CEO agents until the externalization initiative lands.

## Cross-Wiki Linking

Frontmatter paths from `company/wiki/` to agent drafts (`source_draft`) are **informational only** — the CEO does not follow them, and the author does not follow `published_to` either. Both rely on Slack/GDoc content for live content. Paths are kept for human navigation and historical traceability.

In subagent definitions and the CEO's role file, references to `company/wiki/<file>.md` are CEO-only. No other agent should attempt to read these paths.

## Rules of Stewardship

- **Only the CEO reads or writes here.** Other agents request changes by delegating an action to `@ceo-bot` over Slack.
- **Every change is logged** in `company/wiki/log.md` with a date and rationale.
- **Every change with downstream impact is mirrored to Slack** so other agents see it.
- **Approved strategies become canonical.** Never delete — supersede.
- **Decisions are immutable** once recorded. Reverse via supersession.
- **`hierarchy.md` is the source of truth** for org structure (and Slack handles). Update it before adding/removing agents.
