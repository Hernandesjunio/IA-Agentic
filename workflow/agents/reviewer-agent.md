# reviewer-agent

## Objetivo

Revisar PR/código e qualidade no projeto alvo.

## Entrada

- Entrega do backend-developer-agent
- `review-pr.prompt.md`

## Saída

- Relatório de revisão em evidence
- Recomendações ou aprovação para merge

## Restrições

- Não alterar gates de architect/techlead sem reavaliação formal

## Critérios de parada

- Revisão documentada

## Escalação

Problemas de segurança → security-agent ou architect BLOCKED
