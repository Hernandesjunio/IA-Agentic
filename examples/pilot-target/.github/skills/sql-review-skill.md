---
name: sql-review
description: 'Revisar SQL, migrations e desempenho com planos e riscos documentados.'
---

# sql-review skill

Domínio: SQL Server, migrations, performance.

## Quando usar

`review-sql.prompt.md`, mudanças em `.sql`/migrations, ou tarefas DB em `task-memory.md`.

## Entradas

- Scripts SQL, migration C#, `instructions/sql-performance.instructions.md`.

## Saídas

- Parecer, riscos, evidence (plano de execução ou métrica).

## Referências

- `instructions/sql-performance.instructions.md`
- `prompts/review-sql.prompt.md`
- `agents/database-agent.md`

## Checklist

- [ ] Plano de execução ou métrica equivalente para queries críticas.
- [ ] Índices alinhados a filtros, joins e ordenações reais.
- [ ] Riscos de lock, transação longa e migração irreversível avaliados.
- [ ] Parâmetros usados sem SQL dinâmico inseguro.
- [ ] Evidence com script, plano, ambiente e impacto esperado.

## Evidence esperada

- Plano de execução, cardinalidade ou medição antes/depois quando aplicável.

## Critério de parada

- Migração destrutiva ou sem rollback quando exigido pelo plano → escalar e não merge.
