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

trail="$EVIDENCE/evidence-trail-template.md"
if [[ -f "$trail" ]] && has_populated_table_row "$trail"; then
  trail_rc=0
  awk -F'|' '
    function trim(s) { gsub(/^[ \t]+|[ \t]+$/, "", s); return s }
    function lower(s) { return tolower(s) }
    BEGIN { ts=ac=re=rf=0; bad=0; data_rows=0 }
    /^\|/ && lower($0) ~ /timestamp/ && (lower($0) ~ /ação|acao/) && lower($0) ~ /resultado/ && lower($0) ~ /ref/ {
      ts=ac=re=rf=0
      for (i=1; i<=NF; i++) {
        c=lower(trim($i))
        if (c == "timestamp") ts=i
        if (c == "ação" || c == "acao") ac=i
        if (c == "resultado") re=i
        if (c == "ref") rf=i
      }
      next
    }
    /^\|/ && $0 !~ /^\|[[:space:]-]+\|/ {
      if (!(ts && ac && re && rf)) next
      t=trim($(ts)); a=trim($(ac)); rs=trim($(re)); rfv=trim($(rf))
      if (t == "" || lower(t) == "timestamp") next
      if (a == "" || lower(a) ~ /^(ação|acao)$/) next
      if (rs == "" || lower(rs) == "resultado") next
      data_rows++
      if (rfv == "" || lower(rfv) == "ref") {
        print "Evidence trail rows require non-empty Ref: " $0 > "/dev/stderr"
        bad=1
      }
    }
    END {
      if (bad) exit 1
      if (data_rows && !(ts && ac && re && rf)) {
        print "evidence-trail-template.md has data-like rows but header missing Timestamp/Ação/Resultado/Ref" > "/dev/stderr"
        exit 2
      }
      exit 0
    }
  ' "$trail" || trail_rc=$?
  [[ "$trail_rc" -eq 0 ]] || exit "$trail_rc"
fi

WORKFLOW_STATE="$ROOT/.github/workflow-state.md"
valrep="$EVIDENCE/validation-report-template.md"
if [[ -f "$WORKFLOW_STATE" ]] && grep -Eiq '^[[:space:]]*phase:[[:space:]]*review[[:space:]]*$' "$WORKFLOW_STATE"; then
  [[ -f "$valrep" ]] || fail "validation-report-template.md expected when workflow-state phase is review"
  if has_populated_table_row "$valrep"; then
    awk -F'|' '
      function trim(s) { gsub(/^[ \t]+|[ \t]+$/, "", s); return s }
      function lower(s) { return tolower(s) }
      /^##[[:space:]]+/ {
        ll=lower($0)
        if (ll ~ /^##[[:space:]]+scripts/) in_scripts=1
        else in_scripts=0
        scr=ex=0
        next
      }
      in_scripts && /^\|/ && lower($0) ~ /script/ && lower($0) ~ /exit/ {
        scr=ex=0
        for (i=1; i<=NF; i++) {
          col=trim($i); l=lower(col)
          if (l ~ /^script$/) scr=i
          if (l ~ /exit/) ex=i
        }
        next
      }
      in_scripts && /^\|/ && $0 !~ /^\|[[:space:]-]+\|/ {
        if (!(scr && ex)) next
        scell=trim($(scr)); ec=trim($(ex))
        if (scell == "" || lower(scell) ~ /^script$/) next
        if (ec !~ /^[0-9]+$/) {
          print "Validation report scripts table requires numeric Exit code when Script is filled: " $0 > "/dev/stderr"
          exit 2
        }
      }
      END {}
    ' "$valrep" || exit 1
    awk '
      BEGIN { amb=gpass=gfail=in_sec=0 }
      /^##[[:space:]]+/ && tolower($0) ~ /^##[[:space:]]+conclus/ { in_sec=1; next }
      in_sec && /^##[[:space:]]+/ { in_sec=0; next }
      in_sec && /^[[:space:]]*pass[[:space:]]*$/ { gpass=1 }
      in_sec && /^[[:space:]]*fail[[:space:]]*$/ { gfail=1 }
      in_sec && /^[[:space:]]*pass[[:space:]]*\|[[:space:]]*fail[[:space:]]*$/ { amb=1 }
      END {
        if (amb) exit 3
        if (gpass || gfail) exit 0
        exit 4
      }
    ' "$valrep"
    awk_rc=$?
    if [[ "$awk_rc" == "4" ]] || [[ "$awk_rc" == "3" ]]; then
      fail "validation-report Conclusão must be explicit pass or fail (not only the model marker pass | fail)"
    fi
  else
    fail "validation-report-template.md must contain populated script rows when phase is review"
  fi
fi

blocking_unresolved="0"
if [[ -f "$MEMORY/unresolved-questions.md" ]]; then
  blocking_unresolved="$(awk -F'|' '
    function trim(s) { gsub(/^[ \t]+|[ \t]+$/, "", s); return s }
    function lower(s) { return tolower(s) }
    BEGIN { status_col=0; impacto_col=0; c=0 }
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
      if (im == "") next
      nb=(im ~ /não bloqueante|nao bloqueante|non-blocking|não-bloqueante|opcional|fase posterior/)
      bl=(im ~ /bloqueante/ && !nb)
      if (bl) c++
    }
    END { print c+0 }
  ' "$MEMORY/unresolved-questions.md")"
fi
if [[ -f "$MEMORY/unresolved-questions.md" ]] && [[ "${blocking_unresolved:-0}" -gt 0 ]]; then
  if ! ls "$EVIDENCE"/blocker-declaration*.md >/dev/null 2>&1 && ! grep -Riq 'status:[[:space:]]*open\|BLOCKED' "$EVIDENCE"; then
    echo "WARN: open blocking unresolved questions found without blocker declaration evidence" >&2
  fi
fi

echo "OK: evidence trail has objective minimum content"
