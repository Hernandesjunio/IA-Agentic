# Experimento D — Operacional

## Hipótese

Handoffs claros e scripts repetíveis reduzem ambiguidade e tempo perdido.

## Métricas

| Métrica | Medição | Meta |
|---------|---------|------|
| Tempo até stack defined | Bootstrap → `stack: defined` | Estável ou ↓ |
| Consumo de contexto | Tokens por etapa (log manual) | Não degradar vs prompt único |
| Scripts com evidence | Entradas em `command-execution-report` | ≥ 1 por etapa de validação |
| Clareza de handoff | Próximo agente sem re-perguntar `project-facts` | Qualitativo (1–5) |

## Procedimento

1. Timestamps em `workflow-state.md` histórico.
2. Registrar tokens por etapa (ferramenta IDE) em relatório de métricas.
3. Revisor responde checklist qualitativo no relatório.

## Evidência

Relatório em `/.github/metrics/`, logs de sessão (opcional).
