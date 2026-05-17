---
description: 'Workers .NET e hosted services: host, cancelamento, mensageria e health.'
applyTo: '**/*.cs, **/*.csproj'
---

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
- Readiness deve refletir dependências críticas quando a plataforma usar probes.

## Observabilidade

- Logs estruturados com correlation/job id.
- Métricas para throughput, erro, retry e latência quando o worker for crítico.
