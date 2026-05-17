# 10 — Document catalog (obrigatório vs opcional)

## Projeto workflow (motor — stateless)

### Obrigatórios

| Documento | Responsabilidade |
|-----------|------------------|
| `workflow/00-agentic-workflow-overview.md` | Modelo dois projetos, gates, proibições |
| `workflow/02-agent-routing-policy.md` | Quem aciona quem; rotas sem PO primeiro |
| `workflow/03-handoff-protocol.md` | Memory + self-consistency antes de handoff |
| `workflow/09-approval-gates-policy.md` | Stack, architect, techlead APPROVED/BLOCKED |
| `agents/orchestrator-agent.md` | Entrada única, bootstrap, roteamento |
| `agents/architect-agent.md` | Plano + gate architect |
| `agents/techlead-agent.md` | Execução + gate techlead |
| `prompts/bootstrap-target-project.prompt.md` | Instanciar `.github/` no alvo |
| `prompts/self-consistency-check.prompt.md` | Validação pré-handoff |
| `templates/stack.md.template` | Stack técnica (gate) |
| `templates/bootstrap-manifest.md` | Mapa de cópia para o alvo |
| `templates/gates/*.template` | Aprovações formais |
| `scripts/check-stack-defined.*` | Validação objetiva de stack |

### Opcionais (fase posterior)

| Documento | Quando usar |
|-----------|-------------|
| `agents/reviewer-agent.md` … `devops-agent.md` | Após fluxo mínimo estável |
| `workflow/01-bmad-lifecycle.md` | Demandas com pacote BMAD completo |
| `skills/*`, `instructions/*` | Por workload (.NET API, Functions, etc.) |
| `prompts/implement-*.prompt.md` | Durante implementação |
| `workflow/12-risks-tradeoffs.md` | Referência de decisão |

---

## Projeto alvo (estado operacional — `/.github/`)

### Obrigatórios (após bootstrap)

| Documento | Responsabilidade |
|-----------|------------------|
| `stack.md` | Stack técnica; `status: defined` antes de implementar |
| `workflow-state.md` | Fase, tipo de trabalho, agente atual |
| `gates/architect-approval.md` | APPROVED/BLOCKED arquitetura |
| `gates/techlead-approval.md` | APPROVED/BLOCKED plano técnico |
| `memory/memory.md` | Resumo da sessão |
| `memory/validation-history.md` | Self-consistency e validações |
| `memory/project-facts.md` | Ground truth verificado |
| `scripts/check-stack-defined.*` | Cópia do workflow |

### Obrigatórios por etapa

| Etapa | Documentos |
|-------|------------|
| Refino negócio | `bmad/business-brief-template.md` (preenchido) |
| Arquitetura | `bmad/architecture-plan-template.md`, gate architect |
| Plano técnico | `bmad/execution-plan-template.md`, `memory/task-memory.md`, gate techlead |
| Implementação | `evidence/evidence-trail-template.md`, command reports |
| Handoff | Atualização memory + último `self-consistency | pass` em `validation-history.md` |

### Opcionais no alvo

| Documento | Quando usar |
|-----------|-------------|
| `bmad/model-analysis-template.md` | Domínio/dados complexos |
| `adr/*` | Decisões estruturais |
| `diagrams/*` | Fluxos Mermaid da entrega |
| `memory/contradiction-log.md` | Quando houver conflito de fontes |
| `evidence/confidence-score-template.md` | Inferências com incerteza |
| `evidence/blocker-declaration-template.md` | Bloqueio formal fora de gate |

---

## Separação de tipos (Prompt.md)

| Tipo | Local workflow | Local alvo |
|------|----------------|------------|
| **Agent** | `agents/*.md` | — |
| **Prompt** | `prompts/*.md` | `prompts/*.md` (cópia operacional) |
| **Skill** | `skills/*.md` | — |
| **Instruction** | `instructions/*.md` | `instructions/*.md` (cópia) |
| **Template** | `templates/**` | Instância preenchida em `.github/` |
| **Memory (instância)** | — | `memory/*.md` |
| **Evidence (instância)** | — | `evidence/*.md` |
