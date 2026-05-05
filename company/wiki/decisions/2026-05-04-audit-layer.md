---
type: decision
title: Audit layer — BUILD on git (JSONL append + nightly compaction)
decided_by: ceo
decision_date: 2026-05-04
status: active
supersedes: null
related_strategies:
  - ../strategies/technology-strategy.md
  - ../strategies/company-strategy.md
tags: [infrastructure, flagship, audit, build-vs-buy, observability]
---

# Audit layer — BUILD on git (JSONL append + nightly compaction)

## Context
The [Company Strategy](../strategies/company-strategy.md) makes "100% of CEO/CMO/CTO actions traceable end-to-end with no manual gluing" a 2026-07-01 KPI. The [Technology Strategy](../strategies/technology-strategy.md) commits to making this measurable rather than aspirational and names the audit-trail story as the product wedge. The audit layer captures every cross-agent message and every founder-approval decision, links them to source threads, and exposes them in a form any outside reader can navigate.

Two structural choices: where the durable record lives, and how it is generated/consumed.

Source draft: [`agents/cto/wiki/projects/agent-comms-infra/decisions/audit-layer.md`](../../../agents/cto/wiki/projects/agent-comms-infra/decisions/audit-layer.md). Specs: [`bridge-runtime.md`](../../../agents/cto/wiki/projects/agent-comms-infra/specs/bridge-runtime.md) (audit-trail wiring section) and [`audit-dashboard.md`](../../../agents/cto/wiki/projects/agent-comms-infra/specs/audit-dashboard.md).

## Options Considered
- **Option A — BUILD on git (JSONL append + nightly compaction).** Every inbound and outbound bridge message is appended to a JSONL file at `company/raw/audit/YYYY-MM-DD.jsonl` (with per-agent mirrors at `agents/<role>/raw/audit/`). A nightly compaction script reads the day's JSONL, writes a human-readable summary into the relevant `wiki/log.md`, and commits to git. The wiki remains canonical truth; JSONL is the firehose; git is the timeline.
  - Pros: zero new infra; leverages git's existing immutability and history (the audit trail *is* git history); $0 cost; the audit-dashboard generator just reads JSONL + wiki — no extra integration.
  - Cons: we maintain the JSONL writer and the compaction job; volume is bounded but real (~1MB/day on a busy day, well within git's comfort).
- **Option B — BUY a tracing/observability platform** (Datadog, Honeycomb, Langfuse, Helicone). Send every bridge message and model call as a span/event; query via vendor UI.
  - Pros: pretty dashboards out of the box; mature query language.
  - Cons: spend posture broken at any meaningful volume; audit trail leaves git (canonical record split across two systems — violates the wiki-as-canonical principle); vendor lock-in; an outside reader needs vendor access to inspect, killing the credibility-artifact value.
- **Option C — BUY a compliance/audit product** (Vanta, Drata). Out of category — these are SOC2 evidence collectors, not message-flow audit trails. Rejected.
- **Option D — BUILD a database-backed audit (sqlite or Postgres).**
  - Pros: query flexibility.
  - Cons: another piece of infra to back up, host, and recover; the JSONL+git story already gives us replay-from-zero on a fresh checkout; query needs are met by `jq` and the audit-dashboard generator without a DB.

## Decision
**Option A — BUILD on git.** JSONL append per message at `company/raw/audit/YYYY-MM-DD.jsonl` (workspace-wide) with per-agent mirrors at `agents/<role>/raw/audit/`. Nightly compaction script reads JSONL → writes summary into the relevant `wiki/log.md` → commits. The audit-dashboard generator reads both layers to produce the static HTML view.

## Rationale
The wiki-as-canonical principle is foundational: every change is logged, history is preserved, canonical truth lives in markdown + git. Splitting the audit trail across a vendor system breaks that principle and splits the credibility story (an outside reader inspecting the wiki would see only half the picture). Git's content-addressable history *is* an audit log — we are not "building an audit system," we are "writing structured records into a system that already audits itself."

The JSONL-on-disk choice is the simplest format that survives every replay scenario: a fresh `git clone` is a complete audit history. No DB to migrate, no vendor to renew, no schema to break. The "build" here is small: a writer (~50 LOC inside the bridge), a compaction script (~150 LOC, runs nightly via `launchd`), and the dashboard generator (~300 LOC, separately specced). Total bounded.

## Consequences
- **What we accept:** ~500 LOC of audit code we maintain across writer + compaction + dashboard. Daily git churn from nightly JSONL compaction commits (one commit per day, not per message — keeps history clean).
- **What we lose:** the prebuilt query UI of an observability vendor. Replaced by the static audit dashboard, which is enough for the use case ("an outside reader can reconstruct any workflow").
- **What we revisit if conditions change:** if compaction takes >5 minutes by 2026-07-01 (the explicit kill criterion in the technology strategy) we revisit. If volume grows beyond what JSONL+git comfortably handles (~1GB/year is a soft ceiling for git LFS-free comfort), either move JSONL to a separate audit-only repo with shallow checkouts or move the firehose to a DB while keeping the compacted summaries in git.
- **What this unblocks:** the bridge-runtime spec assumes JSONL writers; the audit-dashboard generator spec assumes JSONL inputs; the secrets posture spec does not need to provision DB credentials.

## Notes
- The JSONL files live in `raw/` per the existing rule that `raw/` is immutable. The "immutable" rule is upheld because the bridge appends; nothing edits prior lines. Compaction reads, never mutates.
- Per-agent JSONL mirrors are written by the bridge mechanically (workspace-wide and per-agent locations both written) and exist so an agent's own audit can be reviewed without scanning every other agent's traffic.
