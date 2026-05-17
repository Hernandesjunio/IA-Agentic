---
description: 'SQL Server: consultas, índices, planos de execução e migrations.'
applyTo: '**/*.sql, **/*Migration*.cs, **/*.cs'
---

# sql-performance instructions

## Queries

- Índices alinhados a WHERE/JOIN do plano de execução.
- Evitar N+1; preferir projeções explícitas.

## Migrations

- Reversíveis quando possível; revisar lock em tabelas grandes.

## Stored procedures

- SET NOCOUNT ON; transações curtas.

## Evidence

Incluir plano de execução ou métricas em review SQL quando mudança crítica.
- Registrar impacto esperado, ambiente da medição e risco de lock/rollback.
- Para hot paths, incluir cardinalidade esperada e índice usado.
