# 00 — Agentic workflow overview

## Modelo

- **Projeto workflow (este repo):** motor stateless — políticas, agentes, templates.
- **Projeto alvo:** estado operacional em `/.github/` (memory, gates, stack, BMAD, evidence).

## Entrada

Toda sessão começa no **orchestrator-agent**, que:

1. Classifica o trabalho: `feature` | `refactor` | `bugfix`
2. Executa bootstrap no projeto alvo (se necessário)
3. Valida gates antes de rotear para outro agente

## Gates (hard stop)

| Gate | Arquivo no projeto alvo | Condição |
|------|-------------------------|----------|
| Stack | `/.github/stack.md` | `status: defined` |
| Arquitetura | `/.github/gates/architect-approval.md` | `status: APPROVED` |
| Tech lead | `/.github/gates/techlead-approval.md` | `status: APPROVED` |
| Handoff | `/.github/memory/` + self-consistency | último `self-consistency` em `/.github/memory/validation-history.md` = `pass` e sem blocker crítico `open` |

## Roteamento

Nem toda demanda começa no PO. O orchestrator escolhe o primeiro agente conforme intenção e estado atual. Ver `02-agent-routing-policy.md`.

## Handoff

Antes de cada handoff: atualizar `memory/` no projeto alvo e executar `self-consistency-check.prompt.md`. Ver `03-handoff-protocol.md`.

## Documentação relacionada

- `10-document-catalog.md` — obrigatório vs opcional
- `11-quality-criteria.md` — métricas de qualidade
- `12-risks-tradeoffs.md` — riscos e trade-offs
- `13-workflow-diagram.md` — fluxo Mermaid completo

## Proibições

- Não gravar estado de entrega neste repositório workflow.
- Não iniciar desenvolvimento sem stack definida e dupla aprovação (architect + techlead).
- Não ignorar `BLOCKED` em gates — retornar ao refinamento.
- Não avançar etapa com requisito ambíguo sem critério de aceite testável.
