#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

"$DIR/check-memory-consistency.sh" "$ROOT"

STATE="$ROOT/.github/workflow-state.md"
if [[ ! -f "$STATE" ]]; then
  echo "ERROR: missing $STATE (required for handoff consistency)" >&2
  exit 1
fi

if ! grep -qE '^last_self_consistency_result:[[:space:]]*pass[[:space:]]*$' "$STATE"; then
  echo "ERROR: workflow-state last_self_consistency_result is not pass" >&2
  exit 1
fi

echo "OK: handoff consistency passed"
exit 0
