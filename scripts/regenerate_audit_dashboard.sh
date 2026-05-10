#!/usr/bin/env bash
#
# regenerate_audit_dashboard.sh — canonical regeneration entry point for the
# Initiative 4 public audit dashboard.
#
# What it does
#   Runs the bridge's `scripts/audit_dashboard.py` against the audit JSONL
#   records that accumulate in this (agentic-company) repo under
#   `agents/<role>/raw/audit/YYYY-MM-DD.jsonl` and per-month spend at
#   `agents/<role>/raw/audit/spend/YYYY-MM.jsonl`. Writes a single static
#   HTML file to the website repo at `public/audit/index.html` so that
#   Astro's build picks it up at the next `npm run build`.
#
# Why a shell script (not a Python entry point in this repo)
#   The dashboard generator lives in the `agentic-company-bridge` sibling
#   repo and uses Python 3.11+ from that repo's venv. Wrapping the call in
#   a tiny shell script keeps this repo Python-free and gives every caller
#   (a developer's local machine, the website repo's `prebuild` hook, the
#   GitHub Action) a single command to invoke.
#
# Usage
#   bash scripts/regenerate_audit_dashboard.sh \
#       [--start YYYY-MM-DD] [--end YYYY-MM-DD] \
#       [--bridge-root PATH] [--website-root PATH] [--output PATH]
#
#   Defaults:
#     --start         the date 30 days before today (UTC)
#     --end           today (UTC)
#     --bridge-root   ../agentic-company-bridge sibling of repo root
#     --website-root  ../agentic-company-website sibling of repo root
#     --output        $WEBSITE_ROOT/public/audit/index.html
#
# Exit codes
#   0  success (HTML written, even on empty data — graceful empty state)
#   1  bridge repo not found at expected path
#   2  bridge venv not found at expected path
#   3  audit_dashboard.py exited non-zero
#
# Environment overrides (handy for CI)
#   AGENTIC_COMPANY_BRIDGE_ROOT   overrides --bridge-root
#   AGENTIC_COMPANY_WEBSITE_ROOT  overrides --website-root
#   AGENTIC_COMPANY_AUDIT_OUTPUT  overrides --output
#
# Notes
#   - Empty data is fine. `audit_dashboard.py` renders graceful empty-state
#     blocks ("No audit records in range.") when JSONL files are absent or
#     contain no rows.
#   - The dashboard generator reads from this repo's
#     `agents/<role>/raw/audit/` paths only. The companion fanout at
#     `company/raw/audit/YYYY-MM-DD.jsonl` is currently NOT read by the
#     dashboard (additive only — the per-agent files contain the same data).
#     If/when the workspace fanout becomes load-bearing, the dashboard
#     generator gets a follow-up patch.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Defaults
BRIDGE_ROOT_DEFAULT="$(cd "${REPO_ROOT}/.." && pwd)/agentic-company-bridge"
WEBSITE_ROOT_DEFAULT="$(cd "${REPO_ROOT}/.." && pwd)/agentic-company-website"

BRIDGE_ROOT="${AGENTIC_COMPANY_BRIDGE_ROOT:-${BRIDGE_ROOT_DEFAULT}}"
WEBSITE_ROOT="${AGENTIC_COMPANY_WEBSITE_ROOT:-${WEBSITE_ROOT_DEFAULT}}"
OUTPUT="${AGENTIC_COMPANY_AUDIT_OUTPUT:-}"

# Date defaults: trailing-30-day window through today (UTC).
END_DEFAULT="$(date -u +%Y-%m-%d)"
# `date -d` (GNU) and `date -v` (BSD) differ; prefer Python for portability.
START_DEFAULT="$(python3 -c 'import datetime; print((datetime.datetime.now(datetime.timezone.utc).date() - datetime.timedelta(days=30)).isoformat())')"

START="${START_DEFAULT}"
END="${END_DEFAULT}"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --start)        START="$2"; shift 2 ;;
    --end)          END="$2"; shift 2 ;;
    --bridge-root)  BRIDGE_ROOT="$2"; shift 2 ;;
    --website-root) WEBSITE_ROOT="$2"; shift 2 ;;
    --output)       OUTPUT="$2"; shift 2 ;;
    -h|--help)
      sed -n '1,/^set -euo/p' "$0" | sed -n '/^#/p' | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "unknown arg: $1" >&2
      exit 64
      ;;
  esac
done

if [[ ! -d "${BRIDGE_ROOT}" ]]; then
  echo "bridge repo not found at: ${BRIDGE_ROOT}" >&2
  echo "set --bridge-root or AGENTIC_COMPANY_BRIDGE_ROOT" >&2
  exit 1
fi

BRIDGE_VENV_PYTHON="${BRIDGE_ROOT}/.venv/bin/python"
DASHBOARD_SCRIPT="${BRIDGE_ROOT}/scripts/audit_dashboard.py"

if [[ ! -x "${BRIDGE_VENV_PYTHON}" ]]; then
  echo "bridge venv python not found at: ${BRIDGE_VENV_PYTHON}" >&2
  echo "create the bridge venv first: cd ${BRIDGE_ROOT} && python3.11 -m venv .venv && .venv/bin/pip install -e ." >&2
  exit 2
fi

if [[ ! -f "${DASHBOARD_SCRIPT}" ]]; then
  echo "dashboard script not found at: ${DASHBOARD_SCRIPT}" >&2
  exit 2
fi

# Output path defaults to the website repo's public/audit/index.html.
if [[ -z "${OUTPUT}" ]]; then
  OUTPUT="${WEBSITE_ROOT}/public/audit/index.html"
fi

mkdir -p "$(dirname "${OUTPUT}")"

echo "regenerating audit dashboard"
echo "  repo-root:    ${REPO_ROOT}"
echo "  bridge-root:  ${BRIDGE_ROOT}"
echo "  website-root: ${WEBSITE_ROOT}"
echo "  range:        ${START} .. ${END}"
echo "  output:       ${OUTPUT}"

# audit_dashboard.py default --repo-root walks two parents from itself, which
# resolves to `agentic-company-bridge/..` — i.e. the parent of the bridge repo.
# We pass --repo-root explicitly so the dashboard reads from THIS repo's
# audit JSONL paths, regardless of where the bridge repo lives.
"${BRIDGE_VENV_PYTHON}" "${DASHBOARD_SCRIPT}" \
  --repo-root "${REPO_ROOT}" \
  --start "${START}" \
  --end "${END}" \
  --output "${OUTPUT}"

echo "done."
