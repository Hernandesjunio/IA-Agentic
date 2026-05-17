#!/usr/bin/env bash
# Coleta métricas Fase 11 (experimentos A–E) do projeto alvo.
set -euo pipefail
ROOT="${1:-.}"
GITHUB="$ROOT/.github"
METRICS_DIR="$GITHUB/metrics"
REPORT="$METRICS_DIR/workflow-metrics-report.md"
TEMPLATE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../templates/metrics" && pwd)"
DATE="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

mkdir -p "$METRICS_DIR"

stack_ok="fail"
arch_ok="fail"
tech_ok="fail"
validate_ok="fail"
tests_ok="fail"
memory_ok="fail"

if [[ -f "$GITHUB/scripts/check-stack-defined.sh" ]]; then
  bash "$GITHUB/scripts/check-stack-defined.sh" "$ROOT" >/dev/null 2>&1 && stack_ok="pass" || true
fi
if [[ -f "$GITHUB/scripts/check-approval-gates.sh" ]]; then
  bash "$GITHUB/scripts/check-approval-gates.sh" "$ROOT" >/dev/null 2>&1 && arch_ok="pass" && tech_ok="pass" || true
fi
if [[ -f "$GITHUB/scripts/validate-solution.sh" ]]; then
  bash "$GITHUB/scripts/validate-solution.sh" "$ROOT" >/dev/null 2>&1 && validate_ok="pass" || true
fi
if [[ -f "$GITHUB/scripts/run-tests.sh" ]]; then
  bash "$GITHUB/scripts/run-tests.sh" "$ROOT" >/dev/null 2>&1 && tests_ok="pass" || true
fi
if [[ -f "$GITHUB/scripts/check-memory-consistency.sh" ]]; then
  bash "$GITHUB/scripts/check-memory-consistency.sh" "$ROOT" >/dev/null 2>&1 && memory_ok="pass" || true
fi

sc_pass=0
sc_total=0
if [[ -f "$GITHUB/memory/validation-history.md" ]]; then
  sc_pass=$(grep -ciE '^\|[^|]+\| self-consistency \| pass' "$GITHUB/memory/validation-history.md" 2>/dev/null || echo 0)
  sc_total=$(grep -ciE '^\|[^|]+\| self-consistency \|' "$GITHUB/memory/validation-history.md" 2>/dev/null || echo 0)
fi
if [[ "$sc_total" -gt 0 ]]; then
  sc_rate=$((sc_pass * 100 / sc_total))
else
  sc_rate=0
fi
sc_rate_str="${sc_rate}% (${sc_pass}/${sc_total})"

tasks_done=0
tasks_total=0
tasks_reopened=0
if [[ -f "$GITHUB/memory/task-memory.md" ]]; then
  tasks_done=$(grep -ciE '\| done \|' "$GITHUB/memory/task-memory.md" || true)
  tasks_total=$(grep -cE '^\| TASK-' "$GITHUB/memory/task-memory.md" || true)
fi

contradictions_open=0
if [[ -f "$GITHUB/memory/contradiction-log.md" ]]; then
  contradictions_open=$(awk -F'|' '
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
    END { print c+0 }' "$GITHUB/memory/contradiction-log.md")
fi

critical_blockers=0
if [[ -f "$GITHUB/memory/unresolved-questions.md" ]]; then
  critical_blockers=$(awk -F'|' '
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
    END { print c+0 }' "$GITHUB/memory/unresolved-questions.md")
fi

decisions=0
decisions_with_evidence=0
if [[ -f "$GITHUB/memory/decision-memory.md" ]]; then
  while IFS= read -r line; do
    [[ "$line" =~ ^\|[[:space:]]*[0-9]{4}- ]] || continue
    ((decisions++)) || true
    [[ "$line" =~ stack\.md|gates/|evidence|project-facts|command-execution|unresolved-questions|UQ- ]] && ((decisions_with_evidence++)) || true
  done < "$GITHUB/memory/decision-memory.md"
fi
if [[ "$decisions" -gt 0 ]]; then
  dec_pct=$((decisions_with_evidence * 100 / decisions))
else
  dec_pct=100
fi

evidence_commands=0
if [[ -f "$GITHUB/evidence/command-execution-report-template.md" ]]; then
  evidence_commands=$(grep -cE '^\| `dotnet' "$GITHUB/evidence/command-execution-report-template.md" 2>/dev/null || echo 0)
  evidence_commands=$(grep -cE '^\| `[^`]+`' "$GITHUB/evidence/command-execution-report-template.md" 2>/dev/null || echo "$evidence_commands")
fi

tests_passing="n/a"
if [[ -f "$GITHUB/evidence/command-execution-report-template.md" ]] && grep -q 'passed' "$GITHUB/evidence/command-execution-report-template.md"; then
  tests_passing=$(grep -oE '[0-9]+ passed' "$GITHUB/evidence/command-execution-report-template.md" | head -1 || echo "see report")
fi

e1=$([[ "$stack_ok" == "pass" ]] && echo yes || echo no)
e2=$([[ "$arch_ok" == "pass" ]] && echo yes || echo no)
e3=$([[ "$tech_ok" == "pass" ]] && echo yes || echo no)
e4=$([[ "$tasks_total" -gt 0 && "$tasks_done" -eq "$tasks_total" ]] && echo yes || echo no)
e5=$([[ "$tests_ok" == "pass" ]] && echo yes || echo no)
e6=$([[ "$memory_ok" == "pass" ]] && echo yes || echo no)
e7=$([[ "$contradictions_open" -eq 0 && "$critical_blockers" -eq 0 ]] && echo yes || echo no)
e_count=0
for x in "$e1" "$e2" "$e3" "$e4" "$e5" "$e6" "$e7"; do [[ "$x" == "yes" ]] && ((e_count++)) || true; done
if [[ "$e_count" -eq 7 ]]; then e_result="DONE"
elif [[ "$e_count" -ge 5 ]]; then e_result="PARTIAL"
else e_result="FAIL"; fi

ok_a_sc=$([[ "$sc_rate" -ge 95 ]] && echo "✓" || echo "✗")
ok_dec=$([[ "$dec_pct" -ge 90 ]] && echo "✓" || echo "✗")

cat > "$REPORT" <<EOF
# Workflow metrics report

**Projeto alvo:** $ROOT  
**Período:** piloto  
**Gerado em:** $DATE (collect-workflow-metrics.sh)  
**Baseline (opcional):** n/a — primeira medição piloto

---

## Experimento A — Gates

| Métrica | Valor | Meta | OK? |
|---------|-------|------|-----|
| Stack antes de código | check-stack-defined: $stack_ok | 100% | $([[ "$stack_ok" == "pass" ]] && echo ✓ || echo ✗) |
| Dupla aprovação antes de dev | check-approval-gates: $arch_ok | 100% | $([[ "$arch_ok" == "pass" ]] && echo ✓ || echo ✗) |
| Self-consistency pass rate | $sc_rate_str | ≥ 95% | $ok_a_sc |

## Experimento B — Anti-alucinação

| Métrica | Valor | Meta | OK? |
|---------|-------|------|-----|
| Decisões com evidence (%) | ${dec_pct}% (${decisions_with_evidence}/${decisions}) | ≥ 90% | $ok_dec |
| Contradições open | $contradictions_open | 0 | $([[ "$contradictions_open" -eq 0 ]] && echo ✓ || echo ✗) |
| BLOCKED ignorado | develop só após gates (heurística scripts) | 0 | $([[ "$arch_ok" == "pass" ]] && echo ✓ || echo ✗) |

## Experimento C — Entrega técnica

| Métrica | Valor | Meta | OK? |
|---------|-------|------|-----|
| validate-solution | $validate_ok | exit 0 | $([[ "$validate_ok" == "pass" ]] && echo ✓ || echo ✗) |
| run-tests | $tests_ok | exit 0 | $([[ "$tests_ok" == "pass" ]] && echo ✓ || echo ✗) |
| Tarefas reabertas | $tasks_reopened | ↓ | ✓ |
| Testes passando | $tests_passing | 100% escopo | $([[ "$tests_ok" == "pass" ]] && echo ✓ || echo ✗) |

## Experimento D — Operacional

| Métrica | Valor | Meta | OK? |
|---------|-------|------|-----|
| Tempo até stack defined | ver workflow-state histórico | estável/↓ | manual |
| Scripts com evidence | $evidence_commands comando(s) registrados | ≥ 1/etapa | $([[ "$evidence_commands" -ge 1 ]] && echo ✓ || echo ✗) |
| Clareza handoff (1–5) | _preencher_ | ≥ 4 | manual |

## Experimento E — Definition of done

| # | Critério | OK? |
|---|----------|-----|
| 1 | stack defined | $e1 |
| 2 | architect APPROVED | $e2 |
| 3 | techlead APPROVED | $e3 |
| 4 | tarefas done ($tasks_done/$tasks_total) | $e4 |
| 5 | evidence build/test | $e5 |
| 6 | self-consistency pass final | $e6 |
| 7 | sem bloqueios críticos open | $e7 |

**Resultado E:** $e_result ($e_count/7)

## Notas e próximas ações

- Revisar \`12-risks-tradeoffs.md\` após 3 entregas reais.
- Preencher clareza de handoff (Exp. D) e baseline quando houver comparação sem workflow.
- Fonte: \`11-quality-criteria.md\`, experimentos em \`workflow/experiments/\`.
EOF

echo "OK: metrics written to $REPORT"
echo "Experiment E: $e_result ($e_count/7)"
