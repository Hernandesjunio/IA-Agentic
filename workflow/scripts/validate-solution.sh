#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
"$DIR/check-stack-defined.sh" "$ROOT"
"$DIR/check-approval-gates.sh" "$ROOT"
"$DIR/check-memory-consistency.sh" "$ROOT"
"$DIR/check-evidence-trail.sh" "$ROOT"
"$DIR/build-solution.sh" "$ROOT"
"$DIR/run-tests.sh" "$ROOT"
"$DIR/check-format.sh" "$ROOT"
echo "OK: validate-solution passed"
exit 0
