---
name: resiliency
description: 'Timeouts, retry com backoff, circuit breaker e idempotência em chamadas externas.'
---

# resiliency skill

Retry, circuit breaker, timeouts (Polly se na stack).

## Quando usar

Integrações HTTP/gRPC/mensageria ou código com política de retry.

## Entradas

- Contratos externos, `stack.md`, `instructions/error-handling.instructions.md`.

## Saídas

- Política aplicada (código/config) e evidence de teste ou documentação.

## Referências

- `instructions/error-handling.instructions.md`
- `stack.md` do projeto alvo

## Checklist

- [ ] Timeout explícito para chamadas externas.
- [ ] Retry apenas para falhas transitórias, com backoff e limite.
- [ ] Circuit breaker/bulkhead quando a stack e criticidade justificarem.
- [ ] Idempotência obrigatória antes de retry em escrita, mensageria ou side effects.
- [ ] Fallback só quando o comportamento degradado for aceito no BMAD/ADR.
- [ ] Evidence deve registrar política escolhida, testes e risco residual.

## Evidence esperada

- Teste de caos leve ou documentação da política no ADR/plano.

## Critério de parada

- Retry em escrita sem idempotência → bloquear até corrigir ou declarar risco aceito com `user-validation`.
