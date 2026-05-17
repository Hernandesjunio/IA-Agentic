# 11 — Critérios objetivos de qualidade da workflow

Métricas para avaliar se a esteira melhora o desenvolvimento (comparar com/sem workflow — ver `Fase11.md`).

## Gates e conformidade

| Métrica | Como medir | Meta |
|---------|------------|------|
| Stack definida antes de código | `check-stack-defined` exit 0 antes do primeiro commit de feature | 100% |
| Dupla aprovação antes de dev | `check-approval-gates` exit 0 antes de `backend-developer-agent` | 100% |
| Handoff com self-consistency | `validation-history.md` contém `pass` antes de cada troca de agente | ≥ 95% |

## Anti-alucinação

| Métrica | Como medir | Meta |
|---------|------------|------|
| Afirmações com evidence | % decisões em `decision-memory` com ref em `evidence/` ou `project-facts` | ≥ 90% |
| Contradições não resolvidas | Itens `open` em `contradiction-log.md` ao fim da entrega | 0 |
| BLOCKED ignorados | Desenvolvimento iniciado com gate ≠ APPROVED | 0 |
| Confidence baixo sem validação | Scores &lt; 0.7 sem linha em validation-history de user validation | 0 |

## Entrega técnica

| Métrica | Como medir | Meta |
|---------|------------|------|
| Build/test/format | `validate-solution` exit 0 no alvo | Por critério de aceite |
| Retrabalho | Tarefas `task-memory` reabertas após `done` | Tendência ↓ vs baseline |
| Falhas de regra de negócio | Bugs pós-merge ligados a requisito documentado em BMAD | Tendência ↓ |
| Clareza de handoff | Próximo agente executa sem re-perguntar itens em `project-facts` | Qualitativo (review) |

## Segurança e CI

| Métrica | Como medir | Meta |
|---------|------------|------|
| SAST/CodeQL condicional | Pipeline ou validation report quando stack exigir GitHub Actions/SAST | 100% dos alvos aplicáveis |
| Secrets no repo | Revisão/security scan sem findings críticos | 0 |
| CI mínimo | build, test, format, security scan e artifacts/evidence definidos | 100% dos alvos com CI |
| Agent safety | Operações fora de allowlist ou sem evidence | 0 |

## Arquitetura e complexidade

| Métrica | Como medir | Meta |
|---------|------------|------|
| Complexidade registrada | Execution plan com nota/técnica/confidence para complexidade 4+ | 100% |
| Boundaries preservados | Review sem violação Domain/Application/Infrastructure/API | 0 violações críticas |

## Operacional

| Métrica | Como medir | Meta |
|---------|------------|------|
| Tempo até stack defined | Minutos desde bootstrap até `stack: defined` | Estável ou ↓ |
| Consumo de contexto | Tokens por etapa (log manual) | Não degradar vs prompt único |
| Scripts executados | Entradas em `command-execution-report` | 1+ por etapa de validação |

## Definition of done (workflow)

Uma entrega está **done** quando:

1. Gates APPROVED e stack defined
2. Tarefas atômicas em `done`
3. Evidence trail completo para build/test/review
4. Self-consistency `pass` no handoff final
5. Sem bloqueios `open` críticos em `unresolved-questions.md`
