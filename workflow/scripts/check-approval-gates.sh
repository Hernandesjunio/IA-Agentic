#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
check_gate() {
  local file="$1"
  local path="$ROOT/.github/gates/$file"
  if [[ ! -f "$path" ]]; then
    echo "Missing $path" >&2
    return 1
  fi
  if grep -qE '^status:[[:space:]]*APPROVED[[:space:]]*$' "$path"; then
    return 0
  fi
  echo "Gate $file is not APPROVED" >&2
  return 1
}
check_gate "architect-approval.md"
check_gate "techlead-approval.md"
echo "OK: architect and techlead gates APPROVED"
