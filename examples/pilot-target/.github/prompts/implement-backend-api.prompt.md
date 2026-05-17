# implement-backend-api

Implementar API .NET no **repositório da aplicação** (não em `.github/`).

## Pré-condições (hard stop)

- `stack.md` → `defined`
- `gates/architect-approval.md` e `gates/techlead-approval.md` → `APPROVED`
- Tarefa atômica em `task-memory.md` com status `in_progress`

## Entrada

- ID da tarefa (ex. `TASK-003`)
- `instructions/backend-api.instructions.md` + `skills/backend-api-skill.md`

## Passos

1. Ler `project-facts.md` e evidence existente.
2. Implementar somente o escopo da tarefa.
3. Executar build/test; registrar em `command-execution-report-template.md`.
4. Atualizar task → `done` ou `blocked` com `blocker-declaration-template.md`.

## Saída

- Código na solution do alvo
- Evidence trail atualizado
- Sem alterar gates sem architect/techlead
