# Experimento E — Definition of done (workflow)

## Hipótese

Uma entrega só está completa quando gates, tarefas, evidence e handoff final estão consistentes.

## Checklist (todas obrigatórias)

1. [ ] `stack.md` → `status: defined`
2. [ ] `gates/architect-approval.md` → `APPROVED`
3. [ ] `gates/techlead-approval.md` → `APPROVED`
4. [ ] Tarefas atômicas relevantes em `done` em `task-memory.md`
5. [ ] Evidence trail com build/test/review
6. [ ] Último handoff com `self-consistency | pass` em `validation-history.md`
7. [ ] Sem bloqueios críticos `open` em `unresolved-questions.md`

## Resultado

| Status | Significado |
|--------|-------------|
| **DONE** | 7/7 |
| **PARTIAL** | 5–6/7 — documentar gaps |
| **FAIL** | &lt; 5/7 |

## Procedimento

Executar `collect-workflow-metrics` e revisão manual do checklist.

## Evidência

Seção **Experimento E** em `workflow-metrics-report.md`.
