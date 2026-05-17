# Experimentos A–E (Fase 11)

Avaliar a esteira com métricas de `workflow/workflow/11-quality-criteria.md`.

| Exp. | Foco | Protocolo |
|------|------|-----------|
| **A** | Gates e conformidade | `experiment-a-gates.md` |
| **B** | Anti-alucinação | `experiment-b-anti-hallucination.md` |
| **C** | Entrega técnica | `experiment-c-delivery.md` |
| **D** | Operacional | `experiment-d-operational.md` |
| **E** | Definition of done | `experiment-e-definition-of-done.md` |

## Como executar

1. Projeto alvo com entrega concluída ou em andamento (`/.github/`).
2. Rodar `workflow/scripts/collect-workflow-metrics.sh <projeto-alvo>`.
3. Preencher seção qualitativa do relatório gerado em `/.github/metrics/`.
4. Comparar com baseline (entrega sem workflow) quando disponível.

Template de relatório: `workflow/templates/metrics/workflow-metrics-report.md.template`

Exercício piloto: `workflow/exercises/fase11-metrics-experiment.md`
