#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
EVIDENCE="$ROOT/.github/evidence"
MEMORY="$ROOT/.github/memory"
if [[ ! -d "$EVIDENCE" ]]; then
  echo "Missing .github/evidence/" >&2
  exit 1
fi

fail() {
  echo "ERROR: $1" >&2
  exit 1
}

has_populated_table_row() {
  local file="$1"
  awk -F'|' '
    /^\|/ && $0 !~ /^\|[[:space:]-]+\|/ {
      first=$2
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", first)
      if (first != "" && first !~ /^(Timestamp|Script|Afirmação|Acao|Ação|Responsável|ID)$/) found=1
    }
    END { exit found ? 0 : 1 }
  ' "$file"
}

mapfile -t md_files < <(find "$EVIDENCE" -maxdepth 1 -type f -name "*.md" -size +0c | sort)
[[ "${#md_files[@]}" -gt 0 ]] || fail "No populated evidence markdown files found"

populated_any=false
for file in "${md_files[@]}"; do
  if has_populated_table_row "$file" || grep -Eq '^(pass|fail|status:|blocker_id:|## Evid[eê]ncia|## Conclus[aã]o)' "$file"; then
    populated_any=true
    break
  fi
done
[[ "$populated_any" == true ]] || fail "Evidence files exist but contain no populated evidence rows"

command_report="$EVIDENCE/command-execution-report-template.md"
if [[ -f "$command_report" ]] && has_populated_table_row "$command_report"; then
  awk -F'|' '
    /^\|/ && $0 ~ /Comando/ && $0 ~ /Exit/ {
      for (i=1; i<=NF; i++) {
        col=$i
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", col)
        if (col == "Comando") cmd_col=i
        if (col == "Exit" || col == "Exit code") exit_col=i
      }
      next
    }
    /^\|/ && $0 !~ /^\|[[:space:]-]+\|/ {
      if (!cmd_col || !exit_col) next
      cmd=$cmd_col; exit_code=$exit_col
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", cmd)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", exit_code)
      if (cmd == "Comando" || cmd == "") next
      if (exit_code !~ /^[0-9]+$/) {
        print "Command evidence missing numeric exit code: " $0 > "/dev/stderr"
        bad=1
      }
    }
    END { exit bad ? 1 : 0 }
  ' "$command_report" || exit 1
fi

source_map="$EVIDENCE/source-map-template.md"
if [[ -f "$source_map" ]] && has_populated_table_row "$source_map"; then
  awk -F'|' '
    /^\|/ && $0 ~ /Verificado/ {
      for (i=1; i<=NF; i++) {
        col=$i
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", col)
        if (col == "Afirmação" || col == "Afirmacao" || col == "Arquivo") claim_col=i
        if (col == "Arquivo:linha" || col == "Ref" || col == "Arquivo") ref_col=i
        if (col == "Verificado") verified_col=i
      }
      next
    }
    /^\|/ && $0 !~ /^\|[[:space:]-]+\|/ {
      if (!verified_col) next
      claim=$claim_col; ref=$ref_col; verified=tolower($verified_col)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", claim)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", ref)
      if (claim == "Afirmação" || claim == "Afirmacao" || claim == "Arquivo" || claim == "") next
      if (ref == "" || verified !~ /(sim|yes|true|verificado|pass)/) {
        print "Source-map evidence must include ref and verified status: " $0 > "/dev/stderr"
        bad=1
      }
    }
    END { exit bad ? 1 : 0 }
  ' "$source_map" || exit 1
fi

confidence="$EVIDENCE/confidence-score-template.md"
if [[ -f "$confidence" ]] && has_populated_table_row "$confidence"; then
  awk -F'|' '
    /^\|/ && $0 !~ /^\|[[:space:]-]+\|/ {
      claim=$2; score=$3; base=$4
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", claim)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", score)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", base)
      if (claim == "Afirmação" || claim == "") next
      if (score !~ /^(0(\.[0-9]+)?|1(\.0+)?)$/ || base == "") {
        print "Confidence evidence must include score 0-1 and base evidence: " $0 > "/dev/stderr"
        bad=1
      }
      if (score + 0 < 0.7) low=1
    }
    END {
      if (bad) exit 2
      if (low) exit 3
    }
  ' "$confidence" || {
    code=$?
    [[ "$code" -eq 3 ]] && fail "Confidence score below 0.7 requires user-validation in validation-history.md"
    exit "$code"
  }
fi

if [[ -f "$MEMORY/unresolved-questions.md" ]] && grep -Eiq '\|[^|]+\|[^|]+\|[^|]+\|[^|]*open' "$MEMORY/unresolved-questions.md"; then
  if ! ls "$EVIDENCE"/blocker-declaration*.md >/dev/null 2>&1 && ! grep -Riq 'status:[[:space:]]*open\|BLOCKED' "$EVIDENCE"; then
    echo "WARN: open unresolved questions found without blocker declaration evidence" >&2
  fi
fi

echo "OK: evidence trail has objective minimum content"
