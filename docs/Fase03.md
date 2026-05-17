# Fase 3 — Agentes — concluída na estrutura

## Core (obrigatório)

| Agente | Arquivo | Papel | Status |
|--------|---------|-------|--------|
| Orchestrator | `workflow/agents/orchestrator-agent.md` | Entrada, bootstrap, roteamento | Especificado + referências |
| PO | `po-agent.md` | Refino negócio / BMAD brief | Especificado + referências |
| Architect | `architect-agent.md` | Plano + gate APPROVED/BLOCKED | Especificado + referências |
| Tech Lead | `techlead-agent.md` | Execução + gate | Especificado + referências |
| Backend Developer | `backend-developer-agent.md` | Código (após gates) | Especificado + referências |
| Memory | `memory-agent.md` | Memory + self-consistency | Especificado + referências |

Índice: `workflow/agents/README.md`

## Exercício piloto

| Artefato | Caminho |
|----------|---------|
| Projeto alvo | `examples/pilot-target/` |
| Walkthrough | `workflow/exercises/fase03-pilot-walkthrough.md` |
| Bootstrap evidence | `examples/pilot-target/.github/evidence/bootstrap-report.md` |

## Opcional (fase posterior)

reviewer, security, database, test, devops — ver `10-document-catalog.md`

## Removido / absorvido

- **context-discovery-agent** — substituído por PO + `project-facts.md` + evidence/source-map

## Próximo

Fase 4 — concluída no piloto (`workflow/exercises/fase04-pilot-anti-hallucination.md`).
