# generate-tests

Gerar ou complementar testes automatizados no projeto alvo.

## Pré-condições

- `stack.md` define framework de testes (xUnit, NUnit, etc.)
- Tarefa em `task-memory.md` inclui testes

## Entrada

- Componente sob teste (API, Function, Worker)
- Critérios de aceite da tarefa

## Regras

- Testes determinísticos; sem dependência de rede externa sem mock
- Nomear `Method_Scenario_Expected`
- Cobrir happy path + pelo menos um caso de erro

## Passos

1. Executar `dotnet test` após geração.
2. Registrar resultado em `command-execution-report-template.md`.

## Saída

- Arquivos de teste no projeto da aplicação
- Evidence + task atualizada
