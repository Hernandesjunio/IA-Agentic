---
description: 'ASP.NET Core APIs, camadas, validação, ProblemDetails e contratos no projeto alvo.'
applyTo: '**/*.cs, **/*.csproj, **/Program.cs, **/appsettings*.json'
---

# backend-api instructions

Aplicar no **projeto alvo** após `stack.md` definido.

## ASP.NET Core API

- Preferir minimal APIs ou controllers conforme padrão existente no repo.
- Versionamento e OpenAPI se indicado na stack.
- Validação de entrada (FluentValidation ou DataAnnotations) em toda rota pública.
- Retornar ProblemDetails (RFC 7807) para erros.

## Arquitetura

- Separar API, Application, Domain e Infrastructure quando a solução já usar camadas ou a complexidade exigir.
- API não deve conter regra de negócio; handlers/endpoints orquestram validação, auth, binding e chamada Application.
- Domain não depende de ASP.NET Core, banco, clients externos ou frameworks de infraestrutura.
- DTOs de contrato público não devem vazar entidades de domínio quando houver risco de acoplamento.
- Persistência e integrações entram por abstrações registradas via DI.

## Segurança

- Autenticação/autorização conforme `stack.md` (JWT, Entra ID, etc.).
- Nunca logar tokens ou PII.

## Resiliência

- HttpClient com `IHttpClientFactory`; Polly se na stack.
- Timeouts explícitos em chamadas externas.

## Testes

- Testes de integração para rotas críticas; WebApplicationFactory quando aplicável.
- Testes unitários para regras de domínio e application services sem infraestrutura real.

## Evidence

Registrar endpoints criados/alterados em source-map do evidence trail.
