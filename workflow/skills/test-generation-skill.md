---
name: test-generation
description: 'Gerar ou estender testes .NET alinhados a critérios de aceite e ao plano de execução.'
---

# test-generation skill

Domínio: testes automatizados .NET.

## Quando usar

`generate-tests.prompt.md` ou tarefas com coluna de testes em `task-memory.md`.

## Entradas

- Critérios de aceite, `stack.md`, `instructions/testing.instructions.md`.

## Saídas

- Novos/ajustes de testes e evidence de execução.

## Referências

- `instructions/testing.instructions.md`
- `prompts/generate-tests.prompt.md`
- `agents/test-agent.md`

## Checklist

- [ ] Mapear testes aos critérios de aceite e ao execution plan.
- [ ] Cobrir Domain/Application com unit tests e bordas API/infra com integração.
- [ ] Validar cenários negativos, ProblemDetails, auth e idempotência quando aplicável.
- [ ] Registrar comando, exit code e resultado em evidence.

## Evidence esperada

- Saída de `dotnet test` ou ferramenta da stack com exit code registrado.

## Critério de parada

- Não declarar feito sem ao menos um teste automatizado quando o aceite exigir regressão.
