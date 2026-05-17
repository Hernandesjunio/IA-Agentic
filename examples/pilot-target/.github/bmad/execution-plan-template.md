# Execution plan — piloto

## Escopo técnico

Implementar API de clientes conforme architecture plan e task-memory.

## Tarefas atômicas (ref. task-memory)

Ver `memory/task-memory.md` — TASK-001 a TASK-006.

## Ordem de implementação

1. Esqueleto solution + Api
2. Domain + Infrastructure (Customer, repositório)
3. Migrations SQL + unique index document
4. Endpoints CRUD + validação
5. Testes unitários + integração (Testcontainers)
6. Health check + Serilog

## Testes

- xUnit: validação domínio, repositório (mock)
- WebApplicationFactory + Testcontainers: fluxo HTTP create/get

## Observabilidade

- Serilog structured logging
- `/health` endpoint

## Definition of done

- Gates APPROVED mantidos
- `dotnet build` e `dotnet test` com evidence
- Critérios de aceite do business brief atendidos (exceto auth)
