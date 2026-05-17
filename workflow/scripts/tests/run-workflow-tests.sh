#!/usr/bin/env bash
# Run workflow script contract tests (BATS + optional Pester).
set -euo pipefail
TESTS_DIR="$(cd "$(dirname "${0}")" && pwd)"
cd "$TESTS_DIR"

run_bats() {
  if command -v bats >/dev/null 2>&1; then
    bats bats/
    return
  fi
  if command -v npx >/dev/null 2>&1; then
    npx -p bats@1.10.0 bats bats/
    return
  fi
  echo "ERROR: install bats (https://github.com/bats-core/bats-core) or Node.js for npx." >&2
  exit 1
}

run_pester() {
  if command -v pwsh >/dev/null 2>&1; then
    pwsh -NoProfile -File "$TESTS_DIR/pester/run.ps1"
    return
  fi
  if command -v powershell.exe >/dev/null 2>&1; then
    powershell.exe -NoProfile -File "$TESTS_DIR/pester/run.ps1"
    return
  fi
  echo "SKIP: pwsh/powershell not found; Pester tests not executed." >&2
}

case "${1:-all}" in
  bats) run_bats ;;
  pester) run_pester ;;
  all)
    run_bats
    run_pester
    ;;
  *)
    echo "usage: $0 [all|bats|pester]" >&2
    exit 2
    ;;
esac
