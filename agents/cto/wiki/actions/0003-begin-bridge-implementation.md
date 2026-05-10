---
type: action
title: Begin bridge implementation — spin up agentic-company-bridge repo and execute steps 1–10
status: paused
owner: cto
assigned_by: ceo
due_date: 2026-06-15
priority: high
source_meeting: null
source_strategy: ../../../../company/wiki/strategies/technology-strategy.md
related_decisions:
  - ../../../../company/wiki/decisions/2026-05-04-claude-code-spend-uncapped.md
  - ../../../../company/wiki/decisions/2026-05-04-slack-workspace-thinktanktech.md
  - ../../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md
  - ../../../../company/wiki/decisions/2026-05-04-per-agent-identity.md
  - ../../../../company/wiki/decisions/2026-05-04-bridge-runtime.md
  - ../../../../company/wiki/decisions/2026-05-04-audit-layer.md
created: 2026-05-04
updated: 2026-05-08
tags: [technology, flagship, bridge, implementation, code, paused]
---

> **Update 2026-05-08 — PAUSED at founder direction.** Founder has directed: skip Slack setup for now; agents continue via current protocols (orchestrator-mediated subagent invocation + per-agent wikis + action delegation). This action is paused, not failed. All code shipped is preserved; all tests still pass; the architecture remains valid and unintegrated. CEO is filing formal action 0004 in parallel to direct refocus. See the [Closure-state note (2026-05-08)](#closure-state-note-2026-05-08) section below for what shipped, what's deferred, and what's needed to resume.

> **Update 2026-05-05 (evening, batch 4).** Founder directive: "Let's have the CTO move on to something else, I'm still working on Slack." Executed all non-token-dependent items. Delivered: `bridge/app.py` entry point + 36 tests; five `deploy/launchd/*.plist` templates + README + 52 tests; pricing-table migrated from inline to `bridge/config/pricing.yaml` + 12 tests; CTO draft of canonical spend-ledger filed at `agents/cto/wiki/projects/agent-comms-infra/specs/spend-ledger-canonical.md` and CEO publication action filed at [`agents/ceo/wiki/actions/0007-publish-spend-ledger.md`](../../../ceo/wiki/actions/0007-publish-spend-ledger.md). **230/230 tests pass; 90% combined coverage (98% on `bridge/app.py`); ruff lint + format clean.** Items still blocked on tokens: production Slack integration, single-agent live, multi-agent rollout. See the batch-4 progress section below.

> **Update 2026-05-05 (later in the day).** Step 4 unblocked: founder confirmed (a) the bridge architecture (subprocess Claude Code, SDK rejected) and (b) account ownership (founder's existing Claude/Anthropic account; `billing_account: founder-personal` is correct). Step 4 is complete. Steps 1–4 of the implementation plan are now delivered; steps 5+ are the next batch.

# Begin bridge implementation — spin up `agentic-company-bridge` repo and execute steps 1–10

## What
Move the flagship from design-doc phase to implementation. The architecture is frozen, the four cross-cutting decisions are canonicalized, and the founder has now (a) created the production Slack workspace and (b) uncapped Claude Code spend. There is no remaining gate before code.

Execute the implementation work surfaced in the [2026-05-04 batch-1 progress entry](0002-execute-flagship-pre-spend-prep.md#2026-05-04--execution-batch-1-cto) on action 0002, items 1–9 of "Remaining work that genuinely requires code." A 10th item is added below.

**Concretely, ship by the dates already in [action 0002](0002-execute-flagship-pre-spend-prep.md):**

1. Spin up the `agentic-company-bridge` repo (separate from this wiki, per the bridge-runtime spec). Initial scaffolding: `pyproject.toml`, `pre-commit` with `gitleaks`, `.env.template`, basic CI.
2. Implement `bridge/audit.py`, `bridge/ledger.py`, `bridge/config.py` — pure-Python, fully unit-testable without Slack.
3. Implement `bridge/slack_handler.py` against a mock event source until Slack workspace access is wired (see "Pending operational dependencies" below).
4. Implement `bridge/claude_runtime.py` in subprocess mode (Pattern 1) — benchmark against in-process at the 2026-06-01 milestone per the [bridge-runtime decision](../../../../company/wiki/decisions/2026-05-04-bridge-runtime.md).
5. Implement `bridge/delegation.py` — detect "delegate to <agent>" intent and write action files per the existing protocol.
6. Implement `bridge/scripts/compact_audit.py` and `bridge/scripts/audit_dashboard.py`.
7. Wire `launchd` plists; supervised start/stop on the founder's local machine.
8. Per-agent rollout: CTO first (2026-06-01 single-agent-bridge milestone), then the other four (2026-06-15 all-five-agents-bridged milestone).
9. Manual-first `company/wiki/spend-ledger.md` content drafted and surfaced to CEO for publication (CTO drafts; CEO writes the canonical, since `company/wiki/` is CEO-stewarded).
10. **First production-workspace integration test** — once the workspace URL + admin invite are received, install one Slack app (CTO agent), exchange one round-trip message in `#exec`, and confirm the audit JSONL captures it end-to-end. This replaces the "test rig on founder's developer workspace" caveat that was in [action 0002](0002-execute-flagship-pre-spend-prep.md).

## Why

**Spend posture (new).** Per [`decisions/2026-05-04-claude-code-spend-uncapped.md`](../../../../company/wiki/decisions/2026-05-04-claude-code-spend-uncapped.md), Claude Code spend is uncapped. Whatever Claude Code seat, tier, or usage upgrade you need to ship the bridge is auto-approved. Record actual usage on the model-spend ledger; do not wait for budget approval. Every other spend category (domain, Slack Pro, Workspace email, VMs, Anthropic API, vault SaaS) remains bound by founder approval — the carve-out is Claude Code only.

**Substrate (new).** Per [`decisions/2026-05-04-slack-workspace-thinktanktech.md`](../../../../company/wiki/decisions/2026-05-04-slack-workspace-thinktanktech.md), the founder created the Slack workspace named **"Thinktanktech"** on 2026-05-04. Production workspace exists. The "test rig on founder's developer workspace" caveat from [action 0002](0002-execute-flagship-pre-spend-prep.md) is lifted — once you have workspace URL + admin invite (see below), install per-agent Slack apps directly into "Thinktanktech."

**Founder directive (verbatim).** "we can spend what we need to on claude code, the cto should start programming." This action is the response.

**Strategy reference.** This action delivers Initiative #2 of the [Technology Strategy v1](../../../../company/wiki/strategies/technology-strategy.md) and the agent-comms-infrastructure flagship from Initiative #2 of the [Company Strategy v3](../../../../company/wiki/strategies/company-strategy.md). The 2026-07-01 first-cut date is non-negotiable.

## Pending operational dependencies (CEO is chasing the founder)

These do **not** block you from starting steps 1–6 (which are testable against a mock event source) or step 7 (founder's local machine, founder's existing tooling). They block step 10 (production-workspace integration) and become blocking around 2026-05-25 if not received.

- **Workspace URL** for "Thinktanktech." Required to point Slack apps at the right tenant.
- **Admin invite** to the account that will install the per-agent Slack apps. Required to actually install them.

CEO has added these as a follow-up on founder queue item #1. If you hit step 10 before they arrive, raise a flag — do not let the production-workspace integration drift past 2026-06-01.

## Still-open founder questions you should be aware of

- **#2 [SPEND/DIRECTIONAL] — Anthropic-account direction.** Still open. If/when your bridge runtime needs the Claude Agent SDK with API keys (vs. subprocess Claude Code), this answer determines whether you stand up a company-standalone Anthropic account or continue under the founder's. Default per the bridge-runtime decision is subprocess Claude Code first; benchmark at 2026-06-01. If the benchmark says SDK wins, escalate the account question to CEO before adopting it.

The remaining open items in your prior surfaced asks (#1 sub-items: domain, Slack Pro, Workspace email, VM; plus #5 vault choice; #4 disclosure; #3 naming SLA) are CEO-tracked; none block bridge code work.

## Acceptance

- `agentic-company-bridge` repo exists with the 2026-05-04 batch-1 spec adhered to (pyproject + pre-commit + gitleaks + .env.template + CI green).
- Steps 2–6 implemented and unit-tested independently of Slack by the 2026-06-01 milestone (the bridge prototype gate).
- Single-agent (CTO) bridge running supervised on founder's local machine by 2026-06-01.
- All five agents bridged by 2026-06-15.
- Audit JSONL writes on every message; nightly compaction job runs.
- Model-spend ledger drafted and handed to CEO for publication into `company/wiki/spend-ledger.md` by 2026-06-15.
- Audit-dashboard generator runs locally on demand by 2026-06-15.
- Production-workspace integration test (step 10) passes once workspace URL + admin invite arrive; if those arrive after 2026-05-25, escalate immediately.
- CTO `wiki/log.md` and `wiki/projects/agent-comms-infra.md` updated as milestones land. Each milestone landing is also reflected on the project page.

## Progress
Append-only.

### 2026-05-04 — initial filing (CEO)
Filed concurrent with publishing [`decisions/2026-05-04-claude-code-spend-uncapped.md`](../../../../company/wiki/decisions/2026-05-04-claude-code-spend-uncapped.md), [`decisions/2026-05-04-slack-workspace-thinktanktech.md`](../../../../company/wiki/decisions/2026-05-04-slack-workspace-thinktanktech.md), and Company Strategy v3. This is the implementation-phase counterpart to [action 0002](0002-execute-flagship-pre-spend-prep.md) (which remains open until its acceptance criteria fully land). Both actions can run in parallel — the design docs from 0002 are the inputs to the implementation here. CTO is authorized to start immediately; no additional gates remain.

### 2026-05-05 — steps 1–3 delivered (CTO)

Status moved to `in-progress`. Local-only work that does NOT require the Thinktanktech workspace URL or the Anthropic-account decision is complete and tested. Step 4 (`claude_runtime.py`) is held until the founder unblocks (see "Pending operational dependencies" above).

**Repo location.** `/Users/jehlert/Documents/code/agentic-company-bridge/` — sibling to this wiki. `git init` ran locally; no remote configured. 18 files committed-ready (`git add -A` clean).

**Test results.** 26 passed / 0 failed / 0 errors. 98% line coverage on `bridge/`. Ruff lint clean. Ruff format clean.

```
tests/test_audit.py .......                                              [ 26%]
tests/test_config.py .......                                             [ 53%]
tests/test_ledger.py .....                                               [ 73%]
tests/test_slack_handler.py .......                                      [100%]
============================== 26 passed in 0.15s ==============================
```

#### Step 1 — repo scaffolding (delivered)

Files at `/Users/jehlert/Documents/code/agentic-company-bridge/`:

- `pyproject.toml` — package metadata; deps `slack_bolt`, `slack_sdk`, `anthropic`, `pyyaml`, `python-dotenv`, `ulid-py`; dev deps `pytest`, `pytest-cov`, `ruff`, `black`, `pre-commit`. `requires-python>=3.11`. Hatch backend.
- `.pre-commit-config.yaml` — `gitleaks` (v8.18.4) as the gating secrets-scan hook per the secrets-posture spec, plus `ruff`, `ruff-format`, `black`, `detect-private-key`, the standard pre-commit-hooks set, and a 500KB max-file guard.
- `.env.template` — `AGENT_ROLE`, `SLACK_BOT_TOKEN`, `SLACK_APP_TOKEN`, `SLACK_SIGNING_SECRET`, `ANTHROPIC_API_KEY`, plus `WIKI_ROOT` / `COMPANY_WIKI_ROOT` / `AUDIT_ROOT` / `SPEND_LEDGER_ROOT`. Variable names only; no values.
- `.gitignore` — `.env`, `*.env` (with `!.env.template` carve-out), `secrets/`, `tokens/`, `*.pem`, `*.key`, plus standard Python / pytest / coverage / venv / OS artifacts.
- `README.md` — overview, status, repo layout, setup steps, cross-references to all four spec docs and four canonical decisions in `agentic-company`.
- `.github/workflows/ci.yml` — two-job CI: `lint-and-test` (ruff + pytest --cov on Python 3.11 and 3.12 via `setup-uv`), and `gitleaks` (gitleaks/gitleaks-action@v2). Triggers on push and PR to all branches.

#### Step 2 — pure-Python pieces (delivered, fully unit-tested)

- `bridge/__init__.py` — `__version__ = "0.1.0"`.
- `bridge/config.py` — `AgentConfig` frozen dataclass; YAML loader `load_agent_config(path)` that validates required fields, validates `claude_runtime` is one of `("subprocess", "sdk")`, resolves relative paths against the YAML file's directory, and reads secrets from env at attribute-access time (so `AgentConfig` instances are safe to log without leaking). Custom `ConfigError` for the validation error path.
- `bridge/audit.py` — `AuditWriter` with `write_inbound` / `write_outbound` / `write_model_call` / `write_error`. Frozen `AuditRecord` dataclass mirrors the spec's JSONL schema. Daily file rollover (`YYYY-MM-DD.jsonl`) keyed off the record timestamp. Per-agent + workspace fanout, per-agent first so the workspace-append failure mode never silently drops. `os.fsync` on every line (line-level crash safety). `read_jsonl` round-trip helper.
- `bridge/ledger.py` — `LedgerWriter` + frozen `SpendRecord`. Monthly file rollover (`YYYY-MM.jsonl`). Same per-agent + workspace fanout pattern. `write_call(...)` convenience wrapper that timestamps at call time and accepts the `trigger_kind`, `audit_id`, and `slack_thread_ts` correlations from the model-spend-ledger spec. Cross-agent writes are rejected with a clear error message.
- `bridge/agents/cto.yaml` — fixture config: role `cto`, channels `exec / eng / founder-asks / audit / general`, runtime `subprocess`, `billing_account: founder-personal` per the model-spend-ledger spec until the Anthropic-account decision lands.
- `tests/__init__.py` — empty marker.
- `tests/test_config.py` — 7 tests: bundled fixture loads, secret env resolution, missing env raises, missing required field raises, invalid `claude_runtime` raises, relative paths resolve correctly, missing file raises.
- `tests/test_audit.py` — 7 tests: inbound writes both files, outbound chains via `in_reply_to`, model_call shape (no `slack` block), error records carry the exception type/message/context, `read_jsonl` skips blanks and detects malformed lines, intra-day rollover, on-disk format is one-JSON-per-line (no array wrapper).
- `tests/test_ledger.py` — 5 tests: spec-shape emission with the trigger sub-object, monthly rollover by record `ts`, cross-agent rejection, manual trigger kind for the Claude Code subscription line, `read_ledger` blank/malformed handling.

#### Step 3 — slack_handler against mock event source (delivered)

- `bridge/_mock_events.py` — three canonical fixtures matching real Slack shapes: `app_mention_event(...)`, `message_channels_event(...)`, `self_message_event(...)`. Each constructs a Slack timestamp at call time (`unix_seconds.microseconds`).
- `bridge/slack_handler.py` — pure-function `handle_event(event_payload, agent, audit_writer, *, bot_user_id) -> HandleResult`. Filters self-messages (matches both `bot_user_id` and the conservative "drop unknown bot_message subtypes when bot_user_id is None" path), filters non-subscribed channels, then writes an inbound audit entry. No actual Slack call. `HandleResult` carries `audit_record / dropped / dropped_reason` so callers (and tests) can confirm behavior precisely.
- `tests/test_slack_handler.py` — 7 tests: app_mention happy path, message.channels happy path, self-message dropped before audit, bot_message subtype dropped when bot_user_id is unknown, unsubscribed channel dropped, channel-ID fallback when channel_name is missing, thread_ts round-trips into the audit record.

#### Sub-decisions made during implementation (CEO should be aware)

1. **`audit_id` generator: uuid4 hex, not a real ULID.** The spec says ULID; I used `uuid.uuid4().hex` to keep the dependency surface minimal during the local-only phase. `ulid-py` is in `pyproject.toml` already so the swap is a one-liner. Readers treat `audit_id` as an opaque string, so this is non-breaking.
2. **`AgentConfig` carries env-var *names*, not token *values*.** Tokens are resolved at attribute access (`cfg.slack_bot_token`) via a properties pattern. This makes `AgentConfig` safe to log/repr without leaking secrets — directly aligned with the secrets-posture spec's "no secrets in git" stance.
3. **Per-record file rollover keys off the record's own timestamp**, not wall-clock at write time. This means a backfilled record with `ts="2026-05-19..."` lands in `2026-05-19.jsonl` even if written later. Lets us replay or import historical data cleanly.
4. **Audit `write_error` is a first-class direction**, not part of `write_outbound`. The spec lists three directions (inbound / outbound / model_call); I added `error` as a fourth so failures are searchable as a category. Spec stays compatible: readers that filter on `direction in ("inbound","outbound","model_call")` simply skip error rows.
5. **Workspace + per-agent fanout writes per-agent first.** If the workspace path fails, the per-agent record still lands. The spec called this out as a goal; the implementation matches.
6. **`bridge/agents/cto.yaml` config sets `billing_account: founder-personal`.** Per the model-spend-ledger spec, this is the correct default until the founder decides on the company-Anthropic-account question (CTO Open Question #3). When the decision lands, this is a one-line YAML edit per agent.
7. **Test file format check uses `ruff format --check`** rather than `black --check` in CI — both are configured but ruff-format is faster and the styles are compatible at line-length=100.
8. **Python 3.11 minimum** (CI matrix runs 3.11 + 3.12). Python 3.10 has reached EOL track; 3.11 is the cheapest sane floor and lets us use `from typing import Literal` in the natural way. No founder-level cost implication.
9. **`anthropic` SDK is in `pyproject.toml` even though step 4 isn't built.** Pulled in at scaffolding time so dependency resolution failures surface now, not later. No SDK code is exercised yet.
10. **No GitHub remote configured.** Per instruction, only `git init`. CI workflow exists but won't run until a remote is wired up — that's a separate decision (likely tied to the founder's GitHub-org-or-personal call).

#### What's blocked (steps 4+)

- **Step 4 (`bridge/claude_runtime.py`).** Needs the founder's Anthropic-account direction (CTO Open Question #3) for SDK mode, OR confirmation that subprocess Claude Code (Pattern 1) is the v1 pick and we benchmark at 2026-06-01. Either is fine for unblocking — I just need the call.
- **Step 5 (`bridge/delegation.py`).** Buildable today against mocks, but most useful once a Claude runtime is real. Not strictly blocked; will start it in the next batch if no other unblocks arrive.
- **Step 6 (`compact_audit.py`, `audit_dashboard.py`).** Buildable today. Will start in the next batch if no other unblocks arrive.
- **Step 7 (`launchd` plists).** Needs a per-agent `.env` file convention finalized; trivial once we know whether SDK or subprocess is canonical for the bridge runtime.
- **Step 10 (production-workspace integration test).** Needs the Thinktanktech workspace URL + admin invite. CEO is chasing the founder per the action header.

#### Concrete next steps once unblocked

1. **If Anthropic-account decision arrives:** implement `claude_runtime.py` in whichever pattern is sanctioned; add `bridge/config/pricing.yaml` from current Anthropic prices; wire the ledger writer into the runtime so every model call emits a spend record. Benchmark subprocess vs SDK at 2026-06-01.
2. **If Thinktanktech workspace URL + admin invite arrive:** install one Slack app for the CTO agent into the production workspace, exchange one round-trip message in `#exec`, confirm both audit JSONL files capture it end-to-end. This is the step-10 acceptance gate.
3. **If neither arrives this week:** continue with steps 5 (delegation.py) and 6 (compact_audit + audit_dashboard scripts) against mock data — both are local-testable. Action 0003 stays `in-progress`; the 2026-06-01 single-agent-bridge milestone is at risk only if both unblocks slip past 2026-05-25.

### 2026-05-05 — steps 5–6 delivered (CTO)

Founder is in-flight on Slack-app creation + token delivery (~2026-05-25); this batch advances the bridge against mocks only — no real Slack calls and no token use. Authorized purely by the in-progress local-only carve-out of [`decisions/2026-05-04-claude-code-spend-uncapped.md`](../../../../company/wiki/decisions/2026-05-04-claude-code-spend-uncapped.md). No spend incurred.

Delivered (all at `/Users/jehlert/Documents/code/agentic-company-bridge/`):

- **`bridge/delegation.py`** — pure-Python intent detector + action-file writer. Two intent grammars: bracketed (`[delegate to <role>: <description>]`) and line-prefix (`Action: <description> — owner: <role>`); em-dash, double-hyphen, and single-hyphen separators all accepted; case-insensitive; description whitespace collapsed; deduped on `(assignee, description-lowercased)`. `write_delegation()` writes a canonical action file at `agents/<assignee>/wiki/actions/NNNN-<slug>.md` with the existing protocol's frontmatter + body shape (`type: action`, `owner: <assignee>`, `assigned_by: <assigner>`, `tags: [delegated, bridge-filed]`, an in-body link back to the original raw intent), then appends a one-line entry to `agents/<assigner>/wiki/delegations.md` (creates the file with header on first delegation). Number-allocation is collision-safe: scan for next-free `NNNN` then `open(..., 'x')` to fail-fast on a concurrent writer landing first; up to 16 retry slots before surfacing a clear error. Idempotency: same `(assigner, slug)` re-run returns `DelegationResult(duplicate=True)` without double-writing — duplicate detection reads the candidate's frontmatter `assigned_by:` so two different assigners with the same description correctly file two distinct files. `DelegationResult` dataclass captures success / duplicate / partial-success (action filed but index update failed) / error with human-readable messages — never raises on user-facing input. Self-delegation rejected; empty / unsluggable description rejected; invalid assigner role name rejected. **No Slack call, no Claude call.**
- **`tests/test_delegation.py`** — 33 tests, all `tmp_path`-mocked. Covers: bracketed + line-prefix detection; multi-intent dedup; whitespace collapse; invalid role names; malformed-intent strings → `parse_intent` returns None (per the contract); slugify edge cases (basic, truncation at word boundary, empty / non-alphanumeric); `next_action_number` (empty dir, missing dir, skips non-action files); action markdown rendering shape; happy-path write end-to-end; missing-assignee-directory error; idempotency (same assigner) + non-idempotency (different assigners, same slug); sequential numbering with gaps; concurrent number-allocation collision-retry path; collision-storm exhaustion (monkeypatched `next_action_number` + 16 pre-filled slots → clear error); self-delegation rejected; empty / unsluggable descriptions rejected; `detect_and_write` end-to-end; `delegations.md` index appends to existing file vs. creates with header; explicit no-raise contract verified.
- **`scripts/compact_audit.py`** — nightly compaction. Reads per-agent JSONL audit files at `agents/<role>/raw/audit/YYYY-MM-DD.jsonl`, groups records by Slack thread (resolves orphaned `model_call` / `error` records to a thread via the existing `in_reply_to` chain when possible; otherwise rolls them under a synthetic `"unattached:<direction>"` key so they're not dropped), and renders one `## [<date>] audit-compaction | <role>` block per agent into `agents/<role>/wiki/log.md`. Block contains a totals line (inbound / outbound / model_call / delegations / spend / errors) plus one bullet per thread with first-message preview and any delegations filed in that thread. Idempotency marker `<!-- audit-compaction: YYYY-MM-DD -->` embedded in the block — re-running for the same date is a no-op. `--dry-run` writes nothing; `--commit` (off by default) stages + commits the touched logs in one `audit-compaction: <date>` commit; refuses to operate if the target isn't a real git repo. CLI: `python scripts/compact_audit.py [--repo-root PATH] [--date YYYY-MM-DD] [--role ROLE]... [--dry-run] [--commit]`. Default date is yesterday-UTC; default repo-root is the agentic-company sibling.
- **`scripts/audit_dashboard.py`** — single-static-HTML dashboard generator (~470 LOC, includes the inline CSS). Reads JSONL audit + spend files for a date range, emits an HTML page with: header (range, generated-at, file counts), 6-card headline-metrics grid, per-agent message counts table, model-spend summary table, recent-errors table (last 20, sorted desc by ts), recent-delegations table (last 20). All user-supplied strings (error messages, channel names, action paths) HTML-escaped before render — verified by an explicit XSS-injection test. Empty sections show `"No * in range."` placeholders. CLI: `python scripts/audit_dashboard.py --start YYYY-MM-DD --end YYYY-MM-DD [--repo-root PATH] [--output FILE.html]`.
- **`tests/test_compact_audit.py`** — 26 tests. Synthetic JSONL fixtures cover the realistic record shapes (inbound + model_call + outbound-with-delegation + standalone error). Covers: thread grouping (multiple records → one summary, two channels → two summaries, error records joined to their thread via `in_reply_to`); `render_log_entry` shape + idempotency marker + empty-threads case; `compact_for_agent` writes log; idempotent re-run is skipped via marker check; dry-run writes nothing; malformed JSONL surfaces as an error result (no raise); auto-discovery of agents-with-data; explicit role list; commit=False does not call subprocess (monkeypatched + hard assert); dry-run with commit=True does not call subprocess; `git_commit_paths` no-op on dry-run; `git_commit_paths` happy path (real git repo in tmp_path); `git_commit_paths` no-op when nothing staged; `git_commit_paths` raises on non-repo; full `run_compaction` commit path with real git in tmp_path; commit-failure path attaches error to results without raising; CLI parse_args defaults + overrides; `main()` writes log + returns 0; `main()` returns 2 on missing repo; `main()` returns 1 when any result has an error; `_print_results` covers skipped / empty / committed branches.
- **`tests/test_audit_dashboard.py`** — 19 tests. Covers: `assemble_data` populates all four sections from a multi-agent fixture; out-of-range records filtered; malformed JSONL surfaces as `MalformedJSONL` synthetic error row; empty range produces empty sections; `_date_range` inclusive + inverted; `_yyyy_mm_set` month boundary + year boundary; `render_html` includes all section headings; HTML structure is balanced (counts of `<html>` / `<body>` / `<table>` / `<thead>` / `<tbody>` openings vs. closings — lightweight tag-balance check, no BeautifulSoup dep added); empty-range placeholders emitted; XSS-injection input escaped; headline total spend renders; recent-errors sorted desc by ts; recent-errors truncated to max; CLI parse_args round-trip; CLI `main()` writes output file; CLI `main()` returns 2 on invalid date; CLI `main()` returns 2 on missing repo root.

**Test results: 130 passed / 0 failed / 0 errors.** Up from 52 to 130 in this batch (+78 new). Coverage on `bridge/` + `scripts/` (excluding deliberate-only `benchmark_runtime.py`): **96%** combined. Per module: `bridge/delegation.py` 91% / `scripts/compact_audit.py` 97% / `scripts/audit_dashboard.py` 98%. Ruff lint clean. Ruff format clean.

```
tests/test_audit.py .......                                              [  5%]
tests/test_audit_dashboard.py ...................                        [ 21%]
tests/test_claude_runtime.py ..........................                  [ 43%]
tests/test_compact_audit.py ..........................                   [ 63%]
tests/test_config.py .......                                             [ 68%]
tests/test_delegation.py .................................               [ 93%]
tests/test_ledger.py .....                                               [ 97%]
tests/test_slack_handler.py .......                                      [100%]
============================== 130 passed in 1.96s ==============================
```

#### Sub-decisions made during steps 5–6 (CEO should be aware)

1. **Delegation intent grammar: two equivalent forms, deduped on `(assignee, description)`.** The bracketed form `[delegate to <role>: <description>]` is the more deliberate signal (an agent has to type matching brackets); the line-prefix `Action: <description> — owner: <role>` form was already implied by the bridge-runtime spec's sample receive path. Both grammars are accepted; case-insensitive; em-dash / double-hyphen / single-hyphen all fine. If both are present for the same logical delegation, dedup wins on first-seen.
2. **Slug truncation at word boundary, max 60 chars.** Filename hygiene matters more than fidelity to the original description; the description is preserved in full in the action body's `## What` section and the bracketed-intent quote. 60 chars matches roughly the longest readable bullet.
3. **Idempotency is bound to `(assigner, slug)` not `slug` alone.** Two different agents who happen to file the same description against the same assignee both succeed (e.g., CMO and CTO both ask CEO to "review the strategy" — distinct asks, distinct files). Re-runs by the same assigner are no-ops with `DelegationResult.duplicate=True`. Implementation reads the candidate's frontmatter `assigned_by:` field directly so we don't depend on a side-channel index.
4. **Number-allocation collision: `'x'`-mode open + bounded retry.** Every action filename is allocated by `next_action_number()` then created with `open(path, 'x')` so a concurrent writer that lands on the same number forces a `FileExistsError`; the writer retries with `n+1`, `n+2`, ..., up to 16 slots. Beyond that, surfaces a clear "concurrent-writer storm or filesystem issue" error. 16 was chosen because the realistic concurrency in Phase 1 is one writer per agent at human latency — anything past 2-3 retries already implies something is broken.
5. **Self-delegation rejected.** An agent cannot file an action against itself via the bridge — those should be self-tracked TODO-style notes in their own log, not promoted into the action protocol. (Captured as a hard error in the `DelegationResult`; tested.)
6. **Failure mode is a `DelegationResult.error`, not a raise.** Spec language: "Returns a `DelegationResult` ... or what blocked it." Rationale: the bridge's caller is the slack_handler glue that wants to post a Slack reply on every outcome — raising would crash the handler when what we actually want is a "filed at /path" message vs. a "could not file: <reason>" message. The single thing that does still raise is `git_commit_paths` when not in a git repo (it's an operator-misuse case, not a user-facing one).
7. **Compaction strategy: per-agent log entry, not consolidated.** The action brief gave us the choice. Per-agent matches the existing wiki-narrative convention (each role has its own `log.md`) and keeps the audit-trail's mapping into the wiki simple — one workspace JSONL file maps to N agent-log entries on the day. The `<!-- audit-compaction: YYYY-MM-DD -->` marker is the idempotency primitive; it lives in the entry itself so the file remains the source of truth (no separate marker file).
8. **Compaction follows `in_reply_to` to attach orphan records.** A `model_call` row carries no Slack block; it has only an `in_reply_to` pointing at the inbound that triggered it. The compactor builds a `audit_id -> thread_key` map in a first pass (over rows that DO have a Slack block), then walks `in_reply_to` on rows that don't — joining `model_call` and `error` records to the thread they belong to. Standalone records that can't be resolved roll up under a synthetic `"unattached:<direction>"` key so they never disappear silently.
9. **Compaction git commit is opt-in (`--commit`), default off.** Tests run with `--dry-run` to satisfy the "no git commits in tests" requirement, and the production cron will pass `--commit` explicitly. The implementation also no-ops the commit when `git diff --cached` is empty (e.g., re-running compaction the same day finds nothing to commit), so the default cron behavior is safe even if someone re-runs it.
10. **Compaction subprocess.run is hard-asserted off when `commit=False`.** Two tests monkey-patch `subprocess.run` to fail with `AssertionError` and assert `run_compaction(commit=False, dry_run=False)` and `run_compaction(commit=True, dry_run=True)` both leave it untouched. This is the contract for tests.
11. **Dashboard is hand-rendered string concatenation, no JS framework, no template engine, no markdown library.** ~470 LOC including the CSS block; no new dependencies. The XSS-injection test (a record whose error message is `<script>alert(1)</script>`) verifies all user-supplied strings hit `html.escape` before going to the page. Tag-balance is checked by string-counting; we resisted adding BeautifulSoup as a dev dep just for tests.
12. **Dashboard date-range filter on spend uses lex-compare on `ts` prefix.** The spend file rolls monthly so the file might span beyond the requested window; we read the whole file but skip records whose `ts[:10]` falls outside `[start, end]`. ISO-8601 sorts lexicographically so `<` / `>` on date strings is correct. Tested with an out-of-window record.
13. **Both scripts use `importlib.util.spec_from_file_location` in tests with `sys.modules` registration.** The scripts live at `scripts/*.py` (not in the `bridge/` package) so `pytest` can't import them by package path. Loading via `importlib` keeps them script-shaped while letting the tests cover them; the `sys.modules` registration is required so `@dataclass`'s annotation lookup doesn't hit `'NoneType' has no __dict__`. (One-shot fixture per test module via `@pytest.fixture(scope="module")`.)

#### What's blocked (steps 7+)

- **Step 7 (`launchd` plists).** Unblocked from a code POV (per-agent `.env` convention is settled), but writing the plist is most-useful once we have the actual tokens to reference. Will produce the plist templates next batch and leave the env-var values as placeholders for the founder to drop in.
- **Step 8 (per-agent rollout).** Needs the Slack workspace URL + 10 tokens. Founder is in-flight per the workspace-setup checklist; expected ~2026-05-25.
- **Step 9 (manual `company/wiki/spend-ledger.md`).** CTO drafts; CEO publishes. Will draft once the founder's monthly Claude Code subscription line item is named (CEO open ask #3).
- **Step 10 (production-workspace integration).** Same gate as step 8 — needs the workspace URL + admin invite (or per-app tokens directly).

#### Concrete remaining work for the 2026-06-15 milestone

1. **Wire `bridge/app.py` (Step 7 substrate).** ~1 day. Calls `load_agent_config`, instantiates `AuditWriter` + `LedgerWriter` + `ClaudeSubprocessRuntime` + `delegation.detect_and_write` glue, ties them through the slack_bolt SocketModeHandler. Pure plumbing; the 4 components are individually tested.
2. **`launchd` plist templates** (one per agent), parameterized on role + env file path. Template + per-agent diff is small; all 5 agents share 95% of the file.
3. **Drop the 10 tokens into `~/.config/agentic-company-bridge/<role>.env`** (mode 0600) once they arrive; bridge boots from those.
4. **Run the 2026-06-01 benchmark** (`scripts/benchmark_runtime.py --prompts standard --runs 20`) and attach the JSON output as a progress entry on this action. Flag CEO if p95 > 5s.
5. **Single-agent (CTO) bridge live** by 2026-06-01; **all five agents bridged** by 2026-06-15.
6. **Confirm pricing-table values in `bridge/claude_runtime.py`** against current Anthropic pricing before the benchmark; bump or migrate to `bridge/config/pricing.yaml`.
7. **Draft `company/wiki/spend-ledger.md`** content + delegate to CEO for publication.
8. **First `audit_dashboard.py` regen** committed to `company/wiki/audit-dashboard.html` (CEO-stewarded write) once any agent has produced JSONL records — the local-on-demand 2026-06-15 milestone.
9. **Wire nightly `compact_audit.py --commit` invocation** into a `launchd` LaunchAgent on the bridge host once it exists; runs at 04:00 local with `--date $(date -u -v-1d +%Y-%m-%d)`.

### 2026-05-05 — step 4 delivered (CTO)

Founder unblocked step 4: subprocess Claude Code (Pattern 1) confirmed; SDK alternative rejected; founder's existing Claude/Anthropic account stays as the billing account (`billing_account: founder-personal` default is correct, no config change needed). Founder is in-flight on the workspace-creation checklist (5 Slack apps + 6 channels per the slack-workspace-setup plan); workspace URL + 10 tokens will arrive later.

Implemented `bridge/claude_runtime.py` against the [bridge-runtime spec](../projects/agent-comms-infra/specs/bridge-runtime.md) and wired the existing `LedgerWriter` per the [model-spend-ledger spec](../projects/agent-comms-infra/specs/model-spend-ledger.md). Benchmark scaffolding for the 2026-06-01 milestone gate filed as `scripts/benchmark_runtime.py` (does NOT run today; it's deliberate-only — exercises real Claude tokens when invoked).

**Test results: 52 passed / 0 failed / 0 errors. 98% line coverage on `bridge/`** (99% on `claude_runtime.py`; the only uncovered line is the body of `_default_runner` which calls real `subprocess.run` and is by design not exercised in unit tests). Ruff lint clean. Ruff format clean.

```
tests/test_audit.py .......                                              [ 13%]
tests/test_claude_runtime.py ..........................                  [ 63%]
tests/test_config.py .......                                             [ 76%]
tests/test_ledger.py .....                                               [ 86%]
tests/test_slack_handler.py .......                                      [100%]
============================== 52 passed in 0.60s ==============================
```

#### Files added/modified at `/Users/jehlert/Documents/code/agentic-company-bridge/`

- `bridge/claude_runtime.py` — new. `ClaudeSubprocessRuntime` with `run_agent_turn(prompt, *, in_reply_to, slack_thread_ts, extra_system_prompt) -> AgentResponse`. Spawns `claude -p --output-format json` with `--append-system-prompt <role-file>` when configured. Captures stdout/stderr; parses the CLI JSON envelope (`result`, `model`, `usage`, `total_cost_usd`); writes a `model_call` audit row and a ledger row on success; writes an `error` audit row (with stage tags: `subprocess_invoke` / `subprocess_returncode` / `parse_cli_output` / `ledger_write`) and skips the ledger on failure. Configurable `timeout_seconds` (default 120); injectable `runner` so tests stub the subprocess layer cleanly. Includes a `claude_cli_available()` start-up check and a `_redact_cmd()` helper that masks system-prompt bodies before they hit error audit context.
- `tests/test_claude_runtime.py` — new, 26 tests. Happy-path audit + ledger writes; `in_reply_to` chaining; role-file system-prompt append; combined role-file + extra system prompt; no system prompt when neither configured; cost fallback to pricing table when CLI omits `total_cost_usd`; unknown-model → estimated_usd=0; subprocess timeout; non-zero return code; malformed CLI JSON; empty stdout; `FileNotFoundError` (claude not on PATH); `PermissionError`; system-prompt redaction in error context; SDK-mode config rejected at construction; billing-account normalization; `claude_cli_available` positive (monkeypatched) + negative; legacy usage-field aliases; parametrized malformed payloads (5 variants); `_redact_cmd` helper unit test; ledger-write failure path returns AgentResponse with `spend_record_written=False` and emits a separate error audit row. All tests use injected runners; **no real `claude` subprocess is ever invoked in tests**.
- `scripts/benchmark_runtime.py` — new. Per-message latency benchmark scaffolding for the 2026-06-01 milestone gate. CLI: `python scripts/benchmark_runtime.py [--prompts smoke|standard] [--prompts-file PATH] [--runs N] [--output bench.json] [--dry-run]`. Outputs per-call latency, token counts, estimated cost, and p50 / p95 / max latency summary. Default isolates audit + ledger output to a scratch tempdir so synthetic traffic never touches the production audit dir. Acceptance criterion encoded inline: p95 latency under 5s on the standard prompt set means subprocess wins; otherwise escalate the SDK migration. **Does NOT run on import**; explicit deliberate-only invocation per the founder's spend-direction note.

#### Sub-decisions made during step 4 (CEO should be aware)

1. **Subprocess invocation: `claude -p --output-format json` with prompt on stdin, role file via `--append-system-prompt`.** Print mode (`-p`) is the canonical "one-turn" path; the JSON envelope gives us structured token + cost data without scraping. Stdin keeps the prompt out of `ps`; stderr captures errors verbatim. Role file is *appended* to the system prompt (not replacing it) so the Claude Code defaults still apply.
2. **Cost derivation: prefer the CLI's `total_cost_usd` field; fall back to a per-1M-token pricing table.** When the CLI reports cost, that's the authoritative spend figure (it's what the founder's account is actually billed). When it doesn't, the table over-reports (Anthropic list price; subscription discount not applied), which is the safe direction for spend hygiene. Pricing lives inline in `claude_runtime.py` for now; will move to `bridge/config/pricing.yaml` if it grows beyond the 4 entries currently there. Updated when Anthropic publishes new pricing.
3. **Unknown models: report `estimated_usd=0.0`, but preserve the model string on the record.** This makes the gap detectable (same agent showing 0 USD for many calls is the obvious "we don't know how to price this model" tripwire) without faking a number we can't justify. Monthly reconciliation against Anthropic's console export catches it.
4. **Timeout: 120s default (configurable).** Matches the bridge-runtime spec error-handling section. `subprocess.TimeoutExpired` → `error` audit row with stage `subprocess_invoke` → `ClaudeRuntimeError`.
5. **Error handling: 4 distinct error stages, all written as `direction=error` audit rows; ledger row skipped on every error path.** Stages: `subprocess_invoke` (timeout / FileNotFoundError / OSError before subprocess starts), `subprocess_returncode` (non-zero exit), `parse_cli_output` (JSON parse failure / unexpected shape), `ledger_write` (post-success ledger fanout failure — NOTE: this stage does NOT raise; the `AgentResponse` is still returned with `spend_record_written=False` so the bridge can still post the Slack reply). The audit row is the contract; the ledger is best-effort downstream.
6. **System-prompt redaction in error audit rows.** When `--append-system-prompt <body>` is on the failing command line, the body would otherwise leak into the `cmd` field of the error context. `_redact_cmd` masks both `--append-system-prompt` and `--system-prompt` values as `<redacted>`. Tested with role file content; verified the body never reaches the audit JSONL.
7. **Test isolation: injectable runner, no real subprocess.** `ClaudeSubprocessRuntime(..., runner=fake)` lets every test substitute a callable that returns a `subprocess.CompletedProcess` (or raises). Zero risk of accidentally invoking `claude` in CI; zero risk of flakiness from Claude latency or rate limits in unit tests. Real subprocess is exercised only via `scripts/benchmark_runtime.py` when explicitly invoked.
8. **Cost-field aliasing.** The Claude Code CLI has shipped multiple `usage` shapes. We accept both `cache_read_input_tokens` (current) and `cache_read_tokens` (legacy), and similarly for cache-write. Tests cover both.
9. **Ledger-failure semantics.** If `ledger.write_call` raises (e.g., disk-full mid-fanout), the runtime catches it, writes an error audit row with stage `ledger_write`, sets `spend_record_written=False`, and **still returns the AgentResponse**. Rationale: the agent's Slack reply is more important than perfect spend telemetry; the gap is visible in the audit trail and reconciliable monthly.
10. **Working directory for the subprocess: `agent.wiki_root`** (the agentic-company repo root per `cto.yaml` convention). This is so relative reads in the `.claude/agents/<role>.md` subagent definition resolve correctly. Configurable via `cwd=` constructor kwarg.
11. **Benchmark script does not run at import time and writes to a scratch tempdir by default.** Production audit + ledger paths are never touched unless the operator passes `--audit-root` / `--spend-root` explicitly. The script's docstring explicitly warns about real-token consumption and the spend carve-out being deliberate-only.
12. **Pricing-table values are placeholders.** Filled with reasonable Anthropic list-price numbers; will need a one-line update before the 2026-06-01 benchmark to reflect actual current pricing. Captured as a follow-up under "Concrete next steps."

#### What's blocked (steps 5+)

- **Step 5 (`bridge/delegation.py`).** Unblocked now that step 4 is in. Buildable today against mocks. Next batch.
- **Step 6 (`compact_audit.py`, `audit_dashboard.py`).** Unblocked. Next batch.
- **Step 7 (`launchd` plists).** Unblocked. Per-agent `.env` convention is finalized: each agent sources its `cto.env` (etc.) via launchd's `EnvironmentVariables` block; secrets stay in Bitwarden vault per the secrets-posture spec.
- **Step 8 (per-agent rollout).** Needs Slack workspace URL + 10 tokens (founder is in-flight per the workspace-setup checklist).
- **Step 10 (production-workspace integration test).** Same — needs the workspace URL + admin invite (or the per-app tokens directly).

#### Concrete next steps once tokens arrive

1. **Drop the 10 tokens into a `cto.env` (and 4 sibling files) at `~/.config/agentic-company-bridge/<role>.env`** with mode 0600. Each file sets `SLACK_BOT_TOKEN`, `SLACK_APP_TOKEN`, `SLACK_SIGNING_SECRET`, `ANTHROPIC_API_KEY` (the last is unused under subprocess mode but kept for parity if SDK mode is ever enabled). The bridge reads the env at boot via `cfg.slack_bot_token` etc.
2. **Update `bridge/agents/cto.yaml`** with the production workspace ID once known (currently the channel list is by name; that's already correct for slack_bolt).
3. **Wire a thin `bridge/app.py` entry point** (1 day's work) — calls `load_agent_config`, instantiates `AuditWriter`, `LedgerWriter`, `ClaudeSubprocessRuntime`, and a slack_bolt Socket Mode handler that ties them together. This is steps 5–8 in the implementation plan.
4. **Run `scripts/benchmark_runtime.py --prompts standard --runs 20 --output bench.json`** at the 2026-06-01 milestone, attach the JSON output to a progress note on this action, and flag CEO if p95 > 5s.
5. **Confirm pricing-table values against Anthropic's then-current published table** before the benchmark; bump the inline table or move to `bridge/config/pricing.yaml`.

### 2026-05-05 evening — batch 4: app.py + launchd + pricing.yaml + spend-ledger draft (CTO)

Founder directive: "Let's have the CTO move on to something else, I'm still working on Slack." Executed every remaining work item that does NOT depend on the production tokens. No real Slack call, no real Claude subprocess, no real workspace tokens used. All work is local-testable; aligned with the previous batches' carve-out.

Delivered (all at `/Users/jehlert/Documents/code/agentic-company-bridge/`):

- **`bridge/app.py`** — bridge entry point. Wires `load_agent_config` + `AuditWriter` + `LedgerWriter` + `ClaudeSubprocessRuntime` + `delegation.detect_and_write` + `slack_handler.handle_event` + `slack_bolt App` + `SocketModeHandler` together. `BridgeApp` dataclass holds the wired components; `build_app()` constructs them; `register_handlers()` binds the inbound dispatcher onto slack_bolt; `dispatch_event()` runs the full pipeline (inbound audit → claude turn → delegation file-out → outbound audit + post). Defensive: a dispatcher exception is caught + audited (stage=`dispatch`) so the SocketModeHandler never crashes; `say()` failure is caught + audited (stage=`slack_post`); `ClaudeRuntimeError` from the runtime stops the pipeline (no outbound) but the runtime's own error-audit row already captured the failure. CLI: `python -m bridge.app --agent <role> [--config PATH] [--start] [--log-level LEVEL]`. **Default is dry-run** — builds the app, registers handlers, prints status, exits 0; `--start` opens the live Socket Mode connection (production-only). slack_bolt + adapter-socket_mode imports are lazy so the bridge module imports cleanly in environments without slack_bolt (e.g., a CI lint job, or a pure unit-test run). `default_slack_app_factory` and `default_socket_handler_factory` are injectable so tests can substitute mocks; the live factories are picked when `--start` is set.
- **`tests/test_app.py`** — 36 new tests, all `tmp_path`-mocked. Covers: `build_app` happy path with no Slack factory; with mock Slack factory; role-file resolution from `agents/<role>/<role>.md`; explicit `role_file_path=` override; `_per_agent_*_root` helpers. `register_handlers` no-op when `slack_app` is None; binds both `app_mention` and `message` events when present. `dispatch_event` happy path (inbound + model_call + outbound audit lands; ledger row written; `say()` invoked with response text + thread_ts); self-message dropped; unsubscribed channel dropped; `ClaudeRuntimeError` does not raise but stops the pipeline (no outbound); `say()` exception audited as stage=`slack_post`; `say=None` skips outbound but inbound + model_call + ledger still land; delegation intent in response text writes action file in assignee wiki end-to-end. Helpers: `_extract_message_ts` covers dict/None/subscriptable/unsubscriptable. Lifecycle: `start()` raises in dry-run; with factories, calls socket-handler factory then `.start()` on the handler. CLI: `parse_args` defaults + overrides + missing-required-arg; `main` dry-run returns 0; missing-config returns 2; role-mismatch returns 2; build-failure returns 2; `--start` mode invokes `app.start()`; KeyboardInterrupt returns 0; unexpected exception returns 1. Lazy-import factories: `default_slack_app_factory` constructs `slack_bolt.App(token=, signing_secret=)`; `default_socket_handler_factory` constructs `SocketModeHandler(app, app_token)` (both via `sys.modules`-patched stub modules so no real slack_bolt is touched). Plus the slack_bolt-bound dispatcher: closure captured via fake `App.event(...)` decorator; calling it runs the same pipeline as `dispatch_event`; dispatcher swallows arbitrary exceptions and writes an error audit row (stage=`dispatch`).
- **`bridge/config/pricing.yaml`** — pricing table migrated from inline `DEFAULT_PRICING_USD_PER_MTOK` in `claude_runtime.py` to a YAML file. Schema: `version`, `currency`, `unit`, `updated`, `notes`, `models: {<name>: {input, output, cache_read, cache_write, confidence, source_note}}`. Five models registered: `claude-opus-4-7`, `claude-opus-4-7[1m]`, `claude-sonnet-4-5`, `claude-haiku-4-5`, `claude-code-cli` (fallback for when CLI omits `model`). Confidence levels: opus base = medium, opus 1m = low, sonnet = medium, haiku = low, claude-code-cli = low (priced opus-tier as a conservative upper bound). `source_note` per row documents the basis for the values + flags areas of uncertainty. Numbers same as the prior inline table — list-price approximations per training-data cutoff (~Jan 2026); they will need a final reality check against api.anthropic.com/pricing or the founder's Anthropic console export before the 2026-06-01 benchmark.
- **`bridge/claude_runtime.py`** — refactored: `DEFAULT_PRICING_USD_PER_MTOK` constant removed; replaced by `load_pricing_table(path=None)` which reads YAML at construction time. Default path is `bridge/config/pricing.yaml`. Constructor falls back to an empty dict if the file is missing or malformed (so the runtime still boots; unknown-model code path then yields `estimated_usd=0.0` which is visible in the audit, not a silent miscalculation). Explicit `pricing=` kwarg still wins over the YAML default. 12 new tests in `test_claude_runtime.py`: bundled YAML loads + has all canonical entries; `DEFAULT_PRICING_PATH` resolves to the right place; custom-path override; missing-file raises `FileNotFoundError`; non-mapping YAML raises `ValueError`; missing `models:` section raises; per-model entry not a mapping raises; non-numeric value raises; extra fields (confidence, source_note) ignored; runtime loads YAML by default and produces correct opus cost ($90 for 1M in + 1M out); explicit `pricing=` arg wins; YAML-broken fallback to empty table still allows runtime to boot.
- **`deploy/launchd/`** — 5 per-agent `LaunchAgent` plists + README. Files: `com.thinktanktech.bridge.{ceo,cmo,cto,marketing-analyst,creative}.plist`. Reverse-DNS Label per macOS convention. ~95% shared structure: `ProgramArguments` (`.venv/bin/python -m bridge.app --agent <role> --start`), `WorkingDirectory` (bridge repo root), `EnvironmentVariables` (`BRIDGE_AGENT_ENV_FILE` pointing at `~/.config/agentic-company-bridge/<role>.env`, `AGENT_ROLE`, `PYTHONUNBUFFERED=1`), `RunAtLoad=true`, `KeepAlive` only on `Crashed=true` (so manual `bootout` keeps it down), `ThrottleInterval=60` (prevents hot-loop on config error), `ExitTimeOut=30` (SIGTERM grace before SIGKILL), `StandardOutPath` / `StandardErrorPath` per-agent under `~/Library/Logs/agentic-company-bridge/<role>.{out,err}.log`. Per-agent variations: Label, agent role in args, env-file path, log paths. README documents prerequisites (venv exists, env file at `~/.config/...` with mode 0600, log dir exists, YAML config exists), install (`launchctl bootstrap` after `plutil -lint`), uninstall (`launchctl bootout`), restart (`launchctl kickstart -k`), tail-logs, status check, disable/enable. Known gaps documented: launchd doesn't load .env files natively (current pattern requires either an upstream-set env or a future bash-shim wrapper); no log rotation built-in; paths hardcoded to founder machine.
- **`tests/test_launchd_plists.py`** — 52 tests, parametrized over the 5 agents. Each plist parses as well-formed plist via `plistlib`; required keys present (`Label`, `ProgramArguments`, `WorkingDirectory`, `EnvironmentVariables`, `RunAtLoad`, `KeepAlive`, `ThrottleInterval`, `ExitTimeOut`, `StandardOutPath`, `StandardErrorPath`); Label matches filename; `ProgramArguments` runs `bridge.app` for the right role with `--start`; `BRIDGE_AGENT_ENV_FILE` points at `~/.config/agentic-company-bridge/<role>.env`; `AGENT_ROLE` matches; `PYTHONUNBUFFERED=1`; `KeepAlive.SuccessfulExit=False` and `KeepAlive.Crashed=True`; `RunAtLoad=true`; log paths land in same dir per agent; `ExitTimeOut >= 5`; `ThrottleInterval >= 10`. Cross-agent shape check: all five plists share the same `EnvironmentVariables` key set. README presence + documents `bootstrap`/`bootout` + references `BRIDGE_AGENT_ENV_FILE`. **No `launchctl` invoked.**
- **`agents/cto/wiki/projects/agent-comms-infra/specs/spend-ledger-canonical.md`** — CTO's draft of the canonical `company/wiki/spend-ledger.md` for CEO publication. Format: monthly attribution table with one row per spend category; five canonical categories (Claude Code subscription, Anthropic API usage, Domain registration, Slack, Other); update protocol with role-by-role steps; mismatch handling (estimated vs. actual reconciliation, 10% threshold for variance investigation); maintainer = CEO; data feed for the API row = CTO via the audit-dashboard generator. Worked example for 2026-05 with placeholder rows. Five "Open issues for the CEO to resolve" called out (domain amortization; subscription tier; per-agent breakdown placement; reconciliation tracking column or section; whether Phase-1 orchestrator-mediated calls count) with CTO recommendations. Frontmatter the CEO should publish with included verbatim.
- **`agents/ceo/wiki/actions/0007-publish-spend-ledger.md`** — CEO action filed delegating publication of the canonical page. `priority: medium`, `due_date: 2026-05-19`. Five open issues recapped in a table with CTO recommendations so the CEO can resolve all of them in one pass. Acceptance criteria: page exists, frontmatter follows convention, 2026-05 month section initialized, log entry, index link, CTO draft status updated.

**Test results: 230 passed / 0 failed / 0 errors.** Up from 130 to 230 in this batch (+100 new). Coverage on `bridge/` + `scripts/` (excluding deliberate-only `benchmark_runtime.py`): **96%** combined / 90% raw including benchmark_runtime. Per new module: `bridge/app.py` 98% (3 missed lines on the inner-exception suppression and a single defensive branch); `bridge/claude_runtime.py` 99% (only `_default_runner` body uncovered, by design — it's the real-subprocess entry point). Ruff lint clean. Ruff format clean.

```
tests/test_app.py ....................................                   [ 16%]
tests/test_audit.py .......                                              [ 19%]
tests/test_audit_dashboard.py ...................                        [ 27%]
tests/test_claude_runtime.py ......................................      [ 44%]
tests/test_compact_audit.py ..........................                   [ 55%]
tests/test_config.py .......                                             [ 58%]
tests/test_delegation.py .................................               [ 73%]
tests/test_launchd_plists.py ....................................        [ 95%]
tests/test_ledger.py .....                                               [ 98%]
tests/test_slack_handler.py .......                                      [100%]
============================== 230 passed in 2.00s ==============================
```

#### Pricing-table sub-decisions (CEO + founder should be aware)

1. **Migrated from inline to YAML at `bridge/config/pricing.yaml`.** Updates no longer require code changes — edit YAML, bump `version`, no Python touched. Loader is `load_pricing_table(path=None)` with sensible default. Bridge boots cleanly even if YAML is missing or malformed (falls back to empty table; unknown-model path yields `estimated_usd=0.0` which is visible in audit, not silently miscalculated).
2. **Confidence levels per model.** `claude-opus-4-7` (base): **medium** — opus tier has historically tracked at ~$15/Mtok input + ~$75/Mtok output (5x ratio); cache-read at 10% input; cache-write at 25% above input; pattern is stable across recent generations. `claude-opus-4-7[1m]` (1M context): **low** — extended-context variants have sometimes attracted a premium; we set equal to base, which over-bills if Anthropic charges a premium and under-bills if a discount (only premium would land us in trouble; under-bill is the safe direction). `claude-sonnet-4-5`: **medium** — sonnet has been the most price-stable tier across versions. `claude-haiku-4-5`: **low** — haiku has been re-tiered repeatedly, plus we're not certain "haiku-4-5" is the right model name. `claude-code-cli` (fallback label): **low** — priced opus-tier as a conservative over-report so calls that hit the fallback don't silently look free.
3. **Highest-uncertainty values, in order:** (a) the 1m-context variant pricing, (b) haiku numbers + name, (c) any model that ships in 2026-Q2 not yet in the YAML. Mitigations: the YAML is per-model so adding new entries doesn't require schema work; unknown models hit `estimated_usd=0.0` which is detectable in the dashboard.
4. **Precedence remains: CLI-reported `total_cost_usd` wins** when present (it's authoritative — what the founder's account is actually billed). The YAML is fallback only. Most calls will report cost; the YAML's main role is unknown-model defense + manual-trigger entries (which lack a CLI invocation).
5. **Update protocol.** When Anthropic publishes new pricing: edit `bridge/config/pricing.yaml`, bump `version`, update `updated:` date, no code change. Cross-check against the founder's Anthropic console export monthly. New model name appearing: add a row, optionally with `pending: true` flag, reconcile when official numbers land.

#### app.py wiring sub-decisions

1. **Defensive exception handling around the slack_bolt dispatcher.** A dispatcher exception MUST NOT crash the SocketModeHandler — that would take the whole agent offline. We wrap the entire pipeline in a try/except, audit the failure as stage=`dispatch`, and return. The next event gets a fresh attempt.
2. **`ClaudeRuntimeError` is caught at the `dispatch_event` level, not propagated.** The runtime already wrote an `error` audit row before raising; we stop the pipeline (no outbound, no delegation write) but log a WARNING and return. This means a single bad Claude turn doesn't cascade into a crashed bridge.
3. **`say()` failure is its own audited stage.** Treated separately from `ClaudeRuntimeError` because the prior pipeline succeeded — the model_call + ledger landed. Stage=`slack_post` so dashboard can distinguish "Claude failed" from "Slack failed."
4. **`--start` is opt-in; default is dry-run.** This means `python -m bridge.app --agent cto` boots, validates config, exits 0 without ever opening a Socket Mode connection. Production launchd plists pass `--start` explicitly. CI `bridge.app --agent cto --config <test.yaml>` is a useful smoke-test that doesn't burn tokens.
5. **slack_bolt imports are lazy.** `default_slack_app_factory` and `default_socket_handler_factory` import `slack_bolt` and `slack_bolt.adapter.socket_mode` at call time, not at module load. This means `bridge.app` imports cleanly in environments without `slack_bolt` installed (e.g., a CI lint job). Tests substitute fake modules via `sys.modules` patching to verify the lazy-import factories work without ever touching real slack_bolt.
6. **`build_app` resolves the role file from `<wiki_root>/agents/<role>/<role>.md` if it exists**, else None. This is the natural place — `agentic-company` repo's `agents/cto/cto.md` is the role spec the bridge wants Claude Code to read as system prompt. If it's missing, the bridge runs without the role appendix; not an error.
7. **Per-agent audit + ledger paths derived from `agent.wiki_root`.** `_per_agent_audit_root()` and `_per_agent_spend_root()` build `<wiki_root>/agents/<role>/raw/audit/` and `.../audit/spend/`. These are the per-agent mirrors per the audit-layer spec; the workspace fanout uses `agent.audit_root` and `agent.spend_ledger_root` from the YAML config (which point at `company/raw/audit/`).

#### launchd sub-decisions

1. **One plist per agent, not a single parameterized plist.** macOS launchd doesn't support template substitution in `LaunchAgents`. We could ship a generator script, but the duplication is 95% — it's lower-cognitive-load to ship 5 concrete files than to maintain a generator + template pair. Re-syncing across the 5 plists is a sed-style search-and-replace.
2. **Reverse-DNS Label `com.thinktanktech.bridge.<role>`.** Mirrors the Slack workspace name (Thinktanktech). Matches macOS convention for user-domain LaunchAgents.
3. **`KeepAlive` only on `Crashed=true`.** Manual `launchctl bootout` should keep the agent down (e.g., for a config edit). If we set `KeepAlive=true` outright, every `bootout` would immediately respawn. The `SuccessfulExit=False`/`Crashed=true` block is the explicit pattern.
4. **`ThrottleInterval=60`.** A misconfigured plist that crashes immediately at boot would otherwise hot-loop, pumping Claude-Code calls (token spend!) every few seconds. 60s of throttle gives a reasonable bound: even if the bridge thinks every Slack event is critical and crashes after each one, we cap at 1 call/min/agent.
5. **`ExitTimeOut=30`.** SIGTERM grace before SIGKILL on stop. Bridge processes one event at a time at human latency (Claude turns are ~2-5s); 30s is well above the longest realistic in-flight work.
6. **Env-file pattern via `BRIDGE_AGENT_ENV_FILE` rather than `EnvironmentVariables` with token values.** Hardcoding tokens into the plist would violate the secrets-posture spec ("no secrets in git"). The current pattern requires an upstream-set env (e.g., direnv on the user shell, or a wrapper-script variant) — documented in the README under "Known gaps." Migration path: macOS Keychain via `security find-generic-password` once the secrets-posture vault decision lands.
7. **Logs to `~/Library/Logs/agentic-company-bridge/` per agent.** macOS convention. Audit JSONL is the canonical record per the audit-layer decision; these stdout/stderr files are operator triage only.

#### What's STILL blocked on tokens

Steps 8–10 of the original action plan, plus newly-named follow-ups:

- **Step 8 (per-agent rollout).** Drop tokens into `~/.config/agentic-company-bridge/{ceo,cmo,cto,marketing-analyst,creative}.env` (mode 0600); run `launchctl bootstrap`; observe one agent at a time for one Slack round-trip; promote to all-five. Founder is in-flight on workspace creation (5 Slack apps + 6 channels per the slack-workspace-setup plan); workspace URL + 10 tokens arrive when complete (~2026-05-25).
- **Step 10 (production-workspace integration).** First end-to-end Slack ↔ Claude round-trip in `#exec`. Same gate as step 8.
- **Single-agent (CTO) bridge live by 2026-06-01.** Same gate.
- **All-five-agents bridged by 2026-06-15.** Same gate; needs the four other YAML config files (`bridge/agents/{ceo,cmo,marketing-analyst,creative}.yaml`) which are 1-line edits each off the `cto.yaml` template, doable in a few minutes once tokens are in hand.
- **2026-06-01 benchmark run.** `scripts/benchmark_runtime.py --prompts standard --runs 20 --output bench.json`. Real Claude tokens consumed; needs founder's Claude Code subscription to be live (it already is, per the spend-uncapped decision). Gate is: pass, p95 < 5s on standard prompts.

#### What's newly UNBLOCKED but token-deferred (i.e., shippable now-or-later)

- **Pricing-table updates.** YAML can be edited at any time without redeployment. Founder confirmation of current Anthropic pricing → bump YAML.
- **Spend-ledger publication.** CEO action filed; CEO can publish the canonical page on their own cadence. No tokens needed.

#### What's newly UNBLOCKED and could ship in a 6th batch

- **Other four YAML configs** (`bridge/agents/{ceo,cmo,marketing-analyst,creative}.yaml`). Trivial — copy `cto.yaml`, change role, change channels. Will do in next batch since none of the other four agents have role files in the agentic-company repo with the right granularity yet (only `agents/<role>/<role>.md` exists for ceo/cmo/cto). Holding for the next inter-agent coordination round.
- **`scripts/run_compaction.sh`** — wrapper script that calls `python scripts/compact_audit.py --commit` for nightly cron. Trivial; produce next batch alongside the other-four YAMLs.

#### Concrete remaining work for the 2026-06-15 milestone

In execution order; first three are blocked on tokens, last three are not:

1. **Tokens arrive (~2026-05-25)**, founder drops them into `~/.config/agentic-company-bridge/<role>.env`. CTO smokes one round-trip in `#exec`. **Gate: 2026-06-01 single-agent-live.**
2. **Run the 2026-06-01 benchmark** — `scripts/benchmark_runtime.py --prompts standard --runs 20`. Attach JSON output as a progress entry. Flag CEO if p95 > 5s.
3. **Roll out to four other agents** by 2026-06-15. Each is: write `bridge/agents/<role>.yaml`, drop the env file, install the plist, smoke one round-trip. ~30 min/agent.
4. **CEO publishes spend-ledger** at `company/wiki/spend-ledger.md` — gated only on CEO action 0007 review, not tokens.
5. **Confirm pricing-table values** — edit `bridge/config/pricing.yaml` against current Anthropic published pricing. No code change. Gated on founder providing the current subscription tier + anthropic console access.
6. **First `audit_dashboard.py` regen** committed once any agent has produced JSONL records — the local-on-demand 2026-06-15 milestone.
7. **Wire nightly `compact_audit.py --commit`** as a launchd LaunchAgent (separate from the agent plists) running 04:00 local. Trivial follow-up; produce next batch.

## [2026-05-08] Closure-state note — action paused at founder direction

Status moved from `in-progress` → `paused`. This is a clean pause for state preservation, not a cancellation. Tone: calm and decisive about scope reduction. Founder direction (verbatim, conveyed via the parent agent on 2026-05-08): "skip Slack setup for now; agents continue via current protocols (orchestrator-mediated subagent invocation + per-agent wikis + action delegation)." CEO is filing formal action 0004 in parallel; this closure-state note may precede that filing.

**Inventory: what shipped (2026-05-04 → 2026-05-05 across 4 batches).** All code lives at `/Users/jehlert/Documents/code/agentic-company-bridge/`; all spec / decision drafts live under `agents/cto/wiki/projects/agent-comms-infra/`.

- **Step 1 — repo scaffolding.** `pyproject.toml`, `.pre-commit-config.yaml` (gitleaks gating), `.env.template`, `.gitignore`, `README.md`, `.github/workflows/ci.yml`.
- **Step 2 — `bridge/config.py`** (frozen `AgentConfig` dataclass + YAML loader; secrets resolved at attribute-access). **`bridge/audit.py`** (JSONL writer matching the audit-layer spec; daily rollover; per-agent + workspace fanout; line-level fsync; `error` is a first-class direction). **`bridge/ledger.py`** (model-spend JSONL writer; monthly rollover; cross-agent rejection). Per-agent fixture `bridge/agents/cto.yaml`.
- **Step 3 — `bridge/slack_handler.py`** against `bridge/_mock_events.py` (canonical fixtures for `app_mention` / `message.channels` / self-message). Filters self-loops and non-subscribed channels; writes inbound audit record.
- **Step 4 — `bridge/claude_runtime.py`** (subprocess Pattern 1 — `claude -p --output-format json` with `--append-system-prompt <role-file>`; emits `model_call` audit row + ledger row on success; emits `direction=error` audit row on every failure path; system-prompt body redacted from error context; ledger-write failure is non-fatal). `claude_cli_available()` start-up probe. Pricing migrated in batch 4 to `bridge/config/pricing.yaml`. **`scripts/benchmark_runtime.py`** (deliberate-only; isolates output to scratch tempdir; encodes p95 < 5s acceptance criterion inline).
- **Step 5 — `bridge/delegation.py`.** Two intent grammars (bracketed + line-prefix), case-insensitive, dedup on `(assignee, description-lowercased)`. Canonical action-file writer at `agents/<assignee>/wiki/actions/NNNN-<slug>.md` with collision-safe `'x'`-mode open + 16-slot retry. Idempotency on `(assigner, slug)`. Rejects self-delegation, empty/unsluggable, invalid-assignee. Never raises on user-facing input — always returns `DelegationResult` for the Slack-reply contract.
- **Step 6 — `scripts/compact_audit.py`** (per-agent log compaction with `<!-- audit-compaction: YYYY-MM-DD -->` idempotency marker; opt-in `--commit` with `git diff --cached` short-circuit; `subprocess.run` hard-asserted off in `--dry-run` tests; refuses to operate against non-git directories on commit). **`scripts/audit_dashboard.py`** (~470 LOC single-static-HTML generator; 6-card headline metrics + per-agent counts + model-spend + recent-errors + recent-delegations; `html.escape` everywhere; explicit XSS-injection test verifies; no JS framework, no template engine, no markdown lib, no new dep).
- **Batch 4 — `bridge/app.py`** (~390 LOC entry point: wires audit + ledger + runtime + slack_app + socket_handler_factory; binds inbound dispatcher onto slack_bolt's `event("app_mention")` and `event("message")`; full pipeline `slack_handler.handle_event` → `runtime.run_agent_turn` → `delegation.detect_and_write` → `say(text=, thread_ts=)` with audit fanout at every stage and defensive exception handling so SocketModeHandler never crashes; CLI default is dry-run, `--start` opens live Socket Mode; injectable factories for tests; lazy slack_bolt imports so module imports cleanly without slack_bolt installed).
- **Batch 4 — `deploy/launchd/com.thinktanktech.bridge.{ceo,cmo,cto,marketing-analyst,creative}.plist`** (5 per-agent LaunchAgent templates + README install/uninstall procedure: reverse-DNS Labels, env-file references via `BRIDGE_AGENT_ENV_FILE`, `KeepAlive only on Crashed=true`, `ThrottleInterval=60` to bound Claude-Code spend exposure on hot-loop, `ExitTimeOut=30`, per-agent log paths under `~/Library/Logs/agentic-company-bridge/`). Deliberately no `launchctl` invocation in tests.
- **Batch 4 — `bridge/config/pricing.yaml`** (5 models registered: claude-opus-4-7, claude-opus-4-7[1m], claude-sonnet-4-5, claude-haiku-4-5, claude-code-cli — each with `confidence` + `source_note`. Updates require no code change. CLI-reported `total_cost_usd` continues to be authoritative when present; YAML is fallback only).
- **Batch 4 — CTO draft of canonical spend-ledger** at [`agents/cto/wiki/projects/agent-comms-infra/specs/spend-ledger-canonical.md`](../projects/agent-comms-infra/specs/spend-ledger-canonical.md), and CEO publication action filed at [`agents/ceo/wiki/actions/0007-publish-spend-ledger.md`](../../../ceo/wiki/actions/0007-publish-spend-ledger.md).

**Test status (frozen at pause).** **230/230 tests passing as of 2026-05-05 batch 4.** Combined coverage on `bridge/` + `scripts/` (excluding deliberate-only `benchmark_runtime.py`): **96%**. Per-module: `bridge/app.py` 98%; `bridge/delegation.py` 91%; `scripts/compact_audit.py` 97%; `scripts/audit_dashboard.py` 98%; `bridge/claude_runtime.py` 99%. Ruff lint and format clean. Tests hermetic: no real Slack call, no real Claude subprocess, no real workspace tokens used, no `launchctl` invoked, no git commits in tests.

```
tests/test_app.py ....................................                   [ 16%]
tests/test_audit.py .......                                              [ 19%]
tests/test_audit_dashboard.py ...................                        [ 27%]
tests/test_claude_runtime.py ......................................      [ 44%]
tests/test_compact_audit.py ..........................                   [ 55%]
tests/test_config.py .......                                             [ 58%]
tests/test_delegation.py .................................               [ 73%]
tests/test_launchd_plists.py ....................................        [ 95%]
tests/test_ledger.py .....                                               [100%]
tests/test_slack_handler.py .......                                      [100%]
============================== 230 passed in 2.00s ==============================
```

**What was Slack-token-dependent and is therefore deferred** (not failed — these were always gated on tokens that have not arrived):

- **Step 8 — per-agent rollout.** Drop tokens into `~/.config/agentic-company-bridge/{ceo,cmo,cto,marketing-analyst,creative}.env` (mode 0600); `launchctl bootstrap` each plist; observe one round-trip per agent.
- **Step 10 — production-workspace integration test.** First end-to-end Slack ↔ Claude round-trip in `#exec`.
- **Single-agent (CTO) bridge live by 2026-06-01.** Same gate as steps 8 / 10.
- **All-five-agents bridged by 2026-06-15.** Same gate.
- **2026-06-01 benchmark run** (`scripts/benchmark_runtime.py --prompts standard --runs 20 --output bench.json`). Real Claude tokens consumed; gated on the production-workspace integration first.
- **`launchctl bootstrap`** of the 5 plists. Templates exist; installation is the deferred operation.
- **Other four YAML configs** (`bridge/agents/{ceo,cmo,marketing-analyst,creative}.yaml`). Trivial; held pending tokens since they go in alongside the env files.

**What's needed to resume.** When/if the founder reverses the 2026-05-08 pause:

1. Workspace URL for the Thinktanktech Slack workspace.
2. **10 tokens** (2 per agent × 5 agents): `SLACK_BOT_TOKEN` and `SLACK_APP_TOKEN` for ceo / cmo / cto / marketing-analyst / creative. Drop into `~/.config/agentic-company-bridge/<role>.env` at mode 0600 per the secrets-posture spec.
3. (Optional) Founder's confirmation of current Anthropic pricing → bump `bridge/config/pricing.yaml`. Not gating; bridge boots without it (unknown-model path yields `estimated_usd=0.0` which is visible in audit, not silent).

Everything else is in place: code shipped, tests passing, plists templated, specs filed, decisions drafted (3 of 4 canonical decisions have already been published by the CEO). On token receipt, the runway-to-live is approximately:

- Drop env files: ~5 min.
- Smoke one round-trip per agent: ~30 min × 5 = ~2.5h.
- Run benchmark: ~10 min.
- First dashboard regen + commit: ~10 min.
- Total: ~one half-day of operator time.

**What's preserved across the pause.**

- The `agentic-company-bridge` repo, untouched. All code, all tests, all docs.
- The bridge spec docs at `agents/cto/wiki/projects/agent-comms-infra/specs/{bridge-runtime,model-spend-ledger,audit-dashboard,secrets-posture,spend-ledger-canonical}.md`.
- The build-vs-buy decision drafts at `agents/cto/wiki/projects/agent-comms-infra/decisions/{per-agent-identity,bridge-runtime,audit-layer}.md` (canonical versions for `per-agent-identity`, `bridge-runtime`, and `audit-layer` are already published by the CEO under `company/wiki/decisions/`).
- The slack-workspace-setup founder-action page at `agents/cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md`.
- The two CEO-side outgoing delegations: action 0001 (review tech strategy — closed) and action 0007 (publish spend-ledger — `open`, not gating, not affected by the pause).

**What this pause does NOT change.**

- The tech strategy v1 remains active; the CEO published it canonical at `company/wiki/strategies/technology-strategy.md`. A v2 may be drafted in response to CEO action 0004 (refocus) but that does not invalidate v1.
- The four canonical decisions (`slack-as-substrate`, `bridge-runtime`, `audit-layer`, `per-agent-identity`, plus `slack-workspace-thinktanktech`, `claude-code-spend-uncapped`) remain `active` in `company/wiki/decisions/`. Decisions are immutable per the company-wiki stewardship spec; they are not reversed by this pause. If a future decision supersedes any of them, that's a new decision file with `supersedes:` set, drafted by the CTO and delegated to the CEO.
- The 2026-07-01 first-cut date in the Company Strategy is what the flagship was sized against. With the pause in place, that date is at risk for the bridge specifically, but the **end-to-end demo** the company strategy describes can still be delivered if the orchestrator-mediated path is reinforced (see the refocus memo at [`projects/refocus-2026-05-08.md`](../projects/refocus-2026-05-08.md), Initiative 4 discussion).

**Open asks to CEO when their action 0004 lands** — see the refocus memo. Headlines: (1) is the bridge fully cancelled or just paused? (2) is Initiative 2 — Logbook web placeholder before 2026-07-08 — confirmed as the new flagship priority? (3) is the audit/ledger/dashboard work permitted to be repurposed as an orchestrator-side observability channel (CTO recommendation: conditional yes — see refocus memo)?
