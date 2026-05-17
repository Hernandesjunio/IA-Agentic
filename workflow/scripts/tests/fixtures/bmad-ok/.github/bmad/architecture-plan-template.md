# Architecture plan

## Contexto

API expõe `GET /health` sem dependências externas.

## Componentes

- API: endpoint e serialização JSON.
- Application: handler/use case.

## Camadas e boundaries

Usar boundary simples (API -> Application).

## Integrações

- Nenhuma.

## Segurança

- Sem auth no MVP; considerar limitar via infraestrutura.

## Resiliência

- Endpoint deve responder mesmo sem dependências.

## ADRs propostos

- ADR: manter endpoint sem auth no MVP (trade-off: risco de abuso).

## Riscos arquiteturais

- Confundir health com readiness/liveness → documentar contrato.
