---
name: maintain-agents-md
description: Atualiza o AGENTS.md global mantendo-o enxuto, consistente e alinhado aos artefatos reais do projeto.
---

# Skill: Maintain AGENTS.md

## Objetivo

Manter o `AGENTS.md` como mapa global do projeto para agentes de IA.

O arquivo deve ser:

- enxuto
- normativo
- navegável
- consistente com o repositório
- sem duplicar documentos especializados

## Quando usar

Use esta skill quando houver mudança em:

- agents
- skills
- prompts
- instructions
- ADRs
- scripts
- workflow
- memory
- evidence
- handoff
- estrutura de pastas

## Entradas

- Diff real ou lista de arquivos alterados no workflow; `AGENTS.md` atual.

## Saídas

- Patch mínimo ao `AGENTS.md` e relatório de manutenção quando aplicável.

## Evidence esperada

- Referências aos paths alterados; sem afirmação sem fonte no repositório.

## Critério de parada

- Contradição com ADR ou ausência de arquivo referenciado → declarar blocker antes de publicar mudança.

## Fontes de verdade

Antes de alterar, valide contra:

- arquivos reais do repositório
- ADRs vigentes
- scripts existentes
- policies existentes
- definitions reais de agents, skills, prompts e instructions

Não use suposição como verdade.

## Regras

1. Não reescreva o `AGENTS.md` inteiro se um patch pequeno resolver.
2. Não duplique conteúdo detalhado de outros arquivos.
3. Use o `AGENTS.md` como índice operacional.
4. Mantenha linguagem objetiva e normativa.
5. Preserve compatibilidade com Copilot, Cursor e MCP.
6. Declare contradições antes de alterar.
7. Marque conteúdo sem fonte como `Status: Not verified`.
8. Remova ou atualize referências obsoletas.
9. Toda mudança relevante deve citar a evidência usada.
10. Se faltar evidência, declare blocker.

## Seções mínimas esperadas

O `AGENTS.md` deve conter ou referenciar:

- Project Overview
- Repository Structure
- Core Workflow
- Agents
- Skills
- Prompts
- Instructions
- Memory Policy
- Handoff Policy
- Evidence Policy
- Validation Scripts
- Backend Rules
- Maintenance Rules

## Formato de atualização

Ao executar, retorne:

```md
# AGENTS.md Maintenance Report

## Summary
...

## Proposed Changes
- ...

## Patch
...

## Evidence
- ...

## Blockers
- ...

## Confidence
High | Medium | Low | Blocked
Critério de parada

Pare e declare blocker se:

o AGENTS.md não existir
houver contradição com ADR vigente
a mudança depender de decisão humana
a evidência for insuficiente
a atualização aumentar complexidade sem ganho claro
Regra final

O AGENTS.md deve responder rapidamente:

como o agente deve atuar
quais fontes consultar
quais regras seguir
como validar
como registrar evidência