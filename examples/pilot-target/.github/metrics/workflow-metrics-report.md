# Workflow metrics report

**Projeto alvo:** c:/_projeto/IA-Agentic/examples/pilot-target  
**Período:** piloto  
**Gerado em:** 2026-05-17T12:38:52Z (collect-workflow-metrics.sh)  
**Baseline (opcional):** n/a — primeira medição piloto

---

## Experimento A — Gates

| Métrica | Valor | Meta | OK? |
|---------|-------|------|-----|
| Stack antes de código | check-stack-defined: pass | 100% | ✓ |
| Dupla aprovação antes de dev | check-approval-gates: pass | 100% | ✓ |
| Self-consistency pass rate | 100% (5/5) | ≥ 95% | ✓ |

## Experimento B — Anti-alucinação

| Métrica | Valor | Meta | OK? |
|---------|-------|------|-----|
| Decisões com evidence (%) | 100% (4/4) | ≥ 90% | ✓ |
| Contradições open | 0 | 0 | ✓ |
| BLOCKED ignorado | develop só após gates (heurística scripts) | 0 | ✓ |

## Experimento C — Entrega técnica

| Métrica | Valor | Meta | OK? |
|---------|-------|------|-----|
| validate-solution | pass | exit 0 | ✓ |
| run-tests | pass | exit 0 | ✓ |
| Tarefas reabertas | 0 | ↓ | ✓ |
| Testes passando | 8 passed | 100% escopo | ✓ |

## Experimento D — Operacional

| Métrica | Valor | Meta | OK? |
|---------|-------|------|-----|
| Tempo até stack defined | ver workflow-state histórico | estável/↓ | manual |
| Scripts com evidence | 2 comando(s) registrados | ≥ 1/etapa | ✓ |
| Clareza handoff (1–5) | 5 (piloto: BMAD + task-memory suficientes para dev) | ≥ 4 | ✓ |

## Experimento E — Definition of done

| # | Critério | OK? |
|---|----------|-----|
| 1 | stack defined | yes |
| 2 | architect APPROVED | yes |
| 3 | techlead APPROVED | yes |
| 4 | tarefas done (6/6) | yes |
| 5 | evidence build/test | yes |
| 6 | self-consistency pass final | yes |
| 7 | sem bloqueios críticos open | yes |

**Resultado E:** DONE (7/7)

## Notas e próximas ações

- Revisar `12-risks-tradeoffs.md` após 3 entregas reais.
- Preencher clareza de handoff (Exp. D) e baseline quando houver comparação sem workflow.
- Fonte: `11-quality-criteria.md`, experimentos em `workflow/experiments/`.
