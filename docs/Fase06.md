# Fase 6 — Validação e scripts — aplicada no piloto

Política: `workflow/workflow/06-validation-policy.md`

Scripts em `workflow/scripts/` (copiados ao alvo no bootstrap):

- `check-stack-defined` — PASS
- `check-approval-gates` — PASS
- `check-memory-consistency` — PASS
- `check-evidence-trail` — PASS
- `run-tests`, `check-format` — obrigatórios após implementação em `src/`
- `validate-solution` — orquestra stack, gates, memory, evidence, testes e formatação

Executar no **root do projeto alvo** após bootstrap.

## Piloto

Relatório: `examples/pilot-target/.github/evidence/validation-report-template.md`
