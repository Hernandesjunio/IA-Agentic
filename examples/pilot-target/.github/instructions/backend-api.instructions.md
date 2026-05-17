# backend-api instructions

Aplicar no **projeto alvo** após `stack.md` definido.

## ASP.NET Core API

- Preferir minimal APIs ou controllers conforme padrão existente no repo.
- Versionamento e OpenAPI se indicado na stack.
- Validação de entrada (FluentValidation ou DataAnnotations) em toda rota pública.
- Retornar ProblemDetails (RFC 7807) para erros.

## Segurança

- Autenticação/autorização conforme `stack.md` (JWT, Entra ID, etc.).
- Nunca logar tokens ou PII.

## Resiliência

- HttpClient com `IHttpClientFactory`; Polly se na stack.
- Timeouts explícitos em chamadas externas.

## Testes

- Testes de integração para rotas críticas; WebApplicationFactory quando aplicável.

## Evidence

Registrar endpoints criados/alterados em source-map do evidence trail.
