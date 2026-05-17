# Fase 11 — Roadmap e qualidade — concluída

## Ordem de implementação

| Iteração | Conteúdo | Status |
|----------|----------|--------|
| 1 | Workflow documental + gates + diagrama (`workflow/00`–`13`) | ✓ |
| 2 | Templates + bootstrap | ✓ |
| 3 | Agentes core (6) | ✓ |
| 4 | Anti-alucinação | ✓ |
| 5 | Workload packs (`instructions/`, `skills/`) | ✓ |
| 6 | Scripts validação | ✓ |
| 7 | Copilot no alvo | ✓ |
| 8 | **Experimentos A–E** + coleta de métricas | ✓ |

## Experimentos A–E

| Exp. | Protocolo |
|------|-----------|
| A | `workflow/experiments/experiment-a-gates.md` |
| B | `workflow/experiments/experiment-b-anti-hallucination.md` |
| C | `workflow/experiments/experiment-c-delivery.md` |
| D | `workflow/experiments/experiment-d-operational.md` |
| E | `workflow/experiments/experiment-e-definition-of-done.md` |

Índice: `workflow/experiments/README.md`

## Métricas

Detalhe: `workflow/workflow/11-quality-criteria.md`

Coleta automatizada:

```bash
bash workflow/scripts/collect-workflow-metrics.sh <projeto-alvo>
```

Relatório gerado: `/<alvo>/.github/metrics/workflow-metrics-report.md`

Template: `workflow/templates/metrics/workflow-metrics-report.md.template`

## Piloto

- Exercício: `workflow/exercises/fase11-metrics-experiment.md`
- Relatório: `examples/pilot-target/.github/metrics/workflow-metrics-report.md`

## Modelo de workspace

1. Repo **IA-Agentic** (workflow stateless)
2. Repo **aplicação** (estado em `/.github/`)

## Início de sessão

1. orchestrator-agent + `bootstrap-target-project.prompt.md`
2. `stack.md` → defined
3. Fluxo conforme `13-workflow-diagram.md`
4. Ao encerrar entrega: `collect-workflow-metrics` + revisar Exp. E

## Roadmap completo

Fases 01–11 implementadas. Revisão contínua: `12-risks-tradeoffs.md` após 3 entregas reais.
