---
type: decision
title: Per-agent identity model — one Slack app per agent (BUY)
decided_by: cto
decision_date: 2026-05-04
status: published
published_to: ../../../../../../company/wiki/decisions/2026-05-04-per-agent-identity.md
supersedes: null
related_strategies:
  - ../../../strategies/technology-strategy.md
  - ../../../../../company/wiki/strategies/technology-strategy.md
tags: [infrastructure, flagship, identity, slack, build-vs-buy]
---

# Per-agent identity model — one Slack app per agent (BUY)

> **Note.** Published canonical 2026-05-04 by CEO at [`company/wiki/decisions/2026-05-04-per-agent-identity.md`](../../../../../../company/wiki/decisions/2026-05-04-per-agent-identity.md). Reference the canonical version. This draft retained for source-history.

## Context
The flagship requires a per-agent identity layer so that messages from the CEO, CMO, CTO, marketing-analyst, and creative are visibly distinct in Slack and produce a clean audit trail (each agent's outbound messages attributable, each agent's `wiki/log.md` reconcilable against substrate history). Slack offers two practical patterns and one degenerate pattern. The choice is forced by the 2026-05-18 architecture-frozen milestone and is upstream of the bridge runtime spec.

## Options Considered
- **Option A — One Slack app per agent (BUY).** Five Slack apps, one per role, each with its own bot user, OAuth token, and Socket Mode connection. The bridge process for each agent uses that agent's app credentials. Per-agent customization (display name, avatar, bot description) reflects role identity directly.
  - Pros: clean per-agent audit (Slack records sender as the agent's app, not "the company bot"); per-agent rate limits and event subscriptions are independent (a CMO bug does not silence the CTO); supports per-agent permission scoping (e.g., only the CEO app posts in `#founder-asks`); the credibility-artifact value is high — prospects looking at the workspace see a real "agent team," not one bot wearing five hats.
  - Cons: five apps to manage (five OAuth setups, five tokens to rotate); free-tier integration count must be checked against the limit (Slack free-tier app cap is currently 10 — comfortable headroom for 5 agents).
- **Option B — Single Slack app with per-message overrides (`username` + `icon_url` on `chat.postMessage`).** One app, one token; the bridge constructs each outbound message with the sender's name and avatar inline.
  - Pros: one OAuth setup; one token to rotate; simpler bootstrap.
  - Cons: Slack records sender as "the app" with overridden display — audit trail is degraded (Slack's message metadata still shows the underlying app); per-agent permission scoping is impossible (the app either has a scope or does not, across all agents); a single failing app silences the entire team; the credibility story collapses ("it's actually one bot").
- **Option C — Human user accounts impersonated via legacy tokens.** A free Slack workspace user per agent.
  - Pros: maximum visual fidelity (full user accounts, not bot users).
  - Cons: violates Slack's ToS for non-human users; legacy user-token flows are deprecated; would also burn paid-tier seats once we move to Pro; non-starter.

## Decision
**Option A — one Slack app per agent.** Five apps named `ceo-bot`, `cmo-bot`, `cto-bot`, `marketing-analyst-bot`, `creative-bot` (or matching whatever naming the brand work yields), each with its own bot user, OAuth token, and Socket Mode connection. Each agent's bridge process loads its agent's token from the secrets vault and runs independently.

## Rationale
The audit trail is the product story per the technology strategy and the company strategy — degrading it for setup convenience kills the wedge. Five apps is bounded work (Slack's app-creation flow is ~10 minutes per app once the manifest template is written) and gives us per-agent rate limits, scopes, and isolation that we will rely on the moment one agent misbehaves. The free-tier app cap (10 apps) accommodates this with margin; the option remains open to add a sixth agent without re-architecting. Operationally, app-token rotation is a five-line script across five tokens — not a real burden.

The single-app option is a false economy: it saves an hour of OAuth setup and costs us the ability to honestly say "every agent has its own identity," which is exactly what prospects will inspect.

## Consequences
- **What we accept:** five OAuth tokens to manage in the secrets vault; five Socket Mode connections to supervise; five app manifests to keep in version control.
- **What we lose:** the ~1-hour bootstrap savings of a single-app setup.
- **What we revisit if conditions change:** if Slack ever caps integrations more aggressively on the free tier, or if we add a sixth+ agent and the cap bites, revisit by either moving to Pro tier (already a flagged spend ask) or consolidating low-traffic agents under a shared app with per-message overrides as a transitional step. If the substrate fallback to Discord is triggered, this decision is re-litigated against Discord's bot model (which is structurally similar — Discord supports multiple bot applications per server).
- **What this unblocks:** the bridge runtime spec can assume per-agent tokens; the secrets posture spec can assume five OAuth secrets; the Slack workspace setup plan can instruct the founder to create five apps from a manifest template.
