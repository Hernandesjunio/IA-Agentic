# Exercício — implementação no piloto (backend-developer)

## Pré-condições

- Gates APPROVED
- `task-memory.md` com TASK-001..006

## Entregáveis (concluídos)

| ID | Entregável |
|----|------------|
| TASK-001 | `src/PilotCustomers.slnx` + projetos |
| TASK-002 | `PilotCustomers.Domain` |
| TASK-003 | `PilotCustomers.Infrastructure` (Dapper) |
| TASK-004 | Endpoints em `Program.cs` |
| TASK-005 | `tests/PilotCustomers.Tests` |
| TASK-006 | Serilog + `/health` |

## Validação

```bash
cd examples/pilot-target
dotnet build src/PilotCustomers.slnx
dotnet test src/PilotCustomers.slnx
.github/scripts/run-tests.sh .
```

Evidence: `examples/pilot-target/.github/evidence/command-execution-report-template.md`
