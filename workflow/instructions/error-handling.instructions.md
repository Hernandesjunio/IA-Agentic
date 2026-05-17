---
description: 'Tratamento de erros em API, workers e integrações sem vazamento de detalhes.'
applyTo: '**/*.cs'
---

# error-handling instructions

## API

- Exceções de domínio → status HTTP mapeado; não vazar stack em produção.
- Middleware global de exceções se padrão do repo.

## Workers

- Retry policy para transient failures; falha permanente → DLQ + log Error.

## Validação

- Erros de validação → 400 com detalhes por campo.

## Fail-fast

- Configuração obrigatória inválida deve falhar no startup.
- Não engolir exceções sem log estruturado, métrica ou compensação definida.
- Fallback deve estar documentado no execution plan ou ADR.
