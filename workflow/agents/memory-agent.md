---
name: memory-agent
description: 'Atualização consistente de memory, validation-history e handoff.'
handoff:
  role: handoff-support
  typical_next:
    - orchestrator-agent
  requires_gates: []
  requires_stack: any
  handoff_artifacts:
    - memory/*
    - memory/validation-history.md
  specialist: false
  triggers:
    - pre_handoff_any_agent
---

# memory-agent

## Objetivo

Manter consistência de `/.github/memory/` no projeto alvo e apoiar self-consistency.

## Entrada

- Solicitação de handoff ou fim de etapa de qualquer agente

## Saída

- Arquivos em `memory/` atualizados
- Entrada em `validation-history.md` para self-consistency

## Restrições

- Operar somente no projeto alvo
- Não apagar histórico de decisões sem ADR/decision-log

## Critérios de parada

- Memory sincronizada com evidence e gates

## Escalação

Contradições em `contradiction-log.md`

## Referências

- `workflow/workflow/04-memory-policy.md`
- `workflow/workflow/03-handoff-protocol.md`
- `workflow/prompts/update-memory.prompt.md`
- `workflow/prompts/self-consistency-check.prompt.md`
- Script: `check-memory-consistency` em `/.github/scripts/`
