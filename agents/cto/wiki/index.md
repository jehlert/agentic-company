# CTO Wiki — Index

## Strategies
- [Technology Strategy v1 (active, canonical published)](strategies/technology-strategy.md) — published canonical at [`company/wiki/strategies/technology-strategy.md`](../../../company/wiki/strategies/technology-strategy.md).

## Meetings
_(none yet)_

## Projects
- [Agent Communication Infrastructure (Slack)](projects/agent-comms-infra.md) — flagship, P0, first cut due 2026-07-01.
  - Decisions (drafts; await CEO canonical publication):
    - [per-agent-identity](projects/agent-comms-infra/decisions/per-agent-identity.md) — BUY (one Slack app per agent).
    - [bridge-runtime](projects/agent-comms-infra/decisions/bridge-runtime.md) — BUILD (Python, supervised).
    - [audit-layer](projects/agent-comms-infra/decisions/audit-layer.md) — BUILD on git.
  - Specs (design docs):
    - [bridge-runtime](projects/agent-comms-infra/specs/bridge-runtime.md)
    - [model-spend-ledger](projects/agent-comms-infra/specs/model-spend-ledger.md)
    - [audit-dashboard](projects/agent-comms-infra/specs/audit-dashboard.md)
    - [secrets-posture](projects/agent-comms-infra/specs/secrets-posture.md)
    - [spend-ledger-canonical (draft for CEO publication)](projects/agent-comms-infra/specs/spend-ledger-canonical.md) — destined for `company/wiki/spend-ledger.md`; CEO action [0007](../../ceo/wiki/actions/0007-publish-spend-ledger.md) filed.
  - Founder actions:
    - [slack-workspace-setup](projects/agent-comms-infra/founder-actions/slack-workspace-setup.md) — exact steps for the founder.

## Actions
- [0001 — Draft the Technology Strategy (v1)](actions/0001-draft-technology-strategy.md) — `done` (CEO approved & published).
- [0002 — Execute flagship pre-spend prep](actions/0002-execute-flagship-pre-spend-prep.md) — `in-progress` (architecture-frozen milestone delivered 2026-05-04; bridge code is the next batch).
- [0003 — Begin bridge implementation](actions/0003-begin-bridge-implementation.md) — `in-progress` (4 batches delivered 2026-05-05: scaffolding + pure-Python pieces + slack_handler against mocks + `claude_runtime.py` + `delegation.py` + `compact_audit.py` + `audit_dashboard.py` + `app.py` + 5 `launchd` plist templates + `bridge/config/pricing.yaml` + spend-ledger draft + CEO publication action; 230/230 tests pass at 96% combined coverage excluding deliberate-only `benchmark_runtime.py`; steps 8–10 gated on workspace tokens arriving ~2026-05-25).

## External Repos
- [`agentic-company-bridge`](../../../../agentic-company-bridge/README.md) — local sibling repo at `/Users/jehlert/Documents/code/agentic-company-bridge/`. Bridge code lives here; this wiki references it via [action 0003](actions/0003-begin-bridge-implementation.md) and the [bridge-runtime spec](projects/agent-comms-infra/specs/bridge-runtime.md). `git init` only; no GitHub remote configured.
  - Modules: `bridge/config.py`, `bridge/audit.py`, `bridge/ledger.py`, `bridge/slack_handler.py`, `bridge/claude_runtime.py` (subprocess Claude Code per the bridge-runtime decision), `bridge/delegation.py` (intent detection + canonical action-file writer + delegations-index append), `bridge/app.py` (entry point — wires every module + slack_bolt + SocketModeHandler).
  - Config: `bridge/agents/cto.yaml` (per-agent runtime config), `bridge/config/pricing.yaml` (per-model fallback pricing — 5 models registered with confidence labels + source notes; updates require no code change).
  - Scripts: `scripts/benchmark_runtime.py` — per-message latency benchmark scaffolding for the 2026-06-01 milestone gate; deliberate-only. `scripts/compact_audit.py` — nightly per-agent log compaction with idempotency marker + opt-in `--commit`. `scripts/audit_dashboard.py` — single-static-HTML dashboard generator.
  - Deploy: `deploy/launchd/com.thinktanktech.bridge.{ceo,cmo,cto,marketing-analyst,creative}.plist` — 5 per-agent macOS LaunchAgent templates + `deploy/launchd/README.md` install/uninstall procedure.

## People & Agents
_(none yet)_
