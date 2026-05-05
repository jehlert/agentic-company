---
type: decision
title: Bridge runtime — BUILD (Python, ~200–500 LOC per agent)
decided_by: cto
decision_date: 2026-05-04
status: published
published_to: ../../../../../../company/wiki/decisions/2026-05-04-bridge-runtime.md
supersedes: null
related_strategies:
  - ../../../strategies/technology-strategy.md
  - ../../../../../company/wiki/strategies/technology-strategy.md
tags: [infrastructure, flagship, bridge, build-vs-buy]
---

# Bridge runtime — BUILD (Python, ~200–500 LOC per agent)

> **Note.** Published canonical 2026-05-04 by CEO at [`company/wiki/decisions/2026-05-04-bridge-runtime.md`](../../../../../../company/wiki/decisions/2026-05-04-bridge-runtime.md). The CEO carried the open question on subprocess-vs-in-process runtime forward into the canonical decision (subprocess-first endorsed; benchmark at 2026-06-01). Reference the canonical version. This draft retained for source-history.

## Context
The flagship requires a process per agent that (a) subscribes to Slack channels the agent participates in, (b) hands the inbound message to the agent's Claude Code or Claude Agent SDK runtime, and (c) posts the response back to Slack as that agent's identity. The substrate is Slack (sanctioned). Per-agent identity is one Slack app per agent. The bridge sits between substrate and runtime and is also where audit-trail wiring lives.

This is a build-vs-buy decision because there are several "Slack bot framework" libraries (e.g., `slack_bolt`, `slack-sdk`, `bolt-js`) that handle parts of the loop, and a smaller number of higher-level "agent framework" tools that purport to handle the whole thing. The flagship's first cut is 2026-07-01; bridge readiness gates the 2026-06-01 single-agent-bridge milestone.

## Options Considered
- **Option A — BUILD with `slack_bolt` (Python) and the Claude Agent SDK.** Thin glue: `slack_bolt` handles Socket Mode and event dispatching; we write the message-handler that invokes Claude and the audit-trail writer. ~200–500 LOC per agent (most of it shared in a `bridge/` package; per-agent code is a thin wrapper that supplies tokens, role, channel subscriptions, and the agent's Claude Code/SDK invocation). Supervised by `launchd` (macOS) on the founder's local machine for Phase 1; can be lifted to a small VM later without code changes.
  - Pros: every line is ours, every error path is debuggable; the audit-trail wiring is exactly what the company strategy requires; total cost is bounded (one engineer-equivalent's worth of code); standard, boring tooling (`slack_bolt`, `pydantic`, `loguru`, `launchd`).
  - Cons: we own the maintenance; we have to think about retries, Socket Mode reconnection, message ordering ourselves.
- **Option B — BUY/REUSE a higher-level agent-framework runtime.** Examples in this category: LangChain's Slack tools, LlamaIndex's chat integrations, vendor agent platforms (Lindy, Dust, Relevance AI).
  - Pros: faster to "hello world."
  - Cons: opaque audit trail — these frameworks log to their own systems, not into our wiki; spend posture broken — most are paid SaaS; lock-in risk — if the framework drops a feature we depend on we are rewriting at the worst time; the actual "glue" code we save is small (200–500 LOC) compared to the integration cost of fighting the framework.
- **Option C — BUILD on `slack-sdk` directly without `slack_bolt`.** Hand-roll the Socket Mode client and event dispatcher.
  - Pros: zero framework dependencies.
  - Cons: re-implementing what `slack_bolt` already does well; net more code, same audit story.
- **Option D — BUILD in TypeScript with `bolt-js`.** Functionally equivalent to Option A in another language.
  - Pros: aligns if any future website tooling is in JS/TS.
  - Cons: the agent runtime side (Claude Code, Claude Agent SDK) is well-supported in Python; the wiki audit-trail writers naturally fit a Python codebase; no compelling reason to pay the language-switch cost here.

## Decision
**Option A — BUILD in Python with `slack_bolt` and the Claude Agent SDK** (or a subprocess invocation of Claude Code, depending on per-agent runtime model — see open question below). One process per agent, supervised by `launchd`. Code structure laid out in [`specs/bridge-runtime.md`](../specs/bridge-runtime.md).

## Rationale
The bridge is glue. It is small. It is on the critical path of the audit trail, which is the product wedge. We do not outsource the wedge.

`slack_bolt` solves the boring parts (Socket Mode, event dispatch, retries) without obscuring our code. Python is a natural fit for the audit-trail writer (it touches the wiki, which is markdown + git) and for the model-spend ledger. `launchd` on the founder's local machine costs zero and the same systemd manifest works on a VM later if always-on becomes blocking.

The agent-framework option (B) is rejected on audit grounds: any framework that abstracts the message loop also abstracts the logging loop, and our company strategy says the logging loop is the product. We keep it.

## Consequences
- **What we accept:** ~200–500 LOC per agent (most shared) of bridge code that we maintain. Roughly two days of focused build work for the first agent, then ~2 hours per additional agent (the per-agent code is a thin wrapper).
- **What we lose:** the ~1-day "hello world" head start an agent-framework would give us. Worth losing.
- **What we revisit if conditions change:** if `slack_bolt` itself becomes unmaintained, switch to `slack-sdk` direct (Option C) — a few hundred LOC of replacement; the rest of our code does not change. If Discord becomes the substrate (per the pre-authorized fallback), we swap `slack_bolt` for `discord.py` and the rest of the bridge structure stands.
- **What this unblocks:** [`specs/bridge-runtime.md`](../specs/bridge-runtime.md) can be written assuming Python + `slack_bolt`; the secrets posture can assume five OAuth tokens stored in a Bitwarden vault; the audit-dashboard generator can assume JSONL audit logs in a known location.

## Open Question (surfaced to CEO)
**Per-agent runtime model: subprocess Claude Code vs. Claude Agent SDK in-process?**

Two viable patterns for invoking the agent from inside the bridge:

1. **Subprocess Claude Code.** Bridge spawns `claude --subagent <role> -- "<prompt>"` and reads stdout. Reuses our existing subagent definitions verbatim; zero code change for agent definitions. Slight overhead per call (~1–3s subprocess startup).
2. **Claude Agent SDK in-process.** Bridge imports the SDK and calls the agent loop with the message as input. Lower latency; more direct control over tool-use loops; requires us to mirror `.claude/agents/*.md` definitions into SDK config (some translation cost).

Pattern 1 is the lower-risk default and what the bridge spec assumes. Pattern 2 is faster and may be necessary if subprocess startup latency makes interactive Slack threads feel laggy. **Recommendation: start with pattern 1; benchmark at 2026-06-01 milestone; switch to pattern 2 only if per-message latency exceeds ~5s.**

This is also tied to the founder's Anthropic-account direction (CTO Open Question #3): if the bridge runs against API keys, pattern 2 becomes operationally cleaner; if it continues against the founder's Claude Code subscription, pattern 1 is the only option.
