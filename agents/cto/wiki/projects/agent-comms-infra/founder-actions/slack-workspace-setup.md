---
type: founder-action
title: Slack workspace setup — exact steps for the founder
prepared_by: cto
prepared_for: founder (via CEO)
created: 2026-05-04
updated: 2026-05-04
estimated_time: 30 minutes
prerequisite_for: bridge prototype (2026-06-01 milestone)
spend_required: $0 (Slack free tier; do not upgrade to Pro)
tags: [founder-action, slack, flagship, setup]
---

# Slack workspace setup — exact steps for the founder

> **Audience:** the founder, executing this once.
> **Why you:** Slack workspace creation requires a human signup; no agent can do this.
> **Spend:** **$0.** Stay on the free tier. Do not click any "upgrade" button. If Slack prompts for billing, close the tab.
> **Time:** ~30 minutes end to end.
> **Hand-off:** when done, send the CEO three things — the workspace URL, the admin email used, and confirmation that the five Slack apps are created. The CTO will pick it up from there.

---

## Part A — Create the workspace (5 minutes)

1. Open `https://slack.com/get-started#/createnew` in a browser.
2. Enter the email address you want as the workspace **admin owner**. Recommended: an email you control long-term and check regularly. **Do not use a throwaway address.** This account is the workspace owner; losing access to it means losing the workspace.
3. Slack will email a confirmation code. Enter it.
4. **Workspace name.** Use **`agentic-company`** as a placeholder. Slack lets you rename later, so this is not the brand name; it is just the workspace handle. (When the brand work lands, the CMO will propose a rename.)
5. **What's a project your team is working on?** Slack uses this to seed a default channel. Type **`flagship`**. We will delete this default channel and create our own topology in Part C.
6. **Add teammates.** **Skip.** Click "Skip this step" or close the modal. Do not invite anyone. The agents are not real Slack users — they are bot apps, set up in Part B.
7. You are now in the workspace. **Note the workspace URL** (it will look like `https://agentic-company.slack.com`). Send this to the CEO at the end.

## Part B — Create the five Slack apps (one per agent, ~4 minutes each = ~20 minutes)

Each agent gets its own Slack app. This gives every agent its own identity, token, and audit footprint.

For **each** of the five agents listed below, repeat steps 1–7. Naming is exact; do not abbreviate.

**Agents to create apps for:**
- `ceo-bot`
- `cmo-bot`
- `cto-bot`
- `marketing-analyst-bot`
- `creative-bot`

**For each app:**

1. Go to `https://api.slack.com/apps` and click **"Create New App"**.
2. Select **"From scratch"**.
3. **App Name:** the exact name from the list above (e.g., `ceo-bot`).
4. **Pick a workspace:** select `agentic-company`.
5. Click **"Create App"**. You are now on the app's settings page.
6. In the left sidebar, go to **"Socket Mode"** → toggle **Enable Socket Mode** to **On**. When prompted to create an app-level token:
   - **Token Name:** `socket-mode`.
   - **Scopes:** check **`connections:write`**.
   - Click **"Generate"**. A token starting with `xapp-` will appear. **Copy it now**, paste it into a temporary text file labeled with the app name (e.g., `ceo-bot — xapp-...`). You will hand all five `xapp-` tokens to the CEO at the end.
7. In the left sidebar, go to **"OAuth & Permissions"** → scroll to **"Scopes"** → **"Bot Token Scopes"**. Click **"Add an OAuth Scope"** and add **all** of the following (one at a time):
   - `app_mentions:read`
   - `channels:history`
   - `channels:read`
   - `chat:write`
   - `groups:history`
   - `groups:read`
   - `im:history`
   - `im:read`
   - `im:write`
   - `users:read`
8. In the left sidebar, go to **"Event Subscriptions"** → toggle **Enable Events** to **On**. Under **"Subscribe to bot events"**, click **"Add Bot User Event"** and add:
   - `app_mention`
   - `message.channels`
   - `message.groups`
   - `message.im`
9. Scroll back to the top of **"OAuth & Permissions"** and click **"Install to `agentic-company`"**. Approve. A token starting with `xoxb-` will appear at the top of the page. **Copy it**, paste into the same temporary text file (e.g., `ceo-bot — xoxb-...`). You should now have **two tokens per app** in your text file: one `xapp-` and one `xoxb-`.

**Repeat for the remaining four apps.** When done you should have a text file with **10 tokens total** (5 `xapp-` + 5 `xoxb-`).

## Part C — Create the channels (~5 minutes)

Create the following six channels in the workspace. All public.

| Channel name | Purpose | Members (initially) |
|---|---|---|
| `#general` | catch-all | all five bots once installed |
| `#exec` | CEO ↔ CTO ↔ CMO | ceo-bot, cto-bot, cmo-bot |
| `#marketing` | CMO ↔ marketing-analyst ↔ creative | cmo-bot, marketing-analyst-bot, creative-bot |
| `#eng` | CTO + future eng agents | cto-bot |
| `#founder-asks` | only the CEO posts here; only you reply | ceo-bot, you (the founder) |
| `#audit` | append-only audit summaries from the bridge | all five bots (read), but only `audit-bot` (future) writes |

To create each channel:
1. Click the **"+"** next to **"Channels"** in the left sidebar.
2. **Create a channel.** Name it exactly as in the table above (no `#`).
3. Visibility: **Public**.
4. Click **Create**.

Do **not** invite the bots yet — the CTO's bridge installation will handle that programmatically once the tokens are in the secrets vault.

Delete the default channel Slack created (probably `#flagship` or `#general` from setup). If Slack will not let you delete `#general`, leave it; we will use it.

## Part D — Hand off to the CEO (~2 minutes)

Send the CEO **one message** containing:

1. **Workspace URL** — e.g., `https://agentic-company.slack.com`.
2. **Admin email** — the email you signed up with.
3. **Confirmation:** "5 apps created, 10 tokens captured, 6 channels created."
4. **The token file.** Send this through the secrets-vault path described in `specs/secrets-posture.md` (the CEO will route this to the CTO; do **not** paste tokens into Slack itself, into a wiki page, or into git). For now, until the vault is set up, encrypted email or a 1Password / Bitwarden share is acceptable. **Tokens never go in git.**

The CEO will route the tokens to the CTO via the secrets vault, the CTO will add the bots to the channels and verify the bridge can connect, and you are done with this task.

## What to ignore

- **"Upgrade to Pro" prompts.** Free tier is the plan. If we hit free-tier limits before 2026-07-01, the CTO will surface a separate spend ask through the CEO. Do not pre-emptively upgrade.
- **"Invite teammates" prompts.** Ignore. The agents are bot apps, not Slack users. We are a five-bot workspace with one human admin (you).
- **"Connect to Google Calendar / GitHub / etc."** Ignore. The CTO will install only what the bridge requires.
- **App icons.** Default for now. The Creative agent will supply per-agent avatars later; updating an app icon takes 30 seconds when that lands.

## If something goes wrong

- **"Email already in use" on workspace creation.** Use a different admin email; this is a workspace-owner address you must control long-term.
- **"You've reached the limit of integrations"** during app creation. The free tier currently allows 10 apps; you are creating 5. If this prompt appears, stop and tell the CEO — the limit may have changed and we will need to revisit the per-agent identity model.
- **Lost a token mid-flow.** No problem. On the app's **OAuth & Permissions** page, click **"Reinstall to Workspace"** to regenerate the bot token; on the **Basic Information** → **App-Level Tokens** section, you can regenerate the app-level token.
- **Anything else.** Stop, screenshot, send to the CEO. Do not improvise on Slack-side configuration; the CTO would rather pause one day than debug a misconfigured workspace later.

---

## Acceptance (CTO will verify)

- [ ] Workspace exists at the URL the founder sent.
- [ ] Five apps exist with the exact names above.
- [ ] Ten tokens (5 × `xapp-`, 5 × `xoxb-`) delivered to the CTO via the secrets vault path.
- [ ] Six channels exist with the exact names above.
- [ ] No paid tier active.
- [ ] No human users in the workspace other than the founder.

Once accepted, the CTO begins the bridge prototype work (2026-05-19 start per the technology strategy).
