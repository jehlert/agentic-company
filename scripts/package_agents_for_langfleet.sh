#!/usr/bin/env bash
# Package each known agent into a zip for upload to LangChain Fleet.
#
# Output: dist/langfleet/<role>.zip — one per agent.
#
# Zip layout (matches the structure Langfleet exports/imports):
#   AGENTS.md          ← .claude/agents/<role>.md      (agent definition)
#   <role>.md          ← agents/<role>/<role>.md       (role file)
#   wiki/              ← agents/<role>/wiki/           (the agent's private wiki)
#   raw/               ← agents/<role>/raw/            (only if non-empty)
#   company/           ← company/                      (CEO ONLY — README.md + wiki/ + non-empty raw/)
#   config.json        ← copied verbatim from $TEMPLATE_DIR (you customize after import)
#   tools.json         ← copied verbatim from $TEMPLATE_DIR (you customize after import)
#
# Usage:
#   ./scripts/package_agents_for_langfleet.sh
#   LANGFLEET_TEMPLATE_DIR=/path/to/sample ./scripts/package_agents_for_langfleet.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
DIST_DIR="$PROJECT_ROOT/dist/langfleet"
STAGING_DIR="$PROJECT_ROOT/dist/.langfleet-staging"

# Source folder for Langfleet's config.json + tools.json templates. Copied
# verbatim into each zip; the user updates them per-agent after import.
# Override with: LANGFLEET_TEMPLATE_DIR=/path/to/folder ./script.sh
TEMPLATE_DIR="${LANGFLEET_TEMPLATE_DIR:-/Users/jehlert/Downloads/CEO_(company_1)}"

AGENTS=(ceo cmo cto marketing-analyst creative)

require_dir() {
  local path="$1"
  local label="$2"
  if [ ! -d "$path" ]; then
    echo "ERROR: $label not found at $path" >&2
    exit 1
  fi
}

require_file() {
  local path="$1"
  local label="$2"
  if [ ! -f "$path" ]; then
    echo "ERROR: $label not found at $path" >&2
    exit 1
  fi
}

dir_has_content() {
  local path="$1"
  [ -d "$path" ] && [ -n "$(ls -A "$path" 2>/dev/null)" ]
}

# Rewrite the agent's own absolute-from-project-root paths to the flat layout
# used inside the zip. Applied to every .md file under the given directory.
#   agents/<role>/wiki/      -> wiki/
#   agents/<role>/<role>.md  -> <role>.md
#   agents/<role>/raw/       -> raw/
# Literal `<role>` placeholders (e.g. in company/README.md) are NOT touched
# because the regex requires the actual role slug.
rewrite_paths_in_md_files() {
  local dir="$1"
  local role="$2"
  local f tmp
  while IFS= read -r -d '' f; do
    tmp="$(mktemp)"
    sed \
      -e "s|agents/${role}/wiki/|wiki/|g" \
      -e "s|agents/${role}/${role}\\.md|${role}.md|g" \
      -e "s|agents/${role}/raw/|raw/|g" \
      "$f" > "$tmp" && mv "$tmp" "$f"
  done < <(find "$dir" -type f -name '*.md' -print0)
}

# Strip Claude-specific references from every .md file under the given directory.
# These zips target Lang, not Claude Code, so the contents must be brand-neutral.
#   - Removes `mcp__claude_ai_*` MCP tool names from frontmatter `tools:` lines
#     (leaves the generic `Read, Write, Edit, Bash, Grep, Glob`).
#   - Rebrands "Claude Code" -> "Lang", "Claude Agent SDK" -> "Lang Agent SDK".
#   - Drops `.claude/agents/` path references; collapses `.claude/agents/<role>.md`
#     to `AGENTS.md`.
#   - Replaces "subagent"/"Subagent" with "agent"/"Agent" (word-boundary safe).
#   - Renames `CLAUDE.md` -> `README.md` in body text. The actual
#     `company/CLAUDE.md` file is renamed to `company/README.md` in the main loop.
strip_claude_specific() {
  local dir="$1"
  local f
  while IFS= read -r -d '' f; do
    perl -i -pe '
      s/(?:,\s*mcp__claude_ai_\w+)+//g;
      s/^mcp__claude_ai_\w+,?\s*//;
      s/Claude Agent SDK/Lang Agent SDK/g;
      s/Claude Code/Lang/g;
      s|\.claude/agents/[a-z-]+\.md|AGENTS.md|g;
      s|\.claude/agents/||g;
      s/Subagent definition/Agent definition/g;
      s/subagent definition/agent definition/g;
      s/Subagents/Agents/g;
      s/subagents/agents/g;
      s/(?<![A-Za-z])Subagent(?![A-Za-z])/Agent/g;
      s/(?<![A-Za-z])subagent(?![A-Za-z])/agent/g;
      s/\bCLAUDE\.md\b/README.md/g;
    ' "$f"
  done < <(find "$dir" -type f -name '*.md' -print0)
}

# Validate inputs
for role in "${AGENTS[@]}"; do
  require_file "$PROJECT_ROOT/.claude/agents/$role.md"  "subagent definition for $role"
  require_file "$PROJECT_ROOT/agents/$role/$role.md"     "role file for $role"
  require_dir  "$PROJECT_ROOT/agents/$role/wiki"          "wiki for $role"
done
require_file "$PROJECT_ROOT/company/CLAUDE.md" "company/CLAUDE.md"
require_dir  "$PROJECT_ROOT/company/wiki"      "company/wiki"

# Reset output
rm -rf "$DIST_DIR" "$STAGING_DIR"
mkdir -p "$DIST_DIR" "$STAGING_DIR"

for role in "${AGENTS[@]}"; do
  echo "Packaging $role..."

  pkg_dir="$STAGING_DIR/$role"
  mkdir -p "$pkg_dir"

  # AGENTS.md — Langfleet's agent-definition file
  cp "$PROJECT_ROOT/.claude/agents/$role.md" "$pkg_dir/AGENTS.md"

  # Role file at top level (referenced by AGENTS.md)
  cp "$PROJECT_ROOT/agents/$role/$role.md" "$pkg_dir/$role.md"

  # Agent's wiki — copy directory CONTENTS into pkg_dir/wiki/
  mkdir -p "$pkg_dir/wiki"
  cp -R "$PROJECT_ROOT/agents/$role/wiki/." "$pkg_dir/wiki/"

  # Agent's raw inputs — only if there's something to ship
  if dir_has_content "$PROJECT_ROOT/agents/$role/raw"; then
    mkdir -p "$pkg_dir/raw"
    cp -R "$PROJECT_ROOT/agents/$role/raw/." "$pkg_dir/raw/"
  fi

  # CEO only: bundle the company wiki (it's the CEO's private wiki per our schema).
  # Rename CLAUDE.md -> README.md to keep the package brand-neutral for Lang.
  if [ "$role" = "ceo" ]; then
    mkdir -p "$pkg_dir/company/wiki"
    cp "$PROJECT_ROOT/company/CLAUDE.md" "$pkg_dir/company/README.md"
    cp -R "$PROJECT_ROOT/company/wiki/." "$pkg_dir/company/wiki/"
    if dir_has_content "$PROJECT_ROOT/company/raw"; then
      mkdir -p "$pkg_dir/company/raw"
      cp -R "$PROJECT_ROOT/company/raw/." "$pkg_dir/company/raw/"
    fi
  fi

  # Rewrite this agent's own paths to match the flat zip layout
  rewrite_paths_in_md_files "$pkg_dir" "$role"

  # Strip Claude-specific references — these zips run on Lang, not Claude Code
  strip_claude_specific "$pkg_dir"

  # Drop in Langfleet config templates (user customizes after import)
  for tmpl in config.json tools.json; do
    if [ -f "$TEMPLATE_DIR/$tmpl" ]; then
      cp "$TEMPLATE_DIR/$tmpl" "$pkg_dir/$tmpl"
    else
      echo "  WARNING: $TEMPLATE_DIR/$tmpl not found — skipping" >&2
    fi
  done

  # Strip macOS noise before zipping
  find "$pkg_dir" -name '.DS_Store' -delete 2>/dev/null || true

  # Zip from inside pkg_dir so archive paths start at the agent root
  (cd "$pkg_dir" && zip -rq "$DIST_DIR/$role.zip" .)

  size=$(du -h "$DIST_DIR/$role.zip" | awk '{print $1}')
  echo "  -> $DIST_DIR/$role.zip ($size)"
done

rm -rf "$STAGING_DIR"

echo ""
echo "Done. Upload these to Langfleet:"
ls -1 "$DIST_DIR" | sed 's/^/  /'
