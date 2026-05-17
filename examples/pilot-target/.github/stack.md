---
status: defined
updated_at: 2026-05-17
updated_by: user (piloto)
---

# Stack — projeto alvo piloto

Validado para exercício Fase 3. `scripts/check-stack-defined` deve passar.

## Runtime

- **Linguagem / versão:** C# / .NET 8
- **Framework:** ASP.NET Core Minimal API

## Persistência

- **Banco:** SQL Server 2022
- **ORM / acesso:** Dapper

## Integração

- **APIs externas:** nenhuma (piloto)
- **Mensageria:** nenhuma

## Testes

- **Framework unitário:** xUnit
- **Framework integração:** WebApplicationFactory + Testcontainers (SQL)

## Observabilidade

- **Logging:** Serilog (console + arquivo em dev)
- **Métricas / tracing:** OpenTelemetry (opcional no piloto)

## Deploy

- **Ambiente alvo:** Azure App Service (referência)
- **CI/CD:** GitHub Actions

## Padrões

- **DI:** built-in container
- **Configuração:** appsettings + User Secrets em dev

## Notas

Cenário piloto: API de cadastro de clientes com validação e persistência.
