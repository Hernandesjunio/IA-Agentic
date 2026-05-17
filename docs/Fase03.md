# Fase 3 — Agentes

## Fase 1 (core — obrigatório)

| Agente | Arquivo | Papel |
|--------|---------|-------|
| Orchestrator | `workflow/agents/orchestrator-agent.md` | Entrada, bootstrap, roteamento |
| PO | `po-agent.md` | Refino negócio / BMAD brief |
| Architect | `architect-agent.md` | Plano + gate APPROVED/BLOCKED |
| Tech Lead | `techlead-agent.md` | Execução + gate |
| Backend Developer | `backend-developer-agent.md` | Código (após gates) |
| Memory | `memory-agent.md` | Memory + self-consistency |

## Fase posterior (opcional — ver `10-document-catalog.md`)

reviewer, security, database, test, devops

## Removido / absorvido

- **context-discovery-agent** — substituído por PO + `project-facts.md` + evidence/source-map

## Especificação

Cada agente: objetivo, entrada, saída, restrições, parada, escalação — ver arquivos em `workflow/agents/`.
