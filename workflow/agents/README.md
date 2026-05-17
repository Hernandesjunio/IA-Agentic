# Agentes — índice

Definições em `workflow/agents/*.md`. Roteamento: `workflow/workflow/02-agent-routing-policy.md`. Handoff: `workflow/workflow/03-handoff-protocol.md`.

## Core (Fase 3 — obrigatório)

| Agente | Arquivo | Entrada típica |
|--------|---------|----------------|
| Orchestrator | `orchestrator-agent.md` | Qualquer sessão |
| PO | `po-agent.md` | Refino negócio / BMAD brief |
| Architect | `architect-agent.md` | Stack defined + brief; complexidade 7-10 |
| Tech Lead | `techlead-agent.md` | Architect APPROVED + classificação de complexidade |
| Backend Developer | `backend-developer-agent.md` | Ambos gates APPROVED |
| Memory | `memory-agent.md` | Pré-handoff |

**Exercício:** `workflow/exercises/fase03-pilot-walkthrough.md` · alvo: `examples/pilot-target/`

## Opcional (após fluxo mínimo estável)

| Agente | Arquivo |
|--------|---------|
| Reviewer | `reviewer-agent.md` |
| Security | `security-agent.md` |
| Database | `database-agent.md` |
| Test | `test-agent.md` |
| DevOps | `devops-agent.md` |

## Removido

- **context-discovery-agent** — absorvido por PO + `project-facts.md` + evidence/source-map

## Especificação mínima por agente

Objetivo · Entrada · Saída · Restrições · Critérios de parada · Escalação

## Frontmatter `handoff` (opcional, hints)

Cada `*-agent.md` pode declarar metadados de handoff no YAML inicial. São **dicas declarativas** para humanos, orchestrator e ferramentas — **não** substituem:

- `02-agent-routing-policy.md` (fonte normativa de rotas)
- `03-handoff-protocol.md` (pacote e self-consistency)
- `/<alvo>/.github/workflow-state.md` (estado operacional)
- Scripts em `/<alvo>/.github/scripts/`

Não há roteador automático no motor; o orchestrator valida gates, stack e último `self-consistency | pass` antes de seguir `typical_next`.

### Campos

| Campo | Tipo | Descrição |
|-------|------|-----------|
| `name` | string | Identificador do agente (obrigatório para descoberta) |
| `description` | string | Resumo para Copilot/Cursor |
| `handoff.role` | string | Opcional; `handoff-support` para memory-agent (adjunto pré-handoff) |
| `handoff.typical_next` | string[] | Próximos agentes no caminho feliz |
| `handoff.alternate_next` | string[] | Refinamento, BLOCKED ou retorno (ex.: po-agent) |
| `handoff.requires_gates` | object[] | `{ path, status }` sob `/.github/` antes de **entrar** neste agente |
| `handoff.requires_stack` | `defined` \| `any` | Pré-condição de `stack.md` |
| `handoff.handoff_artifacts` | string[] | Artefatos do pacote de handoff (paths relativos a `/.github/`) |
| `handoff.specialist` | boolean | `true` = disparo por evento, não sequência BMAD fixa |
| `handoff.triggers` | string[] | Disparadores alinhados a `02-agent-routing-policy.md` |

### Exemplo

```yaml
---
name: techlead-agent
description: 'Plano de execução, decomposição técnica e gate de tech lead.'
handoff:
  typical_next:
    - backend-developer-agent
  alternate_next:
    - architect-agent
  requires_gates:
    - path: gates/architect-approval.md
      status: APPROVED
  requires_stack: defined
  handoff_artifacts:
    - bmad/execution-plan
    - memory/task-memory.md
    - gates/techlead-approval.md
  specialist: false
---
```

### Rotas por tipo de trabalho (referência)

| Tipo | Sequência típica (`typical_next` encadeado) |
|------|---------------------------------------------|
| `feature` | po → architect → techlead → backend-developer → reviewer |
| `refactor` | architect ou techlead → backend-developer |
| `bugfix` | techlead ou backend-developer (se gates já APPROVED) |

Especialistas entram quando `specialist: true` e o disparador em `triggers` ocorrer; depois retornam ao orchestrator ou ao agente que solicitou a revisão.
