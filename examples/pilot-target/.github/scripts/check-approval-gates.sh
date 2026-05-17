#!/usr/bin/env bash
set -euo pipefail
ROOT="${1:-.}"

require_match() {
  local path="$1"
  local label="$2"
  local regex="$3"
  if ! grep -qE "$regex" "$path"; then
    echo "ERROR: $label inválido/ausente em $path" >&2
    return 1
  fi
  return 0
}

require_nonempty_field() {
  local path="$1"
  local field="$2"
  require_match "$path" "$field" "^${field}:[[:space:]]*[^[:space:]].*$"
}

require_field_exact() {
  local path="$1"
  local field="$2"
  local value="$3"
  require_match "$path" "$field" "^${field}:[[:space:]]*${value}[[:space:]]*$"
}

check_gate() {
  local file="$1"
  local path="$ROOT/.github/gates/$file"
  if [[ ! -f "$path" ]]; then
    echo "Missing $path" >&2
    return 1
  fi

  if ! grep -qE '^status:[[:space:]]*APPROVED[[:space:]]*$' "$path"; then
    echo "Gate $file is not APPROVED" >&2
    return 1
  fi

  # Endurecimento: APPROVED precisa ser explícito como aprovação humana.
  # Isso não impede escrita por agentes, mas evita 'APPROVED' cosmético passar sem metadata.
  require_field_exact "$path" "approved_by" "human" || {
    echo "HINT: defina 'approved_by: human' quando status for APPROVED" >&2
    return 1
  }
  require_nonempty_field "$path" "updated_at" || {
    echo "HINT: preencha 'updated_at' (ex.: ISO8601) quando status for APPROVED" >&2
    return 1
  }
  require_nonempty_field "$path" "updated_by" || {
    echo "HINT: preencha 'updated_by' (nome/identidade do aprovador humano) quando status for APPROVED" >&2
    return 1
  }

  return 0
}
check_gate "architect-approval.md"
check_gate "techlead-approval.md"
echo "OK: architect and techlead gates APPROVED"
