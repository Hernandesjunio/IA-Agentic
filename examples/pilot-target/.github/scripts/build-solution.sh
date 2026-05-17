#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
ALLOW_SKIP="${ALLOW_VALIDATION_SKIP:-false}"
cd "$ROOT"

if [[ -n "${VALIDATION_BUILD_COMMAND:-}" ]]; then
  bash -lc "$VALIDATION_BUILD_COMMAND"
  exit $?
fi

stack_file=".github/stack.md"
requires_dotnet=false
if [[ -f "$stack_file" ]] && grep -Eiq 'dotnet|\.NET|C#|ASP\.NET' "$stack_file"; then
  requires_dotnet=true
fi

find_first() {
  local pattern="$1"
  shopt -s nullglob 2>/dev/null || true
  local matches=( $pattern )
  shopt -u nullglob 2>/dev/null || true
  if [[ ${#matches[@]} -gt 0 ]]; then
    printf '%s\n' "${matches[0]}"
    return 0
  fi
  return 1
}

if command -v dotnet >/dev/null 2>&1; then
  target=""
  for pattern in "*.sln" "*.slnx" "src/*.sln" "src/*.slnx"; do
    if target="$(find_first "$pattern")"; then
      break
    fi
  done

  if [[ -n "$target" ]]; then
    dotnet build "$target"
    exit $?
  fi

  echo "ERROR: dotnet found, but no solution was found for build validation" >&2
  exit 1
fi

if [[ "$ALLOW_SKIP" == "true" ]]; then
  echo "SKIP: build toolchain unavailable; skip explicitly allowed by ALLOW_VALIDATION_SKIP=true" >&2
  exit 0
fi

if [[ "$requires_dotnet" == true ]]; then
  echo "ERROR: dotnet CLI not found for .NET stack" >&2
else
  echo "ERROR: configure VALIDATION_BUILD_COMMAND for this stack or set ALLOW_VALIDATION_SKIP=true with evidence" >&2
fi
exit 1
