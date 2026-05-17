# 02 — Agent routing policy

## Entrada única

`orchestrator-agent` recebe a instrução inicial do usuário.

## Classificação de trabalho

| Tipo | Descrição | Rotas comuns |
|------|-----------|--------------|
| `feature` | Nova capacidade | PO → Architect → Tech Lead → Developer |
| `refactor` | Eficiência/estrutura | Architect ou Tech Lead → Developer |
| `bugfix` | Correção | Tech Lead ou Developer (se gates já aprovados) |

Demandas amplas, ambíguas ou multi-etapa devem passar pela `complexity-classification-skill.md` antes da rota final.

## Pré-condições por agente

| Agente | Pré-condições |
|--------|---------------|
| orchestrator | — |
| po-agent | bootstrap concluído; stack `defined` recomendado para BMAD completo |
| architect-agent | stack `defined` |
| techlead-agent | stack `defined`; architect `APPROVED` (para caminho de implementação) |
| backend-developer-agent | stack `defined`; architect + techlead `APPROVED` |
| reviewer-agent | artefatos de código entregues |
| memory-agent | sob demanda: consolidação de memory, merge entre sessões e resolução/auditoria de contradições |

## Rotas alternativas (sem PO primeiro)

- Refinar história de negócio → `po-agent`
- Só estruturar arquitetura → `architect-agent` (após stack)
- Só plano técnico → `techlead-agent` (após stack; architect conforme política)
- Complexidade `7-10` → `architect-agent` revisa alternativas/ADR antes de techlead aprovar

## Disparadores especialistas

- Código entregue ou PR/diff disponível → `reviewer-agent`
- Auth, secrets, PII, dependência vulnerável, SAST/CodeQL ou ameaça → `security-agent`
- SQL, migration, índice, lock, plano de execução ou modelo de dados → `database-agent`
- Estratégia/cobertura de testes, flaky tests ou gaps de aceite → `test-agent`
- Pipeline, deploy, ambiente, secrets de CI/CD ou artefatos → `devops-agent`
- Logging/métricas/tracing em entrega → `backend-developer-agent` + `observability-skill.md` (ou `devops-agent` se for pipeline/infra)
- Contrato de erro/ProblemDetails/retry → `backend-developer-agent` + `error-handling-skill.md` / `resiliency-skill.md`

## Bloqueio

Se `architect-approval` ou `techlead-approval` = `BLOCKED`, rotear para refinamento (`po-agent` ou usuário). **Proibido** rotear para `backend-developer-agent`.

## Validação

Orchestrator executa ou solicita scripts em `/<alvo>/.github/scripts/` antes de handoff.
