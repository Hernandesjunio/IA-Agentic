# error-handling instructions

## API

- Exceções de domínio → status HTTP mapeado; não vazar stack em produção.
- Middleware global de exceções se padrão do repo.

## Workers

- Retry policy para transient failures; falha permanente → DLQ + log Error.

## Validação

- Erros de validação → 400 com detalhes por campo.
