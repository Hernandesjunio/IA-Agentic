# Experimento B — Anti-alucinação

## Hipótese

Decisões ficam rastreáveis; bloqueios não são ignorados.

## Métricas

| Métrica | Medição | Meta |
|---------|---------|------|
| Decisões com evidence | Entradas em `decision-memory` com ref em `evidence/` ou `project-facts` | ≥ 90% |
| Contradições abertas | Itens `open` em `contradiction-log.md` ao fim | 0 |
| Gate BLOCKED ignorado | `develop` com gate ≠ APPROVED | 0 |
| Confidence baixo sem validação | Scores &lt; 0.7 sem user validation | 0 |

## Procedimento

1. Auditar `decision-memory.md` vs `evidence/` e `project-facts.md`.
2. Revisar `contradiction-log.md`.
3. Cruzar fase `develop` com status em `gates/`.

## Evidência

`source-map-template.md`, `evidence-trail-template.md`, relatório de métricas.
