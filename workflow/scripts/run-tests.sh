#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
cd "$ROOT"
if command -v dotnet >/dev/null 2>&1; then
  dotnet test
else
  echo "WARN: dotnet not found; configure test command" >&2
fi
