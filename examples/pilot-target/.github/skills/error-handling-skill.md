---
name: error-handling
description: 'Padronizar erros, ProblemDetails e diferenciação falha transitória vs permanente.'
---

# error-handling skill

Padrões de exceção e resiliência.

## Quando usar

APIs públicas, workers com superfície de erro ou integrações com retry.

## Entradas

- Superfície de erro atual, `instructions/error-handling.instructions.md`, `resiliency-skill.md`.

## Saídas

- Contrato de erro documentado; código e testes de cenários de falha.

## Referências

- `instructions/error-handling.instructions.md`
- `resiliency-skill.md`

## Checklist

- [ ] Erros de domínio mapeados para resposta/resultado sem vazar stack trace.
- [ ] ProblemDetails em APIs públicas quando aplicável.
- [ ] Falhas permanentes e transitórias diferenciadas.
- [ ] Blocker declarado quando não houver estratégia segura de retry/fallback.

## Evidence esperada

- Testes ou capturas de ProblemDetails/códigos de erro esperados.

## Critério de parada

- Falha não tratada em caminho público sem issue ou blocker registrado.
