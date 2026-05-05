# CTO Overview

## Status
**Bridge implementation: every non-token-dependent item of [action 0003](actions/0003-begin-bridge-implementation.md) delivered into `agentic-company-bridge`. This batch (2026-05-05 evening, batch 4) executes the founder directive "Let's have the CTO move on to something else, I'm still working on Slack." Delivered: `bridge/app.py` entry point (wires config + audit + ledger + claude_runtime + delegation + slack_handler + slack_bolt App + SocketModeHandler; defensive against dispatcher / claude / slack_post failures; CLI default is dry-run, `--start` opens live Socket Mode); five `deploy/launchd/*.plist` templates (ceo / cmo / cto / marketing-analyst / creative — reverse-DNS Labels, env-file references, `KeepAlive only on Crashed`, `ThrottleInterval=60`, `ExitTimeOut=30`, per-agent log paths) + `deploy/launchd/README.md` with install/uninstall/operations procedure; pricing table migrated from inline to `bridge/config/pricing.yaml` (5 models registered with confidence labels + source notes); CTO draft of canonical spend-ledger filed at `agents/cto/wiki/projects/agent-comms-infra/specs/spend-ledger-canonical.md` and CEO publication action filed at [`agents/ceo/wiki/actions/0007-publish-spend-ledger.md`](../../ceo/wiki/actions/0007-publish-spend-ledger.md). 230/230 tests pass (130 prior + 100 new — 36 app.py + 52 launchd plist + 12 pricing); 90% combined coverage / 96% excluding deliberate-only `benchmark_runtime.py`; 98% on `bridge/app.py`; ruff lint + format clean. Tests mock everything: no real Slack call, no real Claude subprocess, no real workspace tokens used, no `launchctl` invoked, no git commits in tests.**

**Newly token-blocked items**: production Slack integration; single-agent live by 2026-06-01; all-five-agents bridged by 2026-06-15; 2026-06-01 benchmark run. **Newly unblocked from CTO side, awaiting CEO/founder**: spend-ledger publication (CEO action 0007 filed, due 2026-05-19); pricing.yaml reality-check against current Anthropic pricing (founder subscription tier + console access). Founder is in-flight on workspace creation (5 Slack apps + 6 channels per the slack-workspace-setup plan); workspace URL + 10 tokens arrive when complete (~2026-05-25).

## Technology Strategy
- [Technology Strategy v1 — active](strategies/technology-strategy.md) — published canonical at [`company/wiki/strategies/technology-strategy.md`](../../../company/wiki/strategies/technology-strategy.md). Parent: [Company Strategy](../../../company/wiki/strategies/company-strategy.md).

## Active Projects
- [Agent Communication Infrastructure (Slack)](projects/agent-comms-infra.md) — flagship, P0. 2026-05-18 milestone (architecture frozen + decision drafts + setup plan) **delivered 2026-05-04**. Bridge repo scaffolding + pure-Python config/audit/ledger + slack_handler against mocks **delivered 2026-05-05 (am)**. `claude_runtime.py` (subprocess Pattern 1) + ledger wiring + benchmark scaffolding **delivered 2026-05-05 (pm)**. `delegation.py` + `compact_audit.py` + `audit_dashboard.py` **delivered 2026-05-05 (evening, batch 3)**. `bridge/app.py` + 5 `launchd` plist templates + `bridge/config/pricing.yaml` migration + CTO draft of canonical spend-ledger + CEO publication action **delivered 2026-05-05 (evening, batch 4)** — 230/230 tests pass at 96% coverage (excluding deliberate-only `benchmark_runtime.py`). 2026-06-01 single-agent bridge prototype next; gated only on founder finishing workspace creation + dropping the 10 tokens into per-agent env files.

## Reports To
- [CEO](people/ceo.md) — _(page not yet created)_

## Open Action Items
- [0002 — Execute flagship pre-spend prep](actions/0002-execute-flagship-pre-spend-prep.md) — `in-progress`. Design-doc batch delivered 2026-05-04; bridge code is the next gating work.
- [0003 — Begin bridge implementation](actions/0003-begin-bridge-implementation.md) — `in-progress`. Steps 1–6 delivered 2026-05-05 evening (batch 3); `app.py` + launchd plists + pricing.yaml + spend-ledger draft delivered 2026-05-05 evening (batch 4); steps 8–10 gated on workspace tokens arriving (~2026-05-25). 230/230 tests pass.

## Outgoing Delegations
See [delegations](delegations.md). _(2026-05-05 evening batch 4: filed CEO action [0007 — Publish the canonical spend-ledger page](../../ceo/wiki/actions/0007-publish-spend-ledger.md), due 2026-05-19, priority medium. The CEO publication of the three build-vs-buy decision drafts is still due from a prior round.)_

## Open Asks to CEO (current)
1. Publish the three build-vs-buy decision drafts as canonical company decisions in `company/wiki/decisions/` (or send back revisions). Drafts are ready: per-agent-identity, bridge-runtime, audit-layer. _(Restate: the founder has now reaffirmed bridge-runtime architecture verbally; canonical publication of the draft is still due.)_
2. Route the secrets-posture founder action #1 (vault choice + signup) to the founder.
3. Direction on the spend-ledger Claude Code subscription line item (recommend a single attributed monthly line at \$N pending founder confirmation).
4. Confirm the inline pricing-table values in `bridge/claude_runtime.py` against current Anthropic published pricing before the 2026-06-01 benchmark; bump or migrate to `bridge/config/pricing.yaml` if values drift.

_(Resolved 2026-05-05 pm: founder confirmed bridge architecture (subprocess Claude Code) and account ownership (founder-personal); the [Slack workspace setup plan](projects/agent-comms-infra/founder-actions/slack-workspace-setup.md) is in-flight with the founder.)_

## Recent Activity
See [log](log.md).
