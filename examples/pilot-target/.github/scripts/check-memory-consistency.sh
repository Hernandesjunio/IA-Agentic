#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
HISTORY="$ROOT/.github/memory/validation-history.md"
if [[ ! -f "$HISTORY" ]]; then
  echo "Missing validation-history.md" >&2
  exit 1
fi
if grep -qE 'consistency-check:[[:space:]]*pass' "$HISTORY"; then
  echo "OK: consistency-check pass"
  exit 0
fi
echo "No passing consistency-check" >&2
exit 1
