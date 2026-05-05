---
type: decision
title: Claude Code spend is uncapped (carve-out from minimize-spend posture)
decided_by: founder
decision_date: 2026-05-04
status: active
supersedes: null
related_strategies:
  - ../strategies/company-strategy.md
  - ../strategies/technology-strategy.md
tags: [capital-posture, spend, claude-code, flagship, founder-decision]
---

# Claude Code spend is uncapped (carve-out from minimize-spend posture)

## Context
The [Company Strategy v2](../strategies/company-strategy.md) Capital Posture section binds every initiative to "minimize spend before revenue" — every paid tool, vendor, subscription, or ad dollar requires founder approval with a defended ROI. That posture is binding on the [Technology Strategy v1](../strategies/technology-strategy.md) flagship by direct reference.

Claude Code is the runtime for every agent in the company. It is the substrate the entire org runs on, including the bridge implementation work the CTO is about to start. The cost of throttling Claude Code spend would be measured in slower bridge delivery against a non-negotiable 2026-07-01 first-cut date — it would directly trade dollars for the flagship.

The founder was asked (queue item #6) about a spend-ledger line item for Claude Code attribution. The founder answered with a direct directive that resolves both the ledger question and the spend posture for this category in one stroke.

## Options Considered
- **Option A — Treat Claude Code as bound by the standard "minimize spend before revenue" posture.** Every Pro-tier upgrade or seat addition is a separate founder ask.
  - Pros: maximum spend discipline; single posture across all categories.
  - Cons: throttles the runtime the entire company executes on; introduces approval friction directly on the flagship critical path; defeats the founder's intent to unblock the CTO.
- **Option B — Carve Claude Code out of the minimize-spend posture: spend is uncapped relative to that constraint.** All other categories remain bound.
  - Pros: aligns with the founder's explicit directive ("we can spend what we need to on claude code"); removes friction on the runtime; keeps the discipline where it matters (external SaaS, vendors, ads, paid services).
  - Cons: uncapped is uncapped — relies on operator judgment to not abuse it; the spend-ledger still must record actual usage so the founder retains visibility.
- **Option C — Set a soft monthly cap on Claude Code spend (e.g., $500/month).** Trip the founder for approval above the cap.
  - Pros: middle ground; preserves visibility.
  - Cons: founder explicitly declined to set a cap ("we can spend what we need to"); inventing one contradicts the directive.

## Decision
Claude Code spend is **uncapped** relative to the Company Strategy's "minimize spend before revenue" posture. The CTO and any other agent that runs on Claude Code may use whatever Pro/Max/Team-tier upgrades, additional seats, or usage extensions are required to do the work. No per-purchase founder approval is required for Claude Code itself.

**Scope of the carve-out is Claude Code only.** Every other spend category — domain registration, Slack Pro, Workspace email, VMs, Anthropic API, vault SaaS, ads, vendors — remains bound by the standard founder-approval posture per the Capital Posture section of the company strategy.

The model-spend ledger continues to record actual Claude Code spend as it accrues. The founder retains full visibility through the ledger; the carve-out is on **approval**, not on **disclosure**.

## Rationale
The founder's directive ("we can spend what we need to on claude code, the cto should start programming") is unambiguous on two points: spend on this one category is unblocked, and the CTO should move from design-doc phase to implementation. Both points are aligned — the bridge is what makes the flagship and the company actually run, and Claude Code is what makes the agents that build the bridge run. Throttling the runtime to save Pro-tier dollars while paying for a flagship would be incoherent.

Keeping the carve-out tightly scoped to Claude Code (not "all model spend" or "all infra") preserves the spend discipline elsewhere. The Anthropic-account-direction question (#2) and the consolidated flagship envelope (#1, partially answered) remain open and binding for everything outside Claude Code.

## Consequences
- **What we accept:** uncapped Claude Code spend with no pre-approval gate; visibility comes from the ledger after the fact, not from a budget before.
- **What we lose:** the simplicity of a single uniform spend posture across all categories — operators must remember the carve-out is Claude Code only and route every other spend to the founder.
- **What this unblocks:** the CTO begins implementation immediately (see [`agents/cto/wiki/actions/0003-begin-bridge-implementation.md`](../../../agents/cto/wiki/actions/0003-begin-bridge-implementation.md)). Any Claude Code Pro/Max upgrade required to run the build is auto-approved.
- **What we revisit if conditions change:** if monthly Claude Code spend climbs past a level the founder finds surprising on the ledger, the founder may revise the carve-out — supersede this decision rather than rewriting it. The Company Strategy's "Spend discipline" KPI continues to track cumulative founder-approved external spend; the Claude Code line on the ledger is reported but is not gated.
