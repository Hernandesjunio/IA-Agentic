#!/usr/bin/env bash
# Sourced by BATS tests. Do not execute directly.
THIS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
export REPO_ROOT="$(cd "$THIS_DIR/../../.." && pwd)"
export SCRIPTS_DIR="$REPO_ROOT/workflow/scripts"
export FIXTURES_DIR="$THIS_DIR/fixtures"
export PILOT_ROOT="$REPO_ROOT/examples/pilot-target"

assert_fail() {
  [[ "$1" -ne 0 ]]
}

assert_ok() {
  [[ "$1" -eq 0 ]]
}
