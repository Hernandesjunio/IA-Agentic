# 02 — Agent routing policy

## Entrada única

`orchestrator-agent` recebe a instrução inicial do usuário.

## Classificação de trabalho

| Tipo | Descrição | Rotas comuns |
|------|-----------|--------------|
| `feature` | Nova capacidade | PO → Architect → Tech Lead → Developer |
| `refactor` | Eficiência/estrutura | Architect ou Tech Lead → Developer |
| `bugfix` | Correção | Tech Lead ou Developer (se gates já aprovados) |

## Pré-condições por agente

| Agente | Pré-condições |
|--------|---------------|
| orchestrator | — |
| po-agent | bootstrap concluído; stack `defined` recomendado para BMAD completo |
| architect-agent | stack `defined` |
| techlead-agent | stack `defined`; architect `APPROVED` (para caminho de implementação) |
| backend-developer-agent | stack `defined`; architect + techlead `APPROVED` |
| reviewer-agent | artefatos de código entregues |
| memory-agent | qualquer etapa que persista estado |

## Rotas alternativas (sem PO primeiro)

- Refinar história de negócio → `po-agent`
- Só estruturar arquitetura → `architect-agent` (após stack)
- Só plano técnico → `techlead-agent` (após stack; architect conforme política)

## Bloqueio

Se `architect-approval` ou `techlead-approval` = `BLOCKED`, rotear para refinamento (`po-agent` ou usuário). **Proibido** rotear para `backend-developer-agent`.

## Validação

Orchestrator executa ou solicita scripts em `/<alvo>/.github/scripts/` antes de handoff.
