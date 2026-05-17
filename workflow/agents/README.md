# Agentes — índice

Definições em `workflow/agents/*.md`. Roteamento: `workflow/workflow/02-agent-routing-policy.md`.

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
