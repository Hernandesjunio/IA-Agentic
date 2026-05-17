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
  set +e
  open_blockers="$(
    awk -F'|' '
      function trim(s) { gsub(/^[ \t]+|[ \t]+$/, "", s); return s }
      function lower(s) { return tolower(s) }
      BEGIN { status_col=0; impacto_col=0; c=0; inv=0 }
      /^\|/ && lower($0) ~ /status/ && lower($0) ~ /impacto/ {
        for (i=1; i<=NF; i++) {
          cell=lower(trim($i))
          if (cell == "status") status_col=i
          if (cell == "impacto") impacto_col=i
        }
        next
      }
      /^\|/ {
        if (!status_col || !impacto_col) next
        if ($0 ~ /^\|[[:space:]-]+\|/) next
        id=trim($2)
        if (id == "" || lower(id) == "id") next
        st=lower(trim($(status_col)))
        im=lower(trim($(impacto_col)))
        if (st !~ /open/) next
        if (im == "") {
          print "Open row with empty Impacto (ID " id ")" > "/dev/stderr"
          inv=1
          next
        }
        nb=(im ~ /não bloqueante|nao bloqueante|non-blocking|não-bloqueante|opcional|fase posterior/)
        bl=(im ~ /bloqueante/ && !nb)
        if (nb) next
        if (bl) { c++; next }
        print "Unknown Impacto for open row (ID " id "): " im > "/dev/stderr"
        inv=1
      }
      END {
        if (status_col == 0 || impacto_col == 0) {
          print "unresolved-questions.md must define Status and Impacto columns in header" > "/dev/stderr"
          exit 2
        }
        if (inv) exit 2
        print c+0
      }
    ' "$UNRESOLVED"
  )"
  _uq_ec=$?
  set -e
  if [[ "$_uq_ec" -eq 2 ]]; then exit 2; fi
  if [[ "$_uq_ec" -ne 0 ]]; then exit 1; fi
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
      function lower(s) { return tolower(s) }
      BEGIN { res_col=0; c=0 }
      /^\|/ && lower($0) ~ /\|[[:space:]]*id[[:space:]]*\|/ && lower($0) ~ /fontes em conflito|fontes/ {
        res_col=0
        for (i=1; i<=NF; i++) {
          cell=lower(trim($i))
          if (cell == "resolução" || cell == "resolucao") res_col=i
          else if (cell ~ /^status[[:space:]]*\/[[:space:]]*resolu/) res_col=i
        }
        next
      }
      /^\|/ {
        if (!res_col) next
        if ($0 ~ /^\|[[:space:]-]+\|/) next
        id=trim($2)
        if (id == "" || lower(id) == "id") next
        val=lower(trim($(res_col)))
        if (val == "") next
        if (val ~ /^(open|pendente|em aberto)$/ || val ~ /^pendente|^open([^a-z]|$)/)
          c++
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
