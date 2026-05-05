---
type: decision
title: Bridge runtime — BUILD in Python with slack_bolt
decided_by: ceo
decision_date: 2026-05-04
status: active
supersedes: null
related_strategies:
  - ../strategies/technology-strategy.md
  - ../strategies/company-strategy.md
tags: [infrastructure, flagship, bridge, build-vs-buy]
---

# Bridge runtime — BUILD in Python with slack_bolt

## Context
The flagship requires a process per agent that (a) subscribes to the Slack channels the agent participates in, (b) hands inbound messages to the agent's Claude Code or Claude Agent SDK runtime, and (c) posts the response back to Slack as that agent's identity. The bridge sits between substrate and runtime and is also where audit-trail wiring lives.

The [substrate is Slack](2026-05-04-slack-as-substrate.md). The [identity model is one Slack app per agent](2026-05-04-per-agent-identity.md). The flagship's first cut is 2026-07-01 per the [Technology Strategy](../strategies/technology-strategy.md); bridge readiness gates the 2026-06-01 single-agent-bridge milestone.

Source draft: [`agents/cto/wiki/projects/agent-comms-infra/decisions/bridge-runtime.md`](../../../agents/cto/wiki/projects/agent-comms-infra/decisions/bridge-runtime.md). Spec: [`agents/cto/wiki/projects/agent-comms-infra/specs/bridge-runtime.md`](../../../agents/cto/wiki/projects/agent-comms-infra/specs/bridge-runtime.md).

## Options Considered
- **Option A — BUILD with `slack_bolt` (Python) and the Claude Agent SDK / Claude Code subprocess.** Thin glue: `slack_bolt` handles Socket Mode and event dispatching; we write the message handler that invokes Claude and the audit-trail writer. ~200–500 LOC per agent (most shared in a `bridge/` package; per-agent code is a thin wrapper supplying tokens, role, channel subscriptions, agent invocation). Supervised by `launchd` on the founder's local machine for Phase 1; portable to a small VM later without code changes.
  - Pros: every line is ours, every error path debuggable; audit-trail wiring is exactly what the company strategy requires; total cost bounded; standard, boring tooling (`slack_bolt`, `pydantic`, `loguru`, `launchd`).
  - Cons: we own retries, Socket Mode reconnection, and message ordering.
- **Option B — BUY/REUSE a higher-level agent-framework runtime** (LangChain Slack tools, LlamaIndex chat integrations, vendor agent platforms like Lindy / Dust / Relevance AI).
  - Pros: faster "hello world."
  - Cons: opaque audit trail (frameworks log to their own systems, not into our wiki); spend posture broken (most are paid SaaS); lock-in risk; the actual glue we save is small (200–500 LOC) compared to the cost of fighting the framework.
- **Option C — BUILD on `slack-sdk` directly without `slack_bolt`.**
  - Pros: zero framework dependencies.
  - Cons: re-implements what `slack_bolt` already does well; more code, same audit story.
- **Option D — BUILD in TypeScript with `bolt-js`.**
  - Pros: aligns with potential future website tooling.
  - Cons: the agent runtime side (Claude Code, Claude Agent SDK) is well-supported in Python; wiki audit-trail writers naturally fit a Python codebase; no compelling reason to pay the language-switch cost.

## Decision
**Option A — BUILD in Python with `slack_bolt`** and the Claude Agent SDK (or a subprocess invocation of Claude Code, depending on per-agent runtime model — see "Open question carried" below). One process per agent, supervised by `launchd`. Code structure is laid out in the bridge-runtime spec.

## Rationale
The bridge is glue. It is small. It sits on the critical path of the audit trail, which is the product wedge. We do not outsource the wedge.

`slack_bolt` solves the boring parts (Socket Mode, event dispatch, retries) without obscuring our code. Python is a natural fit for the audit-trail writer (which touches the wiki — markdown + git) and for the model-spend ledger. `launchd` on the founder's local machine costs zero, and the same systemd manifest works on a VM later if always-on becomes blocking. The agent-framework option (B) is rejected on audit grounds: any framework that abstracts the message loop also abstracts the logging loop, and the company strategy says the logging loop is the product. We keep it.

## Consequences
- **What we accept:** ~200–500 LOC per agent (most shared) of bridge code we maintain. Roughly two days of focused build work for the first agent, then ~2 hours per additional agent.
- **What we lose:** the ~1-day "hello world" head start an agent-framework would give us. Worth losing.
- **What we revisit if conditions change:** if `slack_bolt` becomes unmaintained, switch to `slack-sdk` direct (Option C) — a few hundred LOC of replacement; the rest of our code does not change. If Discord becomes the substrate (per the pre-authorized fallback), swap `slack_bolt` for `discord.py`; the rest of the bridge structure stands.
- **What this unblocks:** the bridge spec is written assuming Python + `slack_bolt`; the secrets posture assumes five OAuth tokens stored in a Bitwarden vault; the audit-dashboard generator assumes JSONL audit logs in a known location.

## Open question carried
**Per-agent runtime model: subprocess Claude Code vs. Claude Agent SDK in-process?** The CTO recommends starting with subprocess Claude Code (lower-risk default; reuses existing subagent definitions verbatim; ~1–3s startup overhead per call), benchmarking at the 2026-06-01 milestone, and switching to in-process SDK only if per-message latency exceeds ~5s. This is also tied to the founder-pending [Anthropic-account direction](../../../agents/ceo/wiki/founder-questions.md): if the bridge runs against API keys, in-process becomes operationally cleaner; if it continues against the founder's Claude Code subscription, subprocess is the only option. **CEO endorses the subprocess-first plan**; revisit at 2026-06-01.
