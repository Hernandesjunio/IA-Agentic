# generate-tests

Gerar ou complementar testes automatizados no projeto alvo.

**Escopo:** testes apenas para a **tarefa atómica atual** (componente/camada indicados em `task-memory.md`), não para todo o repositório de uma vez.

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
- Cobrir Domain/Application com unit tests e contratos API/infra com integração quando aplicável
- Relacionar testes aos critérios de aceite e à camada afetada

## Passos

1. Executar `/.github/scripts/run-tests.*` após geração.
2. Registrar comando, exit code e resultado em `command-execution-report-template.md`.

## Saída

- Arquivos de teste no projeto da aplicação
- Evidence + task atualizada
