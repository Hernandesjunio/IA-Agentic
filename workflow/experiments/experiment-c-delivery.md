# Experimento C — Entrega técnica

## Hipótese

Plano atômico + validação reduz retrabalho e falhas de regra de negócio.

## Métricas

| Métrica | Medição | Meta |
|---------|---------|------|
| Build/test/format | `validate-solution` exit 0 | Por aceite |
| Retrabalho | Tarefas `task-memory` `done` → reabertas | ↓ vs baseline |
| Falhas de regra de negócio | Bugs pós-merge vs critérios BMAD brief | ↓ vs baseline |
| Testes passando | Saída `dotnet test` / equivalente | 100% do escopo planejado |

## Procedimento

1. Executar scripts de validação no root do alvo.
2. Contar tarefas reabertas após `done`.
3. Mapear testes aos critérios de aceite do business brief.

## Evidência

`validation-report-template.md`, `command-execution-report-template.md`, `task-memory.md`.
