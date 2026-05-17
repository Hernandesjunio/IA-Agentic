# error-handling skill

Padrões de exceção e resiliência.

## Referências

- `instructions/error-handling.instructions.md`
- `resiliency-skill.md`

## Checklist rápido

- [ ] Erros de domínio mapeados para resposta/resultado sem vazar stack trace.
- [ ] ProblemDetails em APIs públicas quando aplicável.
- [ ] Falhas permanentes e transitórias diferenciadas.
- [ ] Blocker declarado quando não houver estratégia segura de retry/fallback.
