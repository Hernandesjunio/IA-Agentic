# implement-azure-function

Implementar Azure Function no projeto alvo.

**Escopo:** uma única tarefa atómica por invocação (um `TASK-*` em `in_progress`).

## Pré-condições

Mesmas de `implement-backend-api.prompt.md` + `stack.md` indica Azure Functions.

## Entrada

- Tarefa atômica ID
- `instructions/azure-functions.instructions.md` + `skills/azure-function-skill.md`

## Passos

1. Trigger e binding conforme stack (HTTP, Timer, Queue, etc.).
2. Configuração via `IConfiguration` / Key Vault conforme `stack.md`.
3. Idempotência, retry/timeout e poison/dead-letter path quando houver mensageria.
4. Observabilidade com correlation id e logs sem payload sensível.
5. Testes de integração se definidos no execution plan.
6. Evidence: comandos `func` / `dotnet test` executados.

## Saída

- Function + testes
- Atualizar `task-memory.md` e evidence
