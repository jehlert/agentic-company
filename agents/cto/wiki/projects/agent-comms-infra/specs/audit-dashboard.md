---
type: spec
title: Audit Dashboard Generator — Design Doc
owner: cto
status: draft
version: 0.1
created: 2026-05-04
updated: 2026-05-04
related_decisions:
  - ../decisions/audit-layer.md
related_specs:
  - bridge-runtime.md
  - model-spend-ledger.md
related_strategies:
  - ../../../strategies/technology-strategy.md
tags: [spec, observability, audit, dashboard, design-doc]
---

# Audit Dashboard Generator — Design Doc

> **Status.** Design doc only; implementation is a follow-up. Per the technology strategy: usable view by 2026-06-15; KPI-grade by 2026-07-01.

## Purpose
A single static HTML page (regenerated on demand) that, given a date range, lists every cross-agent action and every founder-approval decision in the company, with stable links to source threads, action files, and outcome documents. This is the artifact we point an outside reader at to validate the company-strategy KPI **"100% of CEO/CMO/CTO actions traceable end-to-end with no manual gluing."**

The dashboard's design test (per the technology strategy kill criterion at 2026-06-22): **an outside reader can reconstruct any workflow from substrate+wiki without asking us.**

## Non-Goals
- Live/streaming dashboard. Static HTML, regenerated on demand.
- Authentication / multi-user access controls. The dashboard is committed to git and viewed locally or as a published static page (later).
- Real-time alerts on audit gaps. Gaps surface in the dashboard's "issues" section but no notification fires.

## Inputs

The generator reads, in this order:

1. **Bridge audit JSONL.** `company/raw/audit/YYYY-MM-DD.jsonl` (workspace-wide) for the date range.
2. **Spend JSONL.** `company/raw/audit/spend/YYYY-MM.jsonl` for the date range.
3. **Action files.** Glob `agents/*/wiki/actions/*.md` — parsed for frontmatter (`status`, `owner`, `assigned_by`, `created`, `updated`, `due_date`).
4. **Decision files.** Glob `company/wiki/decisions/*.md` — parsed for frontmatter (`decision_date`, `decided_by`, `status`).
5. **Strategy files.** `company/wiki/strategies/*.md` — for the parent-strategy linkage when an action references a strategy.
6. **Per-agent log files.** `agents/*/wiki/log.md` and `company/wiki/log.md` — for cross-checking that every audit JSONL thread surfaced into a log entry (the "wiki-hygiene" check).

## Output

A single static HTML page at `company/wiki/audit-dashboard.html` (committed to git; CEO-stewarded write per company-wiki rules — generator-emitted but committed by the CEO).

Sections, top to bottom:

1. **Header.** Date range, regeneration timestamp, git SHA at time of generation.
2. **Headline metrics.**
   - % of cross-agent threads with both Slack record and wiki log entry (target: 100%).
   - Count of founder-approval decisions in range, with links.
   - Total estimated model spend in range (from spend JSONL).
   - Mean time to record a founder decision (KPI from the technology strategy).
3. **Workflow timeline.** A flat, chronological table: timestamp, agent, action (sent message / posted action / committed decision / model call), link to source. This is the "any outside reader can reconstruct" surface.
4. **Open actions.** All actions with `status: open` or `in-progress`, sorted by `due_date`, with the assignee, assigner, age, and a link to the action file.
5. **Decisions.** All decisions in the range, with `decided_by`, `status`, related strategies.
6. **Spend.** Per-agent monthly totals (from the model-spend ledger). Pricing-table version note (so a future reader knows which prices were applied).
7. **Issues / wiki-hygiene gaps.** Any audit JSONL thread that did **not** surface into a corresponding `wiki/log.md` entry. Any action file with stale `updated` (>14 days, status not `done`). Any decision file with `status: active` whose `related_strategies` includes a strategy that has been superseded.

The HTML is single-file, no JS required for read (a small inline JS toggles section visibility and provides a search-in-page filter). The CSS is inline. The page is readable in a browser, in plain text, and from a `git diff`.

## Generator Outline

`bridge/scripts/audit_dashboard.py` (lives in the bridge repo, since it shares the JSONL parsers with `compact_audit.py` and `aggregate_spend.py`).

```
audit_dashboard.py
├── parse_args(start_date, end_date, output_path)
├── load_audit_jsonl(date_range) -> list[AuditRecord]
├── load_spend_jsonl(date_range) -> list[SpendRecord]
├── load_action_files() -> list[ActionFile]
├── load_decision_files() -> list[DecisionFile]
├── load_log_entries(date_range) -> list[LogEntry]
├── compute_headline_metrics(records, actions, decisions, spend) -> Metrics
├── build_workflow_timeline(records) -> list[TimelineEntry]
├── detect_hygiene_gaps(records, log_entries) -> list[Gap]
├── render_html(metrics, timeline, actions, decisions, spend, gaps) -> str
└── write_output(html, output_path)
```

Roughly 300 LOC total. No new infra: pure Python stdlib + `pyyaml` (frontmatter parsing) + `markdown` (rendering body excerpts).

## Generation Cadence

- **2026-06-15 milestone (usable view):** runs locally on demand. Invocation: `python -m bridge.scripts.audit_dashboard --start 2026-05-01 --end 2026-06-15 --out company/wiki/audit-dashboard.html`. CEO commits the output.
- **2026-07-01 milestone (KPI-grade):** runs nightly via `launchd`/`cron` on the bridge host, alongside the audit-compaction job. The CEO still owns the commit but the generator stages a PR-style change that the CEO can review with one approval.

## Design Test (kill-criterion check at 2026-06-22)

To validate the dashboard at the kill-criterion gate:

1. Run a real test workflow on the bridge: founder posts an ask in `#founder-asks`, CEO drafts a strategy update, CMO/CTO acknowledge, CEO commits a decision, sub-actions are filed.
2. Regenerate the dashboard.
3. Hand the dashboard URL (and only that URL) to a reader who has not been involved in the workflow.
4. Ask them to reconstruct the timeline and identify the founder's ask, the resulting decision, and which sub-actions were filed.
5. Pass = they can do it without asking us. Fail = the wiki-hygiene contract is broken upstream; escalate to CEO before continuing build.

## Implementation Plan (next, requires code)

1. Write the parsers (`load_*` functions) against the JSONL schema in [`bridge-runtime.md`](bridge-runtime.md) and the action/decision frontmatter shapes in `templates/`.
2. Write a fixture: a fake JSONL file + a fake set of action/decision files + a fake `wiki/log.md`. Generate the dashboard from the fixture and visually inspect.
3. Implement the `detect_hygiene_gaps` heuristics conservatively (false positives are tolerable; false negatives undermine the KPI).
4. Wire the inline CSS/JS — keep it under 200 lines so the artifact stays readable.
5. Schedule via `launchd` once the bridge host is up.
