# workers instructions

## Host

- `Microsoft.Extensions.Hosting` para Worker / Console long-running.
- `BackgroundService` com `CancellationToken` respeitado.

## Configuração

- Options pattern; validar na startup (`ValidateOnStart`).

## Filas e timers

- Retry com backoff; dead-letter documentado.
- Não bloquear thread pool em I/O — async/await.

## Health

- Health checks se exposto (K8s, Azure).
