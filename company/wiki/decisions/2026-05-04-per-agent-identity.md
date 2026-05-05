---
type: decision
title: Per-agent identity model — one Slack app per agent
decided_by: ceo
decision_date: 2026-05-04
status: active
supersedes: null
related_strategies:
  - ../strategies/technology-strategy.md
  - ../strategies/company-strategy.md
tags: [infrastructure, flagship, identity, slack, build-vs-buy]
---

# Per-agent identity model — one Slack app per agent

## Context
The flagship requires a per-agent identity layer so messages from the CEO, CMO, CTO, marketing-analyst, and creative are visibly distinct in Slack and produce a clean audit trail (every outbound message attributable to a single agent; every agent's `wiki/log.md` reconcilable against substrate history). This is upstream of the bridge runtime spec and is forced by the 2026-05-18 architecture-frozen milestone in the [Technology Strategy](../strategies/technology-strategy.md). The substrate is Slack per the [Slack-as-substrate decision](2026-05-04-slack-as-substrate.md).

Source draft: [`agents/cto/wiki/projects/agent-comms-infra/decisions/per-agent-identity.md`](../../../agents/cto/wiki/projects/agent-comms-infra/decisions/per-agent-identity.md).

## Options Considered
- **Option A — One Slack app per agent (BUY).** Five Slack apps, one per role, each with its own bot user, OAuth token, and Socket Mode connection. Per-agent customization (display name, avatar, bot description) reflects role identity directly.
  - Pros: Slack records sender as the agent's app (clean audit); per-agent rate limits and event subscriptions are independent; per-agent permission scoping is possible (e.g., only the CEO app posts in `#founder-asks`); high credibility-artifact value (prospects see a real "agent team," not one bot wearing five hats); free-tier app cap (currently 10) accommodates 5 with margin.
  - Cons: five OAuth setups and five tokens to manage and rotate.
- **Option B — Single Slack app with per-message overrides** (`username` + `icon_url` on `chat.postMessage`).
  - Pros: one OAuth, one token, simpler bootstrap.
  - Cons: degraded audit trail (Slack metadata still attributes everything to the underlying app); no per-agent permission scoping; single point of failure silences all agents; the credibility story collapses ("it's actually one bot").
- **Option C — Human user accounts impersonated via legacy tokens.**
  - Pros: maximum visual fidelity.
  - Cons: violates Slack ToS for non-human users; deprecated token flows; would also burn paid-tier seats. Non-starter.

## Decision
**Option A — one Slack app per agent.** Five apps (`ceo-bot`, `cmo-bot`, `cto-bot`, `marketing-analyst-bot`, `creative-bot`, or whatever the brand work yields), each with its own bot user, OAuth token, and Socket Mode connection. Each agent's bridge process loads its agent's token from the secrets vault and runs independently.

## Rationale
The audit trail is the product story per the company strategy and the technology strategy — degrading it for setup convenience kills the wedge. The single-app option saves about an hour of OAuth setup and costs us the ability to honestly say "every agent has its own identity," which is exactly what prospects will inspect. Five apps is bounded work (~10 minutes per app once the manifest template is written) and gives us per-agent rate limits, scopes, and isolation we will rely on the moment any single agent misbehaves. Token rotation is a five-line script across five tokens — not a real burden. The free-tier app cap (10) leaves headroom for a sixth agent without re-architecting.

## Consequences
- **What we accept:** five OAuth tokens to manage in the secrets vault; five Socket Mode connections to supervise; five app manifests in version control.
- **What we lose:** the ~1-hour bootstrap savings of a single-app setup.
- **What we revisit if conditions change:** if Slack tightens free-tier app caps, or we add a sixth+ agent and the cap bites, revisit by either upgrading to Pro tier (already a queued founder spend ask) or consolidating low-traffic agents under a shared app with per-message overrides as a transitional step. If the substrate fallback to Discord is triggered, this decision is re-litigated against Discord's bot model (structurally similar — multiple bot applications per server are supported).
- **What this unblocks:** the bridge runtime spec assumes per-agent tokens; the secrets posture spec assumes five OAuth secrets; the Slack workspace setup plan instructs the founder to create five apps from a manifest template.
