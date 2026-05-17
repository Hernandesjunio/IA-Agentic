# Fase 1 — Fundamento documental (concluída na estrutura)

## Objetivo

Gramática da esteira: dois projetos (workflow stateless + alvo com `/.github/`), orchestrator, gates, bootstrap.

## Documentos (workflow/workflow/)

| Arquivo | Status |
|---------|--------|
| `00-agentic-workflow-overview.md` | Criado |
| `01-bmad-lifecycle.md` | Criado |
| `02-agent-routing-policy.md` | Criado |
| `03-handoff-protocol.md` | Criado |
| `04-memory-policy.md` | Criado |
| `05-evidence-trail-policy.md` | Criado |
| `06-validation-policy.md` | Criado |
| `07-anti-hallucination-policy.md` | Criado |
| `08-blocker-and-escalation-policy.md` | Criado |
| `09-approval-gates-policy.md` | Criado |
| `10-document-catalog.md` | Criado (Prompt §2–3) |
| `11-quality-criteria.md` | Criado (Prompt §12) |
| `12-risks-tradeoffs.md` | Criado |
| `13-workflow-diagram.md` | Criado (Prompt §10) |

## Perguntas respondidas

- Como entra? → orchestrator-agent
- Onde fica o estado? → projeto alvo `/.github/`
- Quando parar? → gates + self-consistency
- O que vai na memory? → `04-memory-policy.md`

## Próximo

Fase 2 — enriquecer BMAD no uso real; Fase 3 — exercitar agentes core em projeto alvo piloto.
