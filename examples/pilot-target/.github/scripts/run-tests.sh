#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
cd "$ROOT"
if command -v dotnet >/dev/null 2>&1; then
  if [[ -f "$ROOT/src/PilotCustomers.slnx" ]]; then
    dotnet test "$ROOT/src/PilotCustomers.slnx" --verbosity minimal
  else
    dotnet test
  fi
else
  echo "WARN: dotnet not found; configure test command" >&2
fi
