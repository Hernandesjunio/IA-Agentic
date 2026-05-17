# Self-consistency check

Execute **antes de cada handoff** no projeto alvo.

## Verificar

1. `stack.md` — campos coerentes com `project-facts.md`
2. `gates/*` — status compatível com BMAD e memory
3. `memory/*` — sem contradição com `evidence/`
4. `task-memory.md` — tarefas alinhadas ao execution plan
5. `unresolved-questions.md` — bloqueios críticos não ignorados

## Saída

Atualizar `validation-history.md`:

```yaml
consistency-check: pass | fail
timestamp: <ISO8601>
agent: <agente atual>
notes: <lista de inconsistências ou OK>
```

## Regra

- `fail` → não fazer handoff; corrigir memory ou escalar
- `pass` → atualizar `workflow-state.md` com próximo agente
