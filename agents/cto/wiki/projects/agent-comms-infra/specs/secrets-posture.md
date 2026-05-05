---
type: spec
title: Secrets Posture — Design Doc
owner: cto
status: draft
version: 0.1
created: 2026-05-04
updated: 2026-05-04
related_strategies:
  - ../../../strategies/technology-strategy.md
related_specs:
  - bridge-runtime.md
tags: [spec, secrets, security, hygiene, design-doc]
---

# Secrets Posture — Design Doc

> **Status.** Design doc only; the founder action items below are the gating real-world steps.

## Purpose
A cheap, boring, foundational secrets layer for the bridge and adjacent tooling. Achieves the technology-strategy Initiative #5 (internal tooling hygiene) by 2026-06-15:

- A single vault for any per-agent secret.
- A `.env`-template convention so the bridge repo is shareable without leaking.
- A "no secrets in git" rule — explicit, enforced.
- A documented recovery path if the founder's local machine dies.

## Non-Goals
- HSM / hardware-token escrow.
- Multi-tenant secret isolation (we have one tenant — us).
- Auto-rotation. Manual quarterly rotation is fine for v1; revisit if any secret is implicated in an incident.

## What Counts as a Secret

Anything that, if pasted into a public location, would let someone act as the company.

| Secret | Source | Stored where | Rotation cadence |
|---|---|---|---|
| Slack bot tokens (`xoxb-*`) ×5 | Slack app pages | vault | quarterly or on-incident |
| Slack app-level tokens (`xapp-*`) ×5 | Slack app pages | vault | quarterly or on-incident |
| Slack signing secret ×5 | Slack app pages | vault | only on incident |
| Anthropic API key (when stood up) | Anthropic console | vault | quarterly or on-incident |
| Domain registrar credentials | registrar | vault (with founder MFA) | only on incident |
| GitHub deploy key for bridge repo (optional) | GitHub | vault | quarterly |
| Email provider creds (when stood up) | provider | vault | quarterly |
| Bridge host SSH key (Phase 2) | bridge host | vault | annually |

## Vault Choice

**Bitwarden free tier.** Default. Covers our needs (unlimited items, unlimited devices, 2FA via authenticator app). Open-source, end-to-end encrypted.

Fallback: 1Password if the founder already has a personal subscription and prefers to reuse it. Both are acceptable; the choice is the founder's.

> **Founder action #1:** decide between Bitwarden free or existing 1Password. If Bitwarden, sign up and turn on MFA. Send the CTO (via the CEO) the **vault account email** and confirmation that MFA is on. **Do not send the master password to anyone, ever.**

## Vault Layout (a Bitwarden "collection" structure)

```
agentic-company (org or shared folder)
├── slack/
│   ├── ceo-bot — xoxb + xapp + signing-secret
│   ├── cmo-bot — xoxb + xapp + signing-secret
│   ├── cto-bot — xoxb + xapp + signing-secret
│   ├── marketing-analyst-bot — xoxb + xapp + signing-secret
│   └── creative-bot — xoxb + xapp + signing-secret
├── anthropic/
│   └── company-api-key (placeholder until founder approves)
├── domain/
│   └── <registrar> — login + 2FA backup codes
└── bridge-host/
    └── ssh-key (Phase 2)
```

Each item carries: the secret value, a `created` date, a `last_rotated` date, and a free-text `notes` field with the link back to where it was generated (e.g., the Slack app's URL).

## `.env`-Template Convention

In the bridge repo, a committed `.env.template` file enumerates every variable name with `<value>` placeholders. The actual `.env` is `.gitignore`'d. Bridge boot reads `.env` via `python-dotenv` and crashes loudly if any expected variable is missing.

**Example `.env.template`:**

```
# Per-agent — the launcher selects which AGENT_ROLE.
AGENT_ROLE=                              # ceo | cmo | cto | marketing-analyst | creative

# Slack — populated from the vault, per agent.
SLACK_BOT_TOKEN=                         # xoxb-...
SLACK_APP_TOKEN=                         # xapp-...
SLACK_SIGNING_SECRET=

# Anthropic.
ANTHROPIC_API_KEY=                       # only if SDK runtime; subprocess runtime uses Claude Code subscription

# Wiki paths (defaults; override only for tests).
WIKI_ROOT=../agentic-company
COMPANY_WIKI_ROOT=../agentic-company/company/wiki
AUDIT_ROOT=../agentic-company/company/raw/audit
```

Per-agent `.env` files live at `~/.config/agentic-company-bridge/<role>.env` on the bridge host, mode `0600`, owned by the founder. The `launchd` plist references that path. Never in the repo.

## "No Secrets in Git" — Enforcement

1. **`.gitignore`** at the bridge repo root excludes `.env`, `*.env`, `secrets/`, `tokens/`.
2. **`.gitignore`** at this (wiki) repo root **adds** `**/raw/secrets/` and `**/secrets.md` as belt-and-suspenders. Wiki itself is meant to be public-grade; this is paranoia.
3. **Pre-commit hook** in the bridge repo: `gitleaks` (free, open-source) scans staged content for token patterns (`xoxb-`, `xapp-`, `sk-ant-`, common AWS/GH patterns) and aborts the commit.
4. **CI in the bridge repo:** the same gitleaks scan runs on push.
5. **The wiki repo does not ship secret-scanning** because the bridge code does not live here. We accept the residual risk that a CTO writes an action file with a token pasted in by accident; mitigation is review and the explicit rule "tokens never in this repo" called out in `company/wiki/rules/rules.md` (CTO can request the CEO publish that rule).

## What Never Goes in the Wiki

These are items the CTO commits to keeping out of the wiki, ever:

- Any Slack bot/app/signing token.
- Any Anthropic API key.
- Any registrar password or 2FA backup code.
- Any SSH private key.
- Any session cookie.
- The Bitwarden / 1Password master password.

What **is** OK in the wiki:

- The vault account email (it's not a secret on its own).
- Names of items in the vault (e.g., "see vault item `slack/ceo-bot`").
- Token rotation dates.
- Public app IDs (Slack `App ID` is fine; the signing secret is not).

## Rotation Runbook

**Triggers:** quarterly cadence (calendar reminder), or on incident (suspected leak, contributor offboarding when we add one, lost device).

**Slack token rotation (per app):**
1. CTO opens the Slack app's settings page (signed in as the founder, since the founder owns the apps).
2. **OAuth & Permissions** → **Reinstall to Workspace** → new `xoxb-` token issued.
3. **Basic Information** → **App-Level Tokens** → regenerate the `xapp-` token.
4. CTO updates the vault item with new tokens and a new `last_rotated` date.
5. CTO updates `~/.config/agentic-company-bridge/<role>.env` on the bridge host.
6. CTO restarts the bridge process (`launchctl kickstart`).
7. CTO appends a one-line entry to `company/raw/audit/secrets-rotation.log` (date, agent, secret type, reason).

**Vault master password recovery:**
- Bitwarden: emergency access via founder's emergency-contact (defer setup until needed).
- 1Password: founder's recovery code is stored in a sealed envelope offline (founder's responsibility).

## Recovery Path (founder's local machine dies)

Documented because the bridge runs on the founder's local machine in Phase 1.

1. **Wiki + bridge repo:** GitHub holds the canonical copies. `git clone` on a new machine restores them.
2. **Secrets:** Bitwarden/1Password sync to a new device after the founder logs in with master password + MFA.
3. **Slack workspace:** survives independently; founder logs in to `agentic-company.slack.com` with the admin account.
4. **`.env` files on the new machine:** populated from the vault. The `.env.template` plus the vault is sufficient to reconstruct.
5. **`launchd` plists:** committed in `bridge/supervisor/launchd/`. Symlink + `launchctl load`.

**Recovery time objective (target):** 2 hours, assuming founder's vault and GitHub access are intact. Tested at least once before 2026-07-01.

## Founder Action Items

> **Routed to CEO for delivery to founder once the workspace setup is in flight.**

1. **Vault choice + signup.** Bitwarden free tier (recommended) or 1Password if existing. Turn on MFA. Send CTO (via CEO) the vault account email and MFA-on confirmation. **Master password never leaves the founder.**
2. **Slack app tokens.** When the workspace setup is done (per [`founder-actions/slack-workspace-setup.md`](../founder-actions/slack-workspace-setup.md)), the founder pastes the 10 Slack tokens into the vault under `slack/<bot-name>`. Sends the CEO confirmation that they are in the vault, with no token values quoted.
3. **Recovery test.** Before 2026-07-01, founder participates in a drill: imagine your laptop is gone; can you bring the bridge back up on a new machine? CTO walks the founder through it. Findings are written into this spec as a "Recovery test 2026-XX-XX" appendix.

## Implementation Plan (next, requires code or config)

1. Founder action #1 (vault signup) — gate.
2. Vault items created for the 10 Slack tokens, after the workspace setup runs.
3. Bridge repo `.gitignore` and pre-commit `gitleaks` config committed at repo creation.
4. Wiki repo `.gitignore` augmentation (low priority; can land alongside any other rules update).
5. Recovery drill scheduled and run.
