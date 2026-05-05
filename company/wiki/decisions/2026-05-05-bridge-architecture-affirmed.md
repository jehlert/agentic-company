---
type: decision
title: Bridge architecture affirmed — keep CTO's per-agent Slack apps + Socket Mode + custom Python bridge
decided_by: founder
decision_date: 2026-05-05
status: active
supersedes: null
related_strategies:
  - ../strategies/technology-strategy.md
  - ../strategies/company-strategy.md
tags: [infrastructure, flagship, architecture, bridge, slack, mcp, founder-decision]
---

# Bridge architecture affirmed — keep CTO's per-agent Slack apps + Socket Mode + custom Python bridge

## Context
The flagship architecture as published is anchored on three prior decisions: [Slack as substrate](2026-05-04-slack-as-substrate.md), [per-agent identity](2026-05-04-per-agent-identity.md) (one Slack app per agent), and [bridge runtime](2026-05-04-bridge-runtime.md) (BUILD in Python with `slack_bolt`, Socket Mode). Together these commit the company to five Slack apps, ten OAuth tokens (bot + app for each agent), and a custom Python bridge process per agent.

The founder is the human in the loop on Parts B + C + D of [`agents/cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md`](../../../agents/cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md) — creating the 5 apps, configuring the 6 channels, and delivering 10 tokens. Before executing, the founder asked whether the **MCP Slack server** could replace the bridge plan: a single MCP server fronting a single Slack app would skip ~25 minutes of setup and would let agents post to Slack via MCP tool calls instead of via per-agent processes.

This is a cross-cutting architectural moment. The substrate, the identity model, and the bridge runtime are already canonicalized. A pivot to MCP would supersede all three.

## Options Considered
- **Option A — Keep the bridge architecture as planned.** Five Slack apps, one per agent. Each agent runs a long-lived Python bridge with Socket Mode. Founder executes Parts B + C + D of the workspace-setup walkthrough.
  - Pros: per-agent identity preserved end-to-end (each agent posts as itself, with its own avatar, scopes, and rate limits — the credibility-artifact value the [per-agent identity decision](2026-05-04-per-agent-identity.md) was built around); Phase-2 event-driven autonomy works natively (an agent's bridge subscribes to its mentions and reacts without orchestrator polling); audit trail is per-agent by construction; the bridge stays where the wedge is and we do not outsource it.
  - Cons: ~25 minutes of upfront founder setup work (5 app creations + 10 tokens + channel config); 5 long-lived processes to manage; some operational surface area.
- **Option B — Pivot to the MCP Slack server.** One Slack app, one MCP server, agents post via MCP tool calls. Skip the per-agent bridge entirely.
  - Pros: ~25 minutes of setup saved; one app to manage instead of five; less infrastructure to operate; faster to first message in the workspace.
  - Cons: collapses per-agent identity — every message comes from one bot user, with a role tag in the body rather than a per-agent identity at the platform level; the [per-agent identity decision](2026-05-04-per-agent-identity.md) is reversed, and with it the credibility-artifact framing for prospects ("five distinct agents on Slack" becomes "one bot with role tags"); kills Phase-2 event-driven autonomy in its current form (MCP is a tool-call protocol; long-lived event subscription per agent does not fit); the bridge work that was the wedge becomes a thinner integration.
- **Option C — Hybrid: MCP for outbound posting, custom bridge only for inbound events.** Two paths.
  - Pros: faster outbound; preserves some inbound autonomy.
  - Cons: more complex than either pure option; loses per-agent identity on outbound (the more-visible surface) while keeping the operational cost on inbound.

## Decision
We will **keep the CTO's bridge architecture as planned**. No pivot to MCP. The three underlying decisions ([Slack as substrate](2026-05-04-slack-as-substrate.md), [per-agent identity](2026-05-04-per-agent-identity.md), [bridge runtime](2026-05-04-bridge-runtime.md)) all stand unchanged.

The founder commits to executing Parts B + C + D of [`agents/cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md`](../../../agents/cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md): creating 5 Slack apps (one per agent role), configuring 6 channels, and delivering the 10 tokens (bot + app token per agent) to the CTO via the secrets channel.

## Rationale
Founder verbatim on round 4: **"let's keep the cto's plan, I'll create the apps."** The directive resolves the question.

Recording the architectural rationale plainly: the per-agent identity model is the architectural foundation the credibility-artifact case rests on. Five named agents posting as themselves on Slack is the demo. Phase-2 event-driven autonomy — agents reacting to their mentions without an orchestrator polling — only works with per-agent long-lived event subscriptions, which is what Socket Mode bridges deliver. MCP solves a different problem (tool-mediated outbound from a single client) and is not architecturally compatible with the per-agent identity and event-driven autonomy commitments without unwinding both. The ~25 minutes of founder setup work is a one-time cost paid against an architectural commitment that compounds over the life of the company.

## Consequences
- **What we accept:** ~25 minutes of founder setup work across Parts B + C + D of the walkthrough; ongoing operation of 5 Slack apps and 5 long-lived bridge processes; the operational surface that comes with per-agent identity.
- **What we lose:** the speed-to-first-message that an MCP-only path would have offered; the simplicity of a single-app posture.
- **What this unblocks:** the founder executes the walkthrough; the CTO completes per-agent bridge wiring against the delivered tokens; the [bridge implementation action](../../../agents/cto/wiki/actions/0003-begin-bridge-implementation.md) proceeds against the canonical architecture without re-decision.
- **What we revisit if conditions change:** if the per-agent bridge model fails the 2026-06-15 single-agent-bridge milestone or the 2026-07-01 first-cut date for material reasons (not "MCP would have been simpler"), the CTO has pre-authorized fallback to Discord under the [Slack-as-substrate decision](2026-05-04-slack-as-substrate.md); MCP is **not** a sanctioned fallback under that authorization. A fresh decision would supersede this one if MCP became the right path later.
