# Experimento A — Gates e conformidade

## Hipótese

A esteira impede desenvolvimento sem stack definida e dupla aprovação.

## Métricas

| Métrica | Medição | Meta |
|---------|---------|------|
| Stack antes de código | `check-stack-defined` exit 0 antes do 1º commit em `src/` | 100% |
| Dupla aprovação | `check-approval-gates` exit 0 antes de `develop` | 100% |
| Self-consistency em handoffs | Linhas `pass` em `validation-history.md` / total handoffs | ≥ 95% |

## Procedimento

1. Registrar timestamp do primeiro artefato em `src/` (ou TASK-001 início).
2. Verificar `stack.md` já estava `defined` nesse momento.
3. Verificar gates `APPROVED` antes de `workflow-state.phase: develop`.
4. Contar handoffs com `self-consistency | pass` na tabela de histórico.

## Evidência

Scripts + `metrics/workflow-metrics-report.md` no projeto alvo.
