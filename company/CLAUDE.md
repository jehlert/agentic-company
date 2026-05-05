# Company Wiki — Stewardship and Schema

This is the company's canonical truth. The CEO is the **sole steward**; only the CEO (or an action delegated by the CEO) writes here. All other agents read from this wiki on every invocation.

## What lives here

- **`hierarchy.md`** — org chart, reporting lines, and roster (single source of truth for who reports to whom)
- **`principles.md`** — core operating principles ("how we do things")
- **`rules/`** — governance rules ("what's required, what's forbidden") — starts with `rules.md`, can split into multiple files later
- **`decisions/`** — key cross-cutting decisions, one file per decision (`YYYY-MM-DD-decision-slug.md`)
- **`strategies/`** — canonical refined strategies (approved/active versions only)
- **`raw/`** — founder-level inputs not yet ingested (vision docs, legal, etc.)
- **`overview.md`**, **`index.md`**, **`log.md`** — same conventions as per-agent wikis

## Strategy Promotion Lifecycle

Strategies are drafted and reviewed in the owning agent's wiki, then **promoted** to the company wiki when approved.

1. Owning agent drafts in `agents/<role>/wiki/strategies/<name>.md` with `status: draft`. Iterates to `status: in-review`.
2. CEO reviews. If approved, sets the agent's strategy `status: approved`.
3. CEO **publishes** a refined canonical version to `company/wiki/strategies/<name>.md` with `status: active`.
4. The published version is what everyone references; the agent's wiki copy retains drafting and review history.
5. Both files cross-link via frontmatter:
   - Agent's draft: `published_to: <relative path to company canonical>`
   - Company canonical: `source_draft: <relative path back to agent draft>`

When a strategy is revised, the same flow repeats. Bump `version` on the canonical. Append a "Published" entry (dated) to the agent's strategy review history.

## What does NOT get promoted

Downstream artifacts stay in their owner's wiki and reference the company canonical via `parent_strategy`. Examples:
- Marketing-analyst's campaign plans
- Creative's brand guidelines (treated as a CMO-supporting artifact, not a top-line strategy)
- Project pages, action items, meeting notes

Top-line strategies (company, marketing, technology) get promoted. Others don't, unless the CEO decides a particular artifact is canonical enough to belong in the company wiki.

## Decision Records

One file per cross-cutting decision in `decisions/`. Use `templates/decision.md`. Decisions are **immutable** once recorded — if reversed, create a new decision that supersedes the old one (set `supersedes:` and update the old decision's `status: superseded`).

## Cross-Wiki Linking to Company Wiki

From an agent's wiki page (e.g. `agents/cmo/wiki/strategies/marketing-strategy.md`):
```markdown
[Company Strategy](../../../../company/wiki/strategies/company-strategy.md)
```
That's 4 levels up to root, then into `company/`.

From an agent's role file (e.g. `agents/cmo/cmo.md`, one less level): `../../company/wiki/strategies/<name>.md`.

In subagent definitions and instructional text inside role files, paths are absolute-from-project-root: `company/wiki/<file>.md`.

## Rules of Stewardship

- **Only the CEO writes here.** Other agents propose changes by delegating an action back to the CEO.
- **Every change is logged** in `company/wiki/log.md` with a date and rationale.
- **Approved strategies become canonical.** Never delete — supersede.
- **Decisions are immutable** once recorded. Reverse via supersession.
- **`hierarchy.md` is the source of truth** for org structure. Update it before adding/removing agents.
