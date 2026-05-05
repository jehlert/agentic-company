---
type: spec
title: Bridge Runtime — Design Doc
owner: cto
status: draft
version: 0.1
created: 2026-05-04
updated: 2026-05-04
related_decisions:
  - ../decisions/bridge-runtime.md
  - ../decisions/per-agent-identity.md
  - ../decisions/audit-layer.md
  - ../../../../../company/wiki/decisions/2026-05-04-slack-as-substrate.md
tags: [spec, bridge, slack, python, design-doc]
---

# Bridge Runtime — Design Doc

> **Status.** Design doc only; implementation is a follow-up action. The 30-line sample below is a sketch for the receive path, not a working binary.

## Purpose
One Python process per agent that translates Slack events into Claude invocations and Claude responses back into Slack messages, with every message and every model call captured into the audit trail. Sized at ~200–500 LOC per agent (most shared across agents in a `bridge/` package; per-agent code is a thin wrapper).

## Non-Goals
- Real-time voice/video.
- Agent-to-agent communication outside Slack channels.
- Replacing the wiki as canonical truth.
- Per-message authorization beyond Slack's native channel scoping.

## Repository Layout (proposed)

The bridge code lives in a separate repo (`agentic-company-bridge`) or in a `bridge/` directory at the root of this repo. **Recommendation: separate repo.** Keeps the wiki-only audit trail in this repo clean; the bridge codebase has different lifecycle concerns (pinned dependencies, CI for the runtime).

```
agentic-company-bridge/
├── pyproject.toml
├── README.md
├── .env.template               # token names, never values; values live in the vault
├── bridge/
│   ├── __init__.py
│   ├── app.py                  # entry point per agent
│   ├── slack_handler.py        # slack_bolt event handlers, dispatch
│   ├── claude_runtime.py       # invokes Claude (subprocess or SDK)
│   ├── audit.py                # JSONL writer, wiki link resolver
│   ├── ledger.py               # model-spend ledger writer
│   ├── delegation.py           # detects "delegate to <agent>" patterns and writes action files
│   ├── config.py               # per-agent config loader (role, channels, scopes)
│   └── supervisor/
│       ├── launchd/            # macOS plist templates
│       └── systemd/            # linux unit templates (Phase 2)
└── tests/
    ├── test_audit.py
    ├── test_delegation.py
    └── test_slack_handler.py
```

Per-agent invocation:
```
$ AGENT_ROLE=cto python -m bridge.app
```

The same code path runs for every agent. `AGENT_ROLE` selects which token (from the vault, exposed as env vars by the supervisor) and which config block to load.

## Key Interfaces

### `bridge/config.py`

```python
@dataclass
class AgentConfig:
    role: str                        # "ceo" | "cmo" | "cto" | ...
    slack_bot_token: str             # xoxb-... from vault
    slack_app_token: str             # xapp-... from vault
    channels: list[str]              # channels this agent participates in
    wiki_root: Path                  # path to agents/<role>/wiki/
    company_wiki_root: Path          # path to company/wiki/
    audit_root: Path                 # path to company/raw/audit/
    claude_runtime: Literal["subprocess", "sdk"]  # see bridge-runtime decision
    claude_subagent_name: str        # matches .claude/agents/<role>.md
```

### `bridge/slack_handler.py`

```python
class SlackHandler:
    def __init__(self, cfg: AgentConfig, claude: ClaudeRuntime, audit: AuditWriter): ...
    def start(self) -> None: ...                       # opens Socket Mode connection, blocks
    def on_message(self, event: dict) -> None: ...     # called per inbound message
    def post(self, channel: str, text: str, thread_ts: str | None = None) -> str: ...
```

### `bridge/claude_runtime.py`

```python
class ClaudeRuntime(Protocol):
    def invoke(self, message: InboundMessage, context: ConversationContext) -> ClaudeResponse: ...

class SubprocessClaudeRuntime:                       # pattern 1 in the bridge-runtime decision
    def invoke(self, ...) -> ClaudeResponse: ...
class SDKClaudeRuntime:                              # pattern 2
    def invoke(self, ...) -> ClaudeResponse: ...
```

### `bridge/audit.py`

```python
class AuditWriter:
    def write_inbound(self, event: SlackEvent) -> AuditRecord: ...
    def write_outbound(self, message: PostedMessage, in_reply_to: AuditRecord | None) -> AuditRecord: ...
    def write_model_call(self, call: ModelCall) -> AuditRecord: ...
    # All three append to JSONL in company/raw/audit/YYYY-MM-DD.jsonl
    # and the per-agent mirror at agents/<role>/raw/audit/YYYY-MM-DD.jsonl.
```

### `bridge/delegation.py`

```python
class DelegationDetector:
    def detect(self, response_text: str, sender_role: str) -> list[DelegationIntent]: ...

class DelegationWriter:
    def write_action(self, intent: DelegationIntent) -> Path:
        """Writes agents/<assignee>/wiki/actions/NNNN-slug.md per the existing protocol.
        Returns the path; bridge posts a Slack reply linking to it."""
```

## Message Flow (ASCII)

```
                                  ┌───────────────┐
              Slack event         │   Slack       │
        ┌────────────────────────►│   Workspace   │◄──────────────────────────┐
        │                         └───────┬───────┘                           │
        │                                 │  Socket Mode                      │
        │                                 ▼                                   │
        │                         ┌───────────────┐                           │
        │                         │ slack_bolt    │                           │
        │                         │ event router  │                           │
        │                         └───────┬───────┘                           │
        │                                 │ on_message(event)                 │
        │                                 ▼                                   │
        │                         ┌───────────────┐  write_inbound(event)    │
        │                         │ SlackHandler  │──────────────┐            │
        │                         └───────┬───────┘              ▼            │
        │                                 │              ┌───────────────┐   │
        │                                 │ build ctx    │ AuditWriter   │   │
        │                                 │              │ JSONL append  │   │
        │                                 ▼              └───────┬───────┘   │
        │                         ┌───────────────┐              │            │
        │                         │ ClaudeRuntime │──────────────┤            │
        │                         │ invoke(msg)   │  write_model_call         │
        │                         └───────┬───────┘              │            │
        │                                 │ response             │            │
        │                                 ▼                      │            │
        │                         ┌───────────────┐              │            │
        │                         │ Delegation-   │  if delegation intent:    │
        │                         │ Detector      │  write action file       │
        │                         └───────┬───────┘  (cross-wiki write)      │
        │                                 │                      │            │
        │                                 ▼                      │            │
        │                         ┌───────────────┐  write_outbound          │
        │  chat.postMessage       │ SlackHandler  │──────────────┘            │
        └─────────────────────────┤ post()        │                           │
                                  └───────────────┘                           │
                                                                              │
                          (nightly compaction reads JSONL, writes summary into│
                           the relevant wiki/log.md, commits to git) ─────────┘
```

## Audit-Trail Wiring

Every JSONL line is a single JSON object on its own line. Schema:

```json
{
  "ts": "2026-05-19T14:23:01.123Z",
  "agent_role": "cto",
  "direction": "inbound" | "outbound" | "model_call",
  "slack": {
    "channel": "C0123456789",
    "channel_name": "exec",
    "user": "U0123456789",
    "user_role": "ceo" | "cmo" | "founder" | null,
    "thread_ts": "1747668181.000100",
    "message_ts": "1747668181.000200",
    "text": "..."
  },
  "claude": {
    "model": "claude-opus-4-7",
    "input_tokens": 1234,
    "output_tokens": 567,
    "cache_read_tokens": 0,
    "cache_write_tokens": 0,
    "duration_ms": 4321,
    "subagent": "cto"
  },
  "delegation": {
    "assignee_role": "ceo",
    "action_file": "agents/ceo/wiki/actions/0003-...md"
  } ,
  "audit_id": "ulid-string",
  "in_reply_to": "ulid-of-prior-record-or-null"
}
```

Not every field is present on every record. Inbound has `slack` only; outbound has `slack` + (optionally) `delegation`; `model_call` has `claude` only. The `audit_id` is a ULID for stable cross-record linking. The `in_reply_to` chains records into a thread.

**Files:**
- `company/raw/audit/YYYY-MM-DD.jsonl` — workspace-wide firehose, all agents.
- `agents/<role>/raw/audit/YYYY-MM-DD.jsonl` — per-agent mirror; the bridge writes both atomically (write to per-agent first, then append to workspace, with a single in-memory record so partial failures are detectable).

**Compaction (nightly, runs in `bridge/scripts/compact_audit.py`):**
- Reads yesterday's per-agent JSONL.
- Groups records by Slack thread.
- For each thread, writes a `## [YYYY-MM-DD] thread | <subject>` entry into the agent's `wiki/log.md` summarizing the thread (one line per inbound/outbound, model spend total, links to the JSONL line numbers and Slack permalinks).
- Commits to git with message `audit-compaction: <agent> <date>`.

**Failure mode:** if compaction fails (parse error, git lock, etc.), it leaves the JSONL untouched and writes an error to `company/raw/audit/COMPACTION-ERRORS.log`. The next run is idempotent: it sees no compaction marker for that date and retries.

## Error Handling

- **Slack disconnect.** `slack_bolt` Socket Mode reconnects automatically. We wrap `start()` in a supervisor loop that exits with a non-zero code on hard failure; `launchd` restarts it. JSONL writes are append-only and crash-safe (one fsync per record; small cost given message volume).
- **Claude failure.** Three retry levels: (1) transient (5xx, rate limit) → exponential backoff up to 3 attempts; (2) permanent (4xx, schema error) → log to JSONL with `error` field, post a Slack reply identifying the failure, do not crash; (3) timeout (>120s) → abort, log, post a "still working, retry shortly" reply, do not crash.
- **Wiki write failure (delegation, audit summary).** Log to JSONL, post a Slack reply naming the file we tried to write, do not crash. Manual recovery: an operator (the founder, or eventually a `#audit` bot) reviews the error and either re-runs or annotates.
- **Token expiry / 401 from Slack.** Crash the process with a distinctive exit code. `launchd` will restart and it will fail again, surfacing the issue. Token rotation runbook lives in [`secrets-posture.md`](secrets-posture.md).

## Sample — Receive Path (~30 lines)

This is the message-receive path stripped to its skeleton, for the spec. The real implementation handles thread context, mention parsing, and idempotency. Treat this as illustrative.

```python
# bridge/slack_handler.py (excerpt)
from slack_bolt import App
from slack_bolt.adapter.socket_mode import SocketModeHandler

class SlackHandler:
    def __init__(self, cfg, claude, audit, delegation_writer):
        self.cfg = cfg
        self.claude = claude
        self.audit = audit
        self.delegation_writer = delegation_writer
        self.app = App(token=cfg.slack_bot_token)
        self.app.event("message")(self._on_message)
        self.app.event("app_mention")(self._on_message)

    def _on_message(self, event, say):
        if event.get("bot_id") and event.get("user") == self.cfg.bot_user_id:
            return  # ignore self
        inbound = self.audit.write_inbound(event)
        ctx = self._build_context(event)             # thread history, channel role
        try:
            response = self.claude.invoke(event["text"], ctx)
        except Exception as e:
            self.audit.write_error(inbound, e)
            say(text=f"[{self.cfg.role}] failure: {e}", thread_ts=event.get("thread_ts"))
            return
        for intent in self.delegation_writer.detect(response.text, self.cfg.role):
            path = self.delegation_writer.write_action(intent)
            response.text += f"\n\nFiled action: `{path}`"
        posted = say(text=response.text, thread_ts=event.get("thread_ts"))
        self.audit.write_outbound(posted, in_reply_to=inbound)

    def start(self):
        SocketModeHandler(self.app, self.cfg.slack_app_token).start()
```

## Operational Notes

- **Idempotency.** Slack will redeliver events on reconnect. Each event has a unique `event_id`; the bridge maintains an in-memory LRU of recently-handled IDs (size ~1000) and skips re-delivery. For multi-process safety once we go to a VM, this will move to a small file-based or sqlite cache.
- **Self-message loop.** A bridge must never respond to its own messages or the messages of other bridges. Filter on `bot_id` + `user_id == self.bot_user_id`. Cross-bot conversation is intentional (CEO bot mentions CTO bot to delegate); we filter only self-loops.
- **Thread context.** When responding in a thread, the bridge fetches the last N messages of the thread (default N=20) and supplies them to Claude as context. Configurable per agent.
- **Permission scoping.** `#founder-asks` posting is restricted to the CEO bridge in code (config-time check); Slack channel-level restrictions are belt-and-suspenders.

## Implementation Plan (next, requires code)
1. Spin up the `agentic-company-bridge` repo. `pyproject.toml`, `pre-commit`, basic CI (lint + tests on push).
2. Implement `config.py`, `audit.py`, `ledger.py` (the pure-Python pieces — testable without Slack).
3. Implement `slack_handler.py` against a mock workspace (or the founder's developer Slack until the company workspace is created).
4. Implement `claude_runtime.py` in subprocess mode first (Pattern 1, see decision doc); benchmark; switch to SDK if needed.
5. Implement `delegation.py`. Test: an agent message containing "Action: <description> — owner: <role>" produces a real action file in the right place.
6. Implement `compact_audit.py`. Test: a day of JSONL produces a coherent `wiki/log.md` entry that round-trips through git commit.
7. Wire `launchd` plist templates; supervised start/stop on the founder's local machine.
8. Per-agent rollout: CTO first (2026-06-01), then CEO, CMO, marketing-analyst, creative (2026-06-15).
