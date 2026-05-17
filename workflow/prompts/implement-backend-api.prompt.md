# implement-backend-api

Implementar API .NET no **repositório da aplicação** (não em `.github/`).

**Escopo:** uma única tarefa atómica por invocação (um `TASK-*` em `in_progress`). Não implementar outras tarefas da lista no mesmo turno.

## Pré-condições (hard stop)

- `stack.md` → `defined`
- `gates/architect-approval.md` e `gates/techlead-approval.md` → `APPROVED`
- Tarefa atômica em `task-memory.md` com status `in_progress`

## Entrada

- ID da tarefa (ex. `TASK-003`)
- `instructions/backend-api.instructions.md` + `skills/backend-api-skill.md`

## Passos

1. Ler `project-facts.md` e evidence existente.
2. Confirmar boundaries aprovados: Domain/Application sem dependência de Infrastructure/API.
3. Implementar somente o escopo da tarefa usando DI e contratos/DTOs conforme architecture plan.
4. Atualizar OpenAPI/ProblemDetails/versionamento quando a stack exigir.
5. Executar build/test/format; registrar em `command-execution-report-template.md`.
6. Atualizar task → `done` ou `blocked` com `blocker-declaration-template.md`.

## Saída

- Código na solution do alvo
- Evidence trail atualizado
- Sem alterar gates sem architect/techlead
