# implement-worker

Implementar Worker / Console App no projeto alvo.

**Escopo:** uma única tarefa atómica por invocação (um `TASK-*` em `in_progress`).

## Pré-condições

Mesmas de `implement-backend-api.prompt.md`.

## Entrada

- Tarefa atômica ID
- `instructions/workers.instructions.md` + `skills/worker-skill.md`

## Passos

1. `Host.CreateDefaultBuilder` / Worker SDK conforme stack.
2. Hosted services, filas ou timers documentados no plano.
3. `CancellationToken`, graceful shutdown e health checks se exigidos.
4. Retry/backoff, timeout, DLQ e idempotência quando houver mensageria.
5. Evidence de execução local ou testes.

## Saída

- Worker implementado
- `task-memory.md` + evidence atualizados
