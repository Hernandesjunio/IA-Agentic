# 12 — Riscos, trade-offs e simplificações

## Decisões arquiteturais (justificativa)

| Decisão | Por quê | Trade-off |
|---------|---------|-----------|
| Workflow stateless | Evita vazamento de contexto entre projetos/clientes | Bootstrap repetido por sessão |
| Estado em `/<alvo>/.github/` | Copilot/VS Code leem `.github` nativamente | Duplicação de instructions/prompts no alvo |
| Orchestrator como entrada única | Roteamento consistente; evita “pular” gates | Latência extra vs ir direto ao dev |
| Gates architect + techlead | Reduz código prematuro e débito | Mais etapas antes da primeira linha de código |
| Templates idempotentes no bootstrap | Não destruir estado de entrega em andamento | Manifest e regras de merge mais complexos |

## Riscos

| Risco | Mitigação |
|-------|-----------|
| Agente marca APPROVED sem critério | Templates de gate com checklist; scripts; user as validation |
| Memory desatualizada | Self-consistency obrigatório; `memory-agent` |
| Drift workflow ↔ alvo | `bootstrap-manifest.md`; versão em `workflow-state.md` |
| Muitos agentes na fase 1 | Catálogo marca opcionais; Fase 1 só 6 agentes core |
| Scripts aprovam sem validar | Fail-closed, skip explícito com evidence e `validate-solution` amplo |
| Métricas divergentes dos scripts | Templates e coleta usam o mesmo contrato de memory/evidence |
| Agent safety implícita | Fail-closed, allowlist quando aplicável e audit trail append-only |
| Scripts falham em stack não-.NET | `stack.md` documenta comandos customizados; scripts adaptáveis por variável |

## Simplificações aceitas (fase 1)

- Sem `context-discovery-agent` separado — papel absorvido por PO + `project-facts` + evidence
- Diagramas Mermaid mínimos no template; fluxo completo em `13-workflow-diagram.md`
- Skills/instructions genéricos .NET; especialização por fase
- MCP não integrado no motor (uso manual via IDE)

## Quando revisar

- Após 3 entregas reais: revisar métricas em `11-quality-criteria.md`
- Se retrabalho &gt; baseline: endurecer gates ou enriquecer BMAD brief
