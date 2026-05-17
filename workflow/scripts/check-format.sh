#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
ALLOW_SKIP="${ALLOW_VALIDATION_SKIP:-false}"
cd "$ROOT"

if [[ -n "${VALIDATION_FORMAT_COMMAND:-}" ]]; then
  bash -lc "$VALIDATION_FORMAT_COMMAND"
  exit $?
fi

stack_file=".github/stack.md"
requires_dotnet=false
if [[ -f "$stack_file" ]] && grep -Eiq 'dotnet|\.NET|C#|ASP\.NET' "$stack_file"; then
  requires_dotnet=true
fi

if command -v dotnet >/dev/null 2>&1; then
  target=""
  for pattern in "*.sln" "*.slnx" "src/*.sln" "src/*.slnx"; do
    matches=( $pattern )
    if [[ -e "${matches[0]}" ]]; then
      target="${matches[0]}"
      break
    fi
  done
  if [[ -n "$target" ]]; then
    dotnet format "$target" --verify-no-changes
    exit $?
  fi
  echo "ERROR: dotnet found, but no solution was found for format validation" >&2
  exit 1
fi

if [[ "$ALLOW_SKIP" == "true" ]]; then
  echo "SKIP: format toolchain unavailable; skip explicitly allowed by ALLOW_VALIDATION_SKIP=true" >&2
  exit 0
fi

if [[ "$requires_dotnet" == true ]]; then
  echo "ERROR: dotnet CLI not found for .NET format validation" >&2
else
  echo "ERROR: configure VALIDATION_FORMAT_COMMAND for this stack or set ALLOW_VALIDATION_SKIP=true with evidence" >&2
fi
exit 1
