# logging-observability instructions

## Logging

- `ILogger<T>` estruturado; níveis corretos (Information vs Warning).
- Não logar dados sensíveis.

## Correlation

- `Activity` / trace id propagado em HTTP e workers.

## Métricas

- OpenTelemetry ou App Insights conforme `stack.md`.

## Alertas

- Documentar SLO/alertas novos no execution plan ou ADR.
