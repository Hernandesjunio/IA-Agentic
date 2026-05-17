# Projeto alvo piloto (Fase 3–6)

Repositório de **exercício** da esteira agentic — API de cadastro de clientes B2B.

## Workspace

```
IA-Agentic/                 ← motor workflow
examples/pilot-target/      ← aplicação + .github/
```

## Executar a API

```bash
cd examples/pilot-target/src/PilotCustomers.Api
dotnet run
```

- Health: `GET http://localhost:5006/health`
- CRUD: `GET/POST/PUT/DELETE http://localhost:5006/api/customers`

## Testes

```bash
cd examples/pilot-target
dotnet test src/PilotCustomers.slnx
# ou
.github/scripts/run-tests.sh .
```

## Estrutura

| Pasta | Conteúdo |
|-------|----------|
| `src/` | Solution .NET 8 (Domain, Infrastructure, Api) |
| `tests/` | xUnit + WebApplicationFactory |
| `.github/` | Estado operacional da esteira |

## Estado da esteira

| Artefato | Valor |
|----------|--------|
| Gates | architect + techlead **APPROVED** |
| Tarefas | TASK-001..006 **done** |
| Fase workflow | `review` (opcional reviewer-agent) |
| Testes | 8 passed |

## Nota SQLite vs SQL Server

`stack.md` referencia SQL Server. O piloto usa **SQLite** (`pilot-customers.db`) para portabilidade local/CI. Troque a connection string para SQL Server em ambiente real.

## Métricas (Fase 11)

```bash
.github/scripts/collect-workflow-metrics.sh .
```

Relatório: `.github/metrics/workflow-metrics-report.md` — piloto: **Experimento E: DONE (7/7)**

## Exercícios

- `workflow/exercises/fase03-pilot-walkthrough.md`
- `workflow/exercises/fase04-pilot-anti-hallucination.md`
- `workflow/exercises/fase11-metrics-experiment.md`
