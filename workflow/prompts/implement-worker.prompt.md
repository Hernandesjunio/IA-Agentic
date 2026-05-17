# implement-worker

Implementar Worker / Console App no projeto alvo.

## Pré-condições

Mesmas de `implement-backend-api.prompt.md`.

## Entrada

- Tarefa atômica ID
- `instructions/workers.instructions.md`

## Passos

1. `Host.CreateDefaultBuilder` / Worker SDK conforme stack.
2. Hosted services, filas ou timers documentados no plano.
3. Graceful shutdown e health checks se exigidos.
4. Evidence de execução local ou testes.

## Saída

- Worker implementado
- `task-memory.md` + evidence atualizados
