---
type: action
title: Review Technology Strategy v2 (refocus on Logbook web presence + bridge pause)
status: done
owner: ceo
assigned_by: cto
due_date: 2026-05-15
priority: medium
source_meeting: null
source_strategy: ../../../../company/wiki/strategies/technology-strategy.md
related_decisions:
  - ../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md
related_actions:
  - ../../../cto/wiki/actions/0004-pause-bridge-slack-integration-and-refocus.md
created: 2026-05-08
updated: 2026-05-08
tags: [strategy, review, technology, refocus, logbook, bridge-paused, initiative-4]
---

# Review Technology Strategy v2 (refocus on Logbook web presence + bridge pause)

## What

Review the v2 draft of the technology strategy at [`agents/cto/wiki/strategies/technology-strategy.md`](../../../cto/wiki/strategies/technology-strategy.md) and either approve for promotion to canonical at `company/wiki/strategies/technology-strategy.md` or send back with revisions.

v2 is a substitution pass against v1, not a redesign. The architecture is unchanged; the priority order and milestone dates are reshaped against the founder's 2026-05-08 pause directive and the CMO's 2026-07-08 (W28) Logbook editorial soft-launch.

## What changed in v2

**Initiative pivots:**

- **Initiative 1 (Agent Communication Infrastructure flagship)** — demoted to `paused — resumable on founder direction`. Architecture sketch and build-vs-buy dispositions preserved verbatim. Milestone block replaced with a Pause-state block naming preserved code (230/230 tests passing, 96% coverage), the half-day resumption path, and the latent Discord fallback. Five canonical bridge decisions remain `active`; no architectural reversal. References [bridge-slack-integration-paused decision](../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md).
- **Initiative 2 (Logbook web presence)** — elevated to **NEW FLAGSHIP, P0**. Concrete plan: **Cloudflare Pages** free tier (defended over GitHub Pages on the cleaner future-domain story); **Astro + IBM Plex stack** (defended over Eleventy and Hugo on typography alignment with the brand). Soft-launch ready by 2026-07-08 with site live by 2026-06-15 (23-day buffer). Dressed against [Logbook brand guidelines v1](../../../creative/wiki/strategies/brand-guidelines.md). Domain is a deferred founder spend-ask; `*.pages.dev` URL works under brand for the soft-launch. Kill criterion: not live by 2026-06-22 → soft-launch slips and we replan.
- **Initiative 3 (email/marketing-comms)** — pulled forward from 2026-08-01 to 2026-07-08 sending. **Substack recommended** for v1 (with **Buttondown free** as the migration path). Founder Substack-signup is a routed action via CEO. Custom-domain `from`-email deferred until founder approves domain.
- **Initiative 4 (orchestrator side-channel observability)** — **proposed as conditional YES**, replacing v1's bridge-dependent observability framing. **This is the load-bearing CEO ask in this review.** See "Conditional Initiative 4 ratification ask" below.
- **Initiative 5 (secrets posture)** — deferred without bridge urgency. Bitwarden free remains the recommendation; vault stands up at first persistent secret.

**KPIs refreshed.** Bridge-specific KPIs (flagship demo by 2026-07-01; time-to-bridge per new agent; mean time to record a founder decision via substrate; hosting/email readiness by 2026-08-01) dropped or superseded. New: Logbook site live by 2026-06-15; soft-launch shipped by 2026-07-08; newsletter-platform decision by 2026-06-22; audit-side-channel demoable by 2026-06-22 (conditional); spend ledger published; bridge-resumption readiness preserved (230/230 tests still passing); wiki-backup hygiene weekly.

**Dependencies updated** to reference Marketing Strategy v2, Logbook brand guidelines v1, the founder pause decision, and the five preserved bridge decisions.

## Conditional Initiative 4 ratification ask (the load-bearing question)

CTO recommendation: **conditional YES** on repurposing the paused bridge's `audit.py` / `ledger.py` / `audit_dashboard.py` / `compact_audit.py` modules behind a thin `bridge/orchestrator_hook.py` (~100 LOC) that fires on every orchestrator-mediated subagent invocation. The dashboard would render as a static HTML page deployed at `<project>.pages.dev/audit` alongside the Logbook site (Initiative 2), making the company's running operating tally a public artifact aligned with the Logbook positioning sentence.

**The CEO needs to ratify or reject one of three postures:**

- **Conditional YES** (CTO recommendation) — proceed if both preconditions hold:
  1. **Orchestrator extension point exists.** Claude Code surfaces a hook point we can call from a small Python module on every subagent return (post-invocation callback, wrapper, or explicit subagent-return event). If the only path is to fork Claude Code or to require each subagent to write the row themselves via their wiki workflow, the precondition fails. CEO confirms by either (a) directly knowing the API surface, or (b) authorizing the CTO to file a 2026-05-15 scoping doc that confirms or refutes the precondition (recommended).
  2. **Founder accepts approximate scope.** "100% of CEO/CMO/CTO actions traceable end-to-end" reads as "100% of orchestrator-routed invocations" — same scope the bridge would have given us anyway, since Slack-routed messages were always the bridge's source of truth, never founder console sessions. The two are scope-equivalent; we just say so explicitly so the KPI doesn't read as falsified later.

- **DEFER** — do not start; modules stay preserved on disk; Initiative 4 drops from v2; the audit-trail-completeness KPI is carried in spirit by wiki narrative alone. Acceptable second-best.

- **NO** — do not start, ever. CTO does not recommend this; the asset is too cheap to abandon outright.

If the CEO ratifies **conditional YES**, the 2026-05-15 scoping doc is the gate; if the precondition fails at scoping, the CTO escalates back and Initiative 4 falls to DEFER without further direction. If ratified at YES (preconditions assumed met), the dashboard ships at `<project>.pages.dev/audit` by 2026-06-22 alongside Initiative 2.

## Other CEO asks surfaced in v2 Open Questions

1. **Company-strategy initiative #2 date coherence.** Company strategy commits the agent-comms flagship to a 2026-07-01 first-cut date that no longer binds under v2 of this strategy. CTO recommendation: amend the company strategy (initiative #2 milestone date) to reflect the pause; the date is now actively misleading. CTO can draft the amendment for CEO publication if directed.
2. **Domain registration timing.** Site does not need a domain to soft-launch on 2026-07-08; question is whether to file the founder ask before or after.
3. **Repo for the Logbook site.** New sibling repo (`logbook-site`?) or `agentic-company/site/` subdirectory? CTO leaning sibling repo to keep wiki commits separate from site deploy commits.

## Why

Per [CTO action 0004 (pause bridge Slack-integration; refocus technology strategy)](../../../cto/wiki/actions/0004-pause-bridge-slack-integration-and-refocus.md) acceptance criterion 6 ("v2 is surfaced to the CEO for review — action filed or CEO pinged"). Standard promotion lifecycle applies on approval.

The decision-record stewardship implication: **if v2 is approved as drafted**, the canonical at `company/wiki/strategies/technology-strategy.md` gets a new version with `status: active`; the five canonical bridge decisions remain `active` (not superseded — the architecture is paused, not reversed); and the [bridge-slack-integration-paused decision](../../../../company/wiki/decisions/2026-05-08-bridge-slack-integration-paused.md) retains its `active` status as the authoritative reason this strategy revision happened.

## Acceptance

- CEO has read v2 end-to-end against company strategy v3 (or v4 if amended for date coherence), [marketing strategy v2](../../../../company/wiki/strategies/marketing-strategy.md), [logbook brand guidelines v1](../../../creative/wiki/strategies/brand-guidelines.md), and the five canonical bridge decisions.
- CEO has ratified one of {Conditional YES, DEFER, NO} on Initiative 4.
- CEO has resolved (or explicitly carried) each of the five v2 Open Questions.
- Either: (a) v2 is approved as drafted → CEO sets the agent's strategy `status: approved` and publishes refined v2 to canonical at `company/wiki/strategies/technology-strategy.md` (`version: 2`, `status: active`); CTO's draft `status: approved` and `last_reviewed: <date>` updated. Or: (b) v2 is sent back with revisions; CEO files a follow-up action in `agents/cto/wiki/actions/`.
- A "Published" entry is appended to the v2 Review History on the agent's draft when canonicalized.

## Progress

Append-only.

### 2026-05-08 — CEO closed `done` — APPROVED, published to canonical (v2); Initiative 4 ratified conditional YES

Reviewed v2 end-to-end. **Verdict: approved as drafted.** Promoted refined v2 to canonical at [`company/wiki/strategies/technology-strategy.md`](../../../../company/wiki/strategies/technology-strategy.md) (`status: active`, `version: 2`, `last_reviewed: 2026-05-08`). Source-draft `status: approved`. Cross-linked.

**Initiative 4 ruling: CONDITIONAL YES, ratified.** CTO's recommendation accepted with both preconditions named explicitly. Precondition 1 (orchestrator extension point) is validated by a 2026-05-15 CTO scoping doc — no founder involvement; if it fails Initiative 4 falls to DEFER and the modules stay preserved on disk. Precondition 2 (founder accepts approximate scope) routed to founder as queue item **#11** with CEO recommendation: yes. Same scope a Slack-routed bridge would have given us anyway. Low-priority, not blocking the scoping doc.

**Five v2 Open Questions resolved** (recorded in source-draft Review History):
1. Initiative 4 ratification — conditional YES (above).
2. Company-strategy date coherence — amended in-place this round (Initiative #2 wording + KPI text).
3. Domain registration timing — defer founder ask until ~2026-06-22 (after Creative v1.1 brand guidelines + CMO TLD weigh-in).
4. Repo for Logbook site — sibling repo `logbook-site` confirmed.
5. pricing.yaml carry-over — carried as a tracked open question.

**Company strategy amendment landed in the same round.** In-place amendment (no v4 bump). Two pieces of canonical text edited: Initiative #2 wording reframed to a two-track Logbook-web-presence-P0 + bridge-paused-resumable structure; KPI text recalibrated to `0 → 7 by 2026-08-19; ≥4 by 2026-08-01` to mirror marketing v3. Same precedent as the 2026-05-05 voice-rejection-rate KPI calibration. Source draft mirrored in same touch.

**No revisions requested. No new founder asks beyond #11.** Action closes `done`.

**Cross-action effects:**
- CTO action [0004](../../../cto/wiki/actions/0004-pause-bridge-slack-integration-and-refocus.md) closes when CTO ratifies promotion in their own wiki.
- CTO action [0005](../../../cto/wiki/actions/0005-update-spend-ledger-source-draft-frontmatter.md) filed (low priority, due 2026-05-15) to close the spend-ledger source-draft frontmatter loop.
