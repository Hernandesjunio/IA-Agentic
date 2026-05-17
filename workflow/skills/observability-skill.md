---
name: observability
description: 'Garantir logging, métricas e tracing coerentes sem vazamento de dados sensíveis.'
---

# observability skill

Logging, métricas, tracing.

## Quando usar

Stories com SLIs, fluxos distribuídos ou requisitos de auditoria operacional.

## Entradas

- Código alterado, `stack.md`, `instructions/logging-observability.instructions.md`.

## Saídas

- Instrumentação alinhada; evidence de validação (log sample, dashboard).

## Referências

- `instructions/logging-observability.instructions.md`

## Checklist

- [ ] Correlation/trace id propagado entre API, worker, function e integrações.
- [ ] Logs estruturados sem PII, tokens ou secrets.
- [ ] Métricas e traces para fluxo crítico, erro e latência.
- [ ] Alertas/SLOs registrados no execution plan ou ADR quando novos.
- [ ] Evidence aponta para configuração, dashboard, log sample ou validação.

## Evidence esperada

- Trecho de log redigido ou ID de trace ligado ao fluxo validado.

## Critério de parada

- Não habilitar log de payload sensível em níveis de produção sem mascaramento explícito.
