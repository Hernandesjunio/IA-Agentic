---
description: 'Logging estruturado, métricas, tracing e correlation id.'
applyTo: '**/*.cs'
---

# logging-observability instructions

## Logging

- `ILogger<T>` estruturado; níveis corretos (Information vs Warning).
- Não logar dados sensíveis.
- Incluir correlation id, tenant/user id seguro ou job id quando aplicável.

## Correlation

- `Activity` / trace id propagado em HTTP e workers.

## Métricas

- OpenTelemetry ou App Insights conforme `stack.md`.
- Medir latência, erro, throughput e dependência externa para fluxos críticos.

## Alertas

- Documentar SLO/alertas novos no execution plan ou ADR.
