#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
EVIDENCE="$ROOT/.github/evidence"
if [[ ! -d "$EVIDENCE" ]]; then
  echo "Missing .github/evidence/" >&2
  exit 1
fi
echo "OK: evidence directory exists"
