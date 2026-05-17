#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
STACK="$ROOT/.github/stack.md"
if [[ ! -f "$STACK" ]]; then
  echo "Missing .github/stack.md" >&2
  exit 1
fi
if grep -qE '^status:[[:space:]]*defined[[:space:]]*$' "$STACK"; then
  echo "OK: stack status is defined"
  exit 0
fi
echo "stack.md status is not 'defined'" >&2
exit 1
