# Architecture plan — piloto

## Contexto

API REST Minimal API (.NET 8) para CRUD de clientes B2B, persistência SQL Server via Dapper.

## Componentes

| Componente | Responsabilidade |
|------------|------------------|
| Api | Endpoints HTTP, validação entrada, ProblemDetails |
| Application | Casos de uso (commands/queries) |
| Domain | Entidade Customer, regras de unicidade |
| Infrastructure | Repositório Dapper, migrations SQL |

## Integrações

- Nenhuma externa no piloto

## Segurança

- HTTPS obrigatório em produção
- Dados pessoais: não logar documento completo
- Auth OAuth fora de escopo (registrado em unresolved-questions)

## Resiliência

- Timeout SQL configurável
- Health check `/health` (liveness)

## ADRs propostos

| ID | Título | Status |
|----|--------|--------|
| ADR-001 | Dapper vs EF Core | Aceito — Dapper (stack) |
| ADR-002 | Soft delete | Aceito |

## Riscos arquiteturais

| Risco | Mitigação |
|-------|-----------|
| SQL injection | Queries parametrizadas |
| Duplicidade CNPJ | Unique index + validação domínio |
