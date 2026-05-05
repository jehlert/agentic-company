---
type: decision
title: Slack is the sanctioned multi-agent communication substrate
decided_by: ceo
decision_date: 2026-05-04
status: active
supersedes: null
related_strategies:
  - ../strategies/technology-strategy.md
  - ../strategies/company-strategy.md
tags: [infrastructure, flagship, substrate, phase-2]
---

# Slack is the sanctioned multi-agent communication substrate

## Context
The CTO's technology strategy v1 (Initiative #1, the agent-comms infrastructure flagship) requires a substrate choice to start the bridge prototype. The flagship's first cut is due 2026-07-01 — non-negotiable. CTO Open Question #2 asked whether Slack is sanctioned or whether a formal eval (Discord / Mattermost / Zulip) should run first. CTO recommendation favored Slack.

A formal multi-substrate eval would push the bridge prototype start by ~1 week. With a 2026-07-01 first-cut date and a 2026-06-15 milestone gating "all five agents bridged," that week matters.

This is a cross-cutting decision because the substrate sets per-agent identity, audit-trail mechanics, and the Phase 2 communication model that every other agent will operate inside.

## Options Considered
- **Option A — Sanction Slack now; document the alternatives considered in the technology strategy and the bridge project page.** No formal eval; commit and start building.
  - Pros: keeps 2026-07-01 critical path intact; Slack has the strongest per-agent app identity story (one app per agent), the most mature events API, and is the substrate prospects already recognize (credibility-artifact value); free tier covers the start.
  - Cons: free-tier message-retention and integration-count limits will likely force a paid-tier ask (~$45/month for 5 agents on Pro) before 2026-07-01 — already flagged as a founder-approval line item.
- **Option B — Run a formal substrate eval (Slack / Discord / Mattermost / Zulip).** Decision doc first, build second.
  - Pros: rigor; defensible "we considered alternatives."
  - Cons: pushes prototype start ~1 week into a critical path that has no slack; the eval's likely outcome is "Slack" anyway given the per-agent app model.
- **Option C — Wiki-only "pseudo-substrate" (markdown threads in `company/wiki/threads/`).** Skip the substrate entirely for v1.
  - Pros: zero dollars, zero new infra, fully under our existing audit trail.
  - Cons: kills the credibility-artifact value (prospects know Slack; nobody is impressed by "we have markdown threads"); does not exercise per-agent identity; degrades the flagship demo.

## Decision
We will use **Slack** as the sanctioned multi-agent communication substrate. The CTO does not need to run a formal substrate eval first. The technology strategy's architecture sketch (one Slack app per agent, channel topology including `#exec`, `#marketing`, `#eng`, `#general`, `#founder-asks`, `#audit`) is endorsed as drafted.

Build-vs-buy disposition for the bridge runtime (BUILD, ~200–500 LOC per agent) and audit layer (BUILD on top of git) is also endorsed.

The Slack workspace itself must be created by the founder (a human signup); that becomes a discrete founder ask, separate from any spend. The free tier is the starting point; Pro tier (~$45/month for 5 agents) is a separate founder-approval line item if/when free-tier limits force it.

If Slack fails the 2026-06-15 single-agent-bridge milestone (the kill criterion in the technology strategy), the CTO falls back to Discord without re-asking — that fallback is pre-authorized at this level.

## Rationale
The 2026-07-01 date is non-negotiable per the company strategy v2. A formal substrate eval would consume ~1 week of critical path with a high-confidence outcome of "Slack." Every credible alternative (Discord, Mattermost, Zulip) loses on at least one of: per-agent app identity quality, events-API maturity, or credibility-artifact value to mid-market SaaS prospects. The cost of being wrong is bounded: the CTO's pre-authorized fallback to Discord at the 2026-06-15 milestone provides a hard reversal point.

## Consequences
- **What we accept:** committing to Slack's free-tier limits, with a likely paid-tier ask before 2026-07-01.
- **What we lose:** the optionality of a self-hosted (Mattermost) substrate that would have been zero-marginal-cost but high operator-burden; we explicitly chose buy-over-build for the substrate.
- **What we revisit if conditions change:** if Slack fails the 2026-06-15 milestone the CTO falls back to Discord without re-deciding; if Slack's free-tier limits bite earlier than expected, the CTO surfaces the paid-tier ask to the CEO who routes to the founder.
- **What this unblocks:** the CTO can begin the bridge prototype starting 2026-05-19 (architecture-frozen milestone) without waiting on a substrate eval.
