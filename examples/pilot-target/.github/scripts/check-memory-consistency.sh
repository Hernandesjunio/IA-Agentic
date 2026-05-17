#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
MEMORY="$ROOT/.github/memory"
HISTORY="$MEMORY/validation-history.md"
UNRESOLVED="$MEMORY/unresolved-questions.md"
CONTRADICTIONS="$MEMORY/contradiction-log.md"
if [[ ! -f "$HISTORY" ]]; then
  echo "Missing validation-history.md" >&2
  exit 1
fi

last_result="$(
  awk -F'|' '
    function trim(s) { gsub(/^[ \t]+|[ \t]+$/, "", s); return s }
    /^\|/ {
      if ($0 ~ /^\|[[:space:]-]+\|/) next
      tipo=tolower(trim($3))
      resultado=tolower(trim($4))
      if (tipo == "self-consistency") last=resultado
    }
    END { print last }
  ' "$HISTORY"
)"

if [[ -z "$last_result" ]]; then
  echo "No self-consistency entry found in validation-history.md" >&2
  exit 1
fi

if [[ "$last_result" != "pass" ]]; then
  echo "Last self-consistency is not pass: $last_result" >&2
  exit 1
fi

open_blockers=0
if [[ -f "$UNRESOLVED" ]]; then
  open_blockers="$(
    awk -F'|' '
      function trim(s) { gsub(/^[ \t]+|[ \t]+$/, "", s); return s }
      /^\|/ {
        if ($0 ~ /^\|[[:space:]-]+\|/) next
        id=trim($2)
        if (id == "" || tolower(id) == "id") next
        status=tolower(trim($5))
        line=tolower($0)
        if (status ~ /open/ && line !~ /não bloqueia|nao bloqueia|non-blocking|opcional|fase posterior/) c++
      }
      END { print c+0 }
    ' "$UNRESOLVED"
  )"
fi

if [[ "$open_blockers" -gt 0 ]]; then
  echo "Open blocking unresolved questions: $open_blockers" >&2
  exit 1
fi

open_contradictions=0
if [[ -f "$CONTRADICTIONS" ]]; then
  open_contradictions="$(
    awk -F'|' '
      function trim(s) { gsub(/^[ \t]+|[ \t]+$/, "", s); return s }
      /^\|/ {
        if ($0 ~ /^\|[[:space:]-]+\|/) next
        id=trim($2)
        if (id == "" || tolower(id) == "id") next
        line=tolower($0)
        if (line ~ /\|[[:space:]]*open[[:space:]]*\|?/) c++
      }
      END { print c+0 }
    ' "$CONTRADICTIONS"
  )"
fi

if [[ "$open_contradictions" -gt 0 ]]; then
  echo "Open contradictions found: $open_contradictions" >&2
  exit 1
fi

echo "OK: latest self-consistency pass; no blocking memory issues"
exit 0
