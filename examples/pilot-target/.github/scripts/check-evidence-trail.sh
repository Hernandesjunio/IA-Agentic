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
history="$MEMORY/validation-history.md"
[[ -f "$history" ]] || history="/dev/null"
if [[ -f "$confidence" ]] && has_populated_table_row "$confidence"; then
  awk -v histfile="$history" -F'|' '
    function trim(s) { gsub(/^[ \t]+|[ \t]+$/, "", s); return s }
    function lower(s) { return tolower(s) }
    function load_hist(    line,l) {
      while ((getline line < histfile) > 0) {
        l=lower(line)
        if (line ~ /^\|/ && line !~ /^\|[[:space:]-]+\|/ && l ~ /user-validation/ && l ~ /\|[[:space:]]*pass[[:space:]]*\|/)
          ok[++nok]=line
      }
      close(histfile)
    }
    function ref_ok(ref,   i) {
      if (ref == "") return 0
      for (i=1; i<=nok; i++) if (index(ok[i], ref) > 0) return 1
      return 0
    }
    BEGIN { load_hist() }
    /^\|/ && lower($0) ~ /afirma/ && lower($0) ~ /score/ {
      af=sc=ba=vr=0
      for (i=2; i<=NF; i++) {
        c=lower(trim($i))
        if (c ~ /^afirma/) af=i
        if (c ~ /^score/) sc=i
        if (c ~ /^base/) ba=i
        if (c ~ /validation ref/) vr=i
      }
      next
    }
    /^\|/ && $0 !~ /^\|[[:space:]-]+\|/ {
      if (!af || !sc || !ba) next
      claim=trim($(af)); score=trim($(sc)); base=trim($(ba))
      vref=vr ? trim($(vr)) : ""
      if (claim == "" || lower(claim) ~ /^afirma/) next
      if (score !~ /^(0(\.[0-9]+)?|1(\.0+)?)$/ || base == "") {
        print "Confidence evidence must include score 0-1 and base evidence: " $0 > "/dev/stderr"
        bad=1
        next
      }
      s=score + 0
      if (s < 0.7) {
        if (!vr) {
          print "Confidence score below 0.7 requires a Validation ref column in the confidence table" > "/dev/stderr"
          bad=1
          next
        }
        if (vref == "") {
          print "Confidence score below 0.7 requires Validation ref (timestamp or id from user-validation | pass) for claim: " claim > "/dev/stderr"
          bad=1
          next
        }
        if (!ref_ok(vref)) {
          print "Validation ref \"" vref "\" does not match a user-validation | pass row for claim: " claim > "/dev/stderr"
          bad=1
        }
      }
    }
    END { exit bad ? 1 : 0 }
  ' "$confidence" || exit 1
fi

if [[ -f "$MEMORY/unresolved-questions.md" ]] && grep -Eiq '\|[^|]+\|[^|]+\|[^|]+\|[^|]*open' "$MEMORY/unresolved-questions.md"; then
  if ! ls "$EVIDENCE"/blocker-declaration*.md >/dev/null 2>&1 && ! grep -Riq 'status:[[:space:]]*open\|BLOCKED' "$EVIDENCE"; then
    echo "WARN: open unresolved questions found without blocker declaration evidence" >&2
  fi
fi

echo "OK: evidence trail has objective minimum content"
