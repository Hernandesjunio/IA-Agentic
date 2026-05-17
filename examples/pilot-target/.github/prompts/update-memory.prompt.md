# update-memory

Atualizar memória persistente no **projeto alvo** antes de handoff.

## Entrada

- Agente atual e etapa concluída
- Artefatos produzidos (BMAD, código, gates)

## Passos

1. Atualizar `memory/memory.md` (resumo, próximo agente).
2. Append em `decision-memory.md` se houve decisão.
3. Atualizar `task-memory.md` (status das tarefas).
4. Fatos verificados → `project-facts.md` (com fonte).
5. Perguntas abertas → `unresolved-questions.md`.
6. Executar `self-consistency-check.prompt.md`.
7. Registrar em `validation-history.md`.

## Proibições

- Não gravar inferências não verificadas em `project-facts.md`
- Não apagar histórico de `decision-memory.md`

## Saída

Memory consistente + `consistency-check: pass` para permitir handoff
