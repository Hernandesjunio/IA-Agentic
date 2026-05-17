#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"
BMAD_DIR="$ROOT/.github/bmad"

required_files=(
  "business-brief-template.md"
  "model-analysis-template.md"
  "architecture-plan-template.md"
  "decision-log-template.md"
  "execution-plan-template.md"
)

fail() {
  echo "ERROR: $1" >&2
  exit 1
}

require_file() {
  local path="$1"
  [[ -f "$path" ]] || fail "missing $path"
}

has_section_content() {
  local file="$1"
  local header="$2"
  awk -v header="$header" '
    BEGIN { in_section=0; found=0 }
    $0 ~ ("^##[[:space:]]+" header "[[:space:]]*$") { in_section=1; found=0; next }
    in_section && $0 ~ "^##[[:space:]]+" { exit(found ? 0 : 1) }
    in_section {
      line=$0
      gsub(/[[:space:]]+/, "", line)
      if (line != "") { found=1 }
    }
    END {
      if (in_section) { exit(found ? 0 : 1) }
      exit 1
    }
  ' "$file"
}

require_section_filled() {
  local path="$1"
  local header="$2"
  if ! has_section_content "$path" "$header"; then
    fail "BMAD incompleto: seção '$header' vazia em $path"
  fi
}

require_decision_row() {
  local path="$1"
  # Exige ao menos uma linha de tabela (não header/separador) com conteúdo não-vazio em algum campo.
  if ! grep -vE '^\|\s*Data\s*\|' "$path" | grep -vE '^\|\s*-{2,}\s*\|' | grep -qE '^\|.*[^|[:space:]].*\|'; then
    fail "BMAD incompleto: decision log sem decisões preenchidas em $path"
  fi
}

require_execution_plan_minimum() {
  local path="$1"
  require_section_filled "$path" "Escopo técnico"

  # Complexidade: exige Nota e Técnica preenchidas.
  grep -qE '^\|\s*Nota\s*\|\s*[^[:space:]\|]' "$path" || fail "BMAD incompleto: 'Nota' vazia em $path"
  grep -qE '^\|\s*Técnica\s*\|\s*[^[:space:]\|]' "$path" || fail "BMAD incompleto: 'Técnica' vazia em $path"

  # Tarefas atômicas: ao menos 1 linha de tarefa (não header/separador) com ID preenchido.
  if ! grep -vE '^\|\s*ID\s*\|' "$path" | grep -vE '^\|\s*-{2,}\s*\|' | grep -qE '^\|\s*[^|[:space:]][^|]*\|'; then
    fail "BMAD incompleto: nenhuma tarefa atômica preenchida em $path"
  fi
}

for f in "${required_files[@]}"; do
  require_file "$BMAD_DIR/$f"
done

require_section_filled "$BMAD_DIR/business-brief-template.md" "Problema"
require_section_filled "$BMAD_DIR/business-brief-template.md" "Objetivo de negócio"
require_section_filled "$BMAD_DIR/business-brief-template.md" "Stakeholders"
require_section_filled "$BMAD_DIR/business-brief-template.md" "Critérios de aceite"
require_section_filled "$BMAD_DIR/business-brief-template.md" "Fora de escopo"
require_section_filled "$BMAD_DIR/business-brief-template.md" "Riscos de negócio"

require_section_filled "$BMAD_DIR/model-analysis-template.md" "Entidades"
require_section_filled "$BMAD_DIR/model-analysis-template.md" "Relacionamentos"
require_section_filled "$BMAD_DIR/model-analysis-template.md" "Regras de domínio"
require_section_filled "$BMAD_DIR/model-analysis-template.md" "Eventos"
require_section_filled "$BMAD_DIR/model-analysis-template.md" "Questões em aberto"

require_section_filled "$BMAD_DIR/architecture-plan-template.md" "Contexto"
require_section_filled "$BMAD_DIR/architecture-plan-template.md" "Componentes"
require_section_filled "$BMAD_DIR/architecture-plan-template.md" "Camadas e boundaries"
require_section_filled "$BMAD_DIR/architecture-plan-template.md" "Integrações"
require_section_filled "$BMAD_DIR/architecture-plan-template.md" "Segurança"
require_section_filled "$BMAD_DIR/architecture-plan-template.md" "Resiliência"
require_section_filled "$BMAD_DIR/architecture-plan-template.md" "ADRs propostos"
require_section_filled "$BMAD_DIR/architecture-plan-template.md" "Riscos arquiteturais"

require_decision_row "$BMAD_DIR/decision-log-template.md"
require_execution_plan_minimum "$BMAD_DIR/execution-plan-template.md"

echo "OK: BMAD completeness passed"
exit 0
