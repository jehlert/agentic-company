---
type: decision
title: Audit layer — BUILD on git (JSONL append + nightly compaction)
decided_by: cto
decision_date: 2026-05-04
status: published
published_to: ../../../../../../company/wiki/decisions/2026-05-04-audit-layer.md
supersedes: null
related_strategies:
  - ../../../strategies/technology-strategy.md
  - ../../../../../company/wiki/strategies/technology-strategy.md
tags: [infrastructure, flagship, audit, build-vs-buy, observability]
---

# Audit layer — BUILD on git (JSONL append + nightly compaction)

> **Note.** Published canonical 2026-05-04 by CEO at [`company/wiki/decisions/2026-05-04-audit-layer.md`](../../../../../../company/wiki/decisions/2026-05-04-audit-layer.md). Reference the canonical version. This draft retained for source-history.

## Context
The company strategy makes "100% of CEO/CMO/CTO actions traceable end-to-end with no manual gluing" a 2026-07-01 KPI. The technology strategy commits to making this measurable rather than aspirational, with the audit-trail story explicitly named as the product wedge. The audit layer is the part of the flagship that captures every cross-agent message and every founder-approval decision, links them to source threads, and exposes them in a form any outside reader can navigate.

Two structural choices: where the durable record lives, and how it is generated/consumed.

## Options Considered
- **Option A — BUILD on git (JSONL append + nightly compaction).** Every inbound and outbound bridge message is appended to a JSONL file (e.g., `company/raw/audit/YYYY-MM-DD.jsonl`, with per-agent mirrors at `agents/<role>/raw/audit/`). A nightly (or on-demand) compaction script reads the day's JSONL, writes a human-readable summary into the relevant `wiki/log.md`, and commits to git. The wiki remains canonical truth; JSONL is the firehose; git is the timeline.
  - Pros: zero new infra; leverages git's existing immutability and history (the audit trail *is* git history); cost is $0; the audit-dashboard generator (Initiative #4) just reads JSONL + wiki — no extra integration.
  - Cons: we maintain the JSONL writer and the compaction job; volume is bounded but real (a busy day might be ~1MB of JSONL, well within git's comfort).
- **Option B — BUY a tracing/observability platform (Datadog, Honeycomb, Langfuse, Helicone).** Send every bridge message and model call as a span/event; query via vendor UI.
  - Pros: pretty dashboards out of the box; mature query language.
  - Cons: spend posture broken (these are paid SaaS at any meaningful volume); audit trail leaves git (the canonical record is then split across two systems — a violation of the wiki-as-canonical principle); vendor lock-in; an outside reader needs vendor access to inspect, killing the credibility-artifact value.
- **Option C — BUY a compliance/audit product (e.g., Vanta, Drata).** Out of category — these are SOC2 evidence collectors, not message-flow audit trails. Mentioned only to be explicitly rejected.
- **Option D — BUILD a database-backed audit (sqlite or Postgres).** A small DB that the bridge writes to, with a simple read API.
  - Pros: query flexibility.
  - Cons: another piece of infra to back up, host, and recover; the JSONL+git story already gives us replay-from-zero on a fresh checkout; query needs are met by `jq` and the audit-dashboard generator without a DB.

## Decision
**Option A — BUILD on git.** JSONL append per message at `company/raw/audit/YYYY-MM-DD.jsonl` (workspace-wide) with per-agent mirrors at `agents/<role>/raw/audit/`. Nightly compaction script reads JSONL → writes summary into the relevant `wiki/log.md` → commits. The audit-dashboard generator (separate spec) reads both layers to produce the static HTML view.

The exact JSONL schema is in [`specs/bridge-runtime.md`](../specs/bridge-runtime.md#audit-trail-wiring) and [`specs/audit-dashboard.md`](../specs/audit-dashboard.md).

## Rationale
The wiki-as-canonical principle is foundational: every change is logged, history is preserved, and the canonical truth lives in markdown + git. Splitting the audit trail across a vendor system would break that principle and split the credibility story (an outside reader inspecting the wiki would see only half the picture). Git's content-addressable history *is* an audit log — we are not "building an audit system," we are "writing structured records into a system that already audits itself."

The JSONL-on-disk choice is the simplest format that survives every replay scenario: a fresh `git clone` is a complete audit history. No DB to migrate, no vendor to renew, no schema to break.

The "build" here is small: a writer (~50 LOC inside the bridge), a compaction script (~150 LOC, runs nightly via `launchd`), and the dashboard generator (~300 LOC, separately specced). Total bounded.

## Consequences
- **What we accept:** ~500 LOC of audit code we maintain across writer + compaction + dashboard. Daily git churn from the JSONL appends (committed once per nightly compaction, not per message — keeps history clean).
- **What we lose:** the prebuilt query UI of an observability vendor. We replace it with the static audit dashboard, which is enough for the use case ("an outside reader can reconstruct any workflow").
- **What we revisit if conditions change:** if compaction takes >5 minutes by 2026-07-01, that is the explicit kill criterion in the technology strategy and we revisit. If volume grows beyond what JSONL+git comfortably handles (~1GB in a year is a soft ceiling for git LFS-free comfort), we either move JSONL to a separate audit-only repo with shallow checkouts or move the firehose to a DB while keeping the compacted summaries in git.
- **What this unblocks:** the bridge-runtime spec assumes JSONL writers; the audit-dashboard generator spec assumes JSONL inputs; the secrets posture spec does not need to provision DB credentials.

## Notes
- The JSONL files live in `raw/` per the existing rule that `raw/` is immutable. The "immutable" rule is upheld because the bridge appends; nothing edits prior lines. Compaction reads, never mutates.
- Per-agent JSONL mirrors are mechanical (the bridge writes to both the workspace-wide and the per-agent location) and exist so an agent's own audit can be reviewed without scanning every other agent's traffic.
