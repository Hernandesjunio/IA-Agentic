#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
cd "$ROOT"
if command -v dotnet >/dev/null 2>&1; then
  dotnet format --verify-no-changes
else
  echo "SKIP: dotnet format not available"
fi
