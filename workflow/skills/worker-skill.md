---
name: worker
description: 'Implementar workers .NET com shutdown gracioso, mensageria e resiliência.'
---

# worker skill

Domínio: Workers e Console Apps .NET.

## Quando usar

Tarefas `TASK-*` de worker/hosted service em `task-memory.md`.

## Entradas

- `stack.md`, `task-memory.md`, `instructions/workers.instructions.md`.

## Saídas

- Worker, configuração, evidence de execução ou testes.

## Referências

- `instructions/workers.instructions.md`
- `prompts/implement-worker.prompt.md`

## Checklist

- [ ] `CancellationToken` respeitado e graceful shutdown validado.
- [ ] Retry/backoff, timeout e DLQ/poison path quando houver mensageria.
- [ ] Health checks e readiness quando exigidos pela plataforma.
- [ ] Configuração validada no startup.
- [ ] Evidence com execução/testes e logs relevantes.

## Evidence esperada

- Logs de execução local ou resultados de teste cobrindo shutdown e retries.

## Critério de parada

- Não entregar worker de long-running sem tratar cancelamento e falhas de mensageria quando aplicável.
