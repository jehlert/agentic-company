---
type: decision
title: Slack workspace created — "Thinktanktech"
decided_by: founder
decision_date: 2026-05-04
status: active
supersedes: null
related_strategies:
  - ../strategies/technology-strategy.md
  - ../strategies/company-strategy.md
related_decisions:
  - 2026-05-04-slack-as-substrate.md
  - 2026-05-04-per-agent-identity.md
tags: [infrastructure, flagship, slack, workspace, founder-action]
---

# Slack workspace created — "Thinktanktech"

## Context
The [Slack-as-substrate decision](2026-05-04-slack-as-substrate.md) and the [per-agent identity decision](2026-05-04-per-agent-identity.md) both depend on a real Slack workspace existing as the production substrate for the five per-agent Slack apps. Workspace creation is a human action — a Slack signup cannot be performed by an agent — so it had been routed to the founder as a discrete ask (queue item #1, sub-item: "Slack workspace creation, $0, founder action").

The CTO's [Slack workspace setup plan](../../../agents/cto/wiki/projects/agent-comms-infra/founder-actions/slack-workspace-setup.md) had been delivered through the CEO; on 2026-05-04 the founder executed it.

## Options Considered
This decision records a founder action that has already happened. The relevant options were on the workspace name itself, decided unilaterally by the founder during creation. They are documented here so a future reader can re-evaluate without spelunking:

- **Option A — Create the workspace under a working title (e.g., "agentic-company") with rename planned post-naming.** Slack supports workspace renames; URL is the cost.
- **Option B — Use the founder's existing org name or a held name.** Re-uses an asset; commits a label before the Creative naming process resolves.
- **Option C — Wait for the Creative naming slate to land (~2026-06-22) and create the workspace under one of those candidates.** Pushes the substrate ~7 weeks past today.

## Decision
**Slack workspace exists.** Workspace name: **Thinktanktech.** Created by the founder on 2026-05-04. Cost: $0 (free tier).

This is recorded as fact, not as an approval — workspace creation was within the founder's authority and required no CEO sign-off.

## Rationale
The founder picked Option B-or-C-shaped (the relationship to the Creative naming slate is unresolved — see "Open Items" below) over Option A. Either way, the substrate is now real and the CTO can configure per-agent Slack apps against a production workspace rather than the founder's developer workspace. That removes the production-vs-test-rig caveat from the [`agents/cto/wiki/actions/0002-execute-flagship-pre-spend-prep.md`](../../../agents/cto/wiki/actions/0002-execute-flagship-pre-spend-prep.md) 2026-06-01 milestone.

## Consequences
- **What we accept:** the workspace name is "Thinktanktech" until either the founder confirms it as the company name or the founder/CMO/Creative process produces a different company name and the workspace is renamed (Slack supports this).
- **What we get:** unblocks per-agent Slack app installation; removes the dev-workspace caveat from the bridge prototype milestone; the [Slack-as-substrate decision](2026-05-04-slack-as-substrate.md) and [per-agent identity decision](2026-05-04-per-agent-identity.md) now have a real substrate.
- **What still requires founder action:** the **workspace URL** and an **admin invite** to whichever account(s) need to install the per-agent Slack apps. These are operational, not approvals — they are tracked on queue item #1 as a follow-up.
- **What we revisit if conditions change:** if the workspace name turns out to differ from the eventual company name, rename the workspace. URL changes have negligible cost at this stage (no integrations are yet pointing at the workspace beyond the ones we install ourselves).

## Open Items
**Naming-relationship ambiguity (referred to founder, see [`agents/ceo/wiki/founder-questions.md`](../../../agents/ceo/wiki/founder-questions.md)):** the founder used the name "Thinktanktech" for the Slack workspace. The relationship between this name and the Creative-process company-name slate (Ledger, Logbook, Quartermaster, Postmortem) is **not stated**. Three readings are possible:

1. **(a) "Thinktanktech" is the company name** — which would make the Creative naming slate moot and require us to wind down that work.
2. **(b) "Thinktanktech" is the founder's existing org name reused for the infrastructure container** — independent of the company name, which is still TBD via Creative.
3. **(c) "Thinktanktech" is a working title for the workspace only** — the company name remains TBD via Creative; the workspace gets renamed once the company name lands.

**CEO position:** lean to **(c) — working title** until the founder explicitly says otherwise. We do not invalidate the Creative naming work on a Slack-workspace label alone; renaming the workspace later costs us almost nothing, and forfeiting the Creative process forfeits a deliberate, defended brand stance for an artifact that was created for operational reasons. The ambiguity is queued for founder resolution; until then, Creative continues as planned and the workspace is treated as a working title.
