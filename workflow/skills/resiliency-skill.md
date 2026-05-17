# resiliency skill

Retry, circuit breaker, timeouts (Polly se na stack).

## Referências

- `instructions/error-handling.instructions.md`
- `stack.md` do projeto alvo

## Política rápida

- Timeout explícito para chamadas externas.
- Retry apenas para falhas transitórias, com backoff e limite.
- Circuit breaker/bulkhead quando a stack e criticidade justificarem.
- Idempotência obrigatória antes de retry em escrita, mensageria ou side effects.
- Fallback só quando o comportamento degradado for aceito no BMAD/ADR.
- Evidence deve registrar política escolhida, testes e risco residual.
