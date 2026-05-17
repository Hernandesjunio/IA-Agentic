# Business brief

## Problema

Clientes não conseguem consultar status de serviço de forma padronizada.

## Objetivo de negócio

Expor um endpoint simples de health para reduzir tempo de diagnóstico.

## Stakeholders

- Operações
- Time de backend

## Critérios de aceite

- Dado o serviço no ar, quando chamar `GET /health`, então retorna 200 com JSON `{ status, timestampUtc }`.
- Dado erro interno, retorna 500 e registra log.

## Fora de escopo

- Autenticação e RBAC.

## Riscos de negócio

- Endpoint público pode ser abusado → mitigar com rate limit (decisão a registrar se aplicável).
