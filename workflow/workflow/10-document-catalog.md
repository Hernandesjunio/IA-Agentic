# 10 — Document catalog (obrigatório vs opcional)

## Projeto workflow (motor — stateless)

### Núcleo mínimo de bootstrap e controle

| Documento | Responsabilidade |
|-----------|------------------|
| `workflow/00-agentic-workflow-overview.md` | Modelo dois projetos, gates, proibições |
| `workflow/02-agent-routing-policy.md` | Quem aciona quem; rotas sem PO primeiro |
| `workflow/03-handoff-protocol.md` | Memory + self-consistency antes de handoff |
| `workflow/04-memory-policy.md` | Contrato de memory e histórico de validação |
| `workflow/05-evidence-trail-policy.md` | Evidence mínima verificável |
| `workflow/06-validation-policy.md` | Scripts e validações por etapa |
| `workflow/09-approval-gates-policy.md` | Stack, architect, techlead APPROVED/BLOCKED |
| `agents/orchestrator-agent.md` | Entrada única, bootstrap, roteamento |
| `prompts/bootstrap-target-project.prompt.md` | Instanciar `.github/` no alvo |
| `prompts/self-consistency-check.prompt.md` | Validação pré-handoff |
| `prompts/update-memory.prompt.md` | Atualização de memory antes do handoff |
| `templates/stack.md.template` | Stack técnica (gate) |
| `templates/bootstrap-manifest.md` | Mapa de cópia para o alvo |
| `templates/gates/*.template` | Aprovações formais |
| `scripts/check-stack-defined.*` | Validação objetiva de stack |

### Núcleo BMAD

| Documento | Responsabilidade |
|-----------|------------------|
| `workflow/01-bmad-lifecycle.md` | Ciclo BMAD |
| `agents/po-agent.md` | Refino de negócio e brief |
| `agents/architect-agent.md` | Plano + gate architect |
| `agents/techlead-agent.md` | Plano técnico + gate techlead |
| `templates/bmad/*.md` | Brief, análise, arquitetura, decisões e execução |
| `prompts/create-bmad-plan.prompt.md` | Criação/atualização do pacote BMAD |
| `prompts/decompose-atomic-tasks.prompt.md` | Task-memory e decomposição |

### Núcleo de implementação

| Documento | Responsabilidade |
|-----------|------------------|
| `agents/backend-developer-agent.md` | Implementação após gates |
| `agents/memory-agent.md` | Persistência de memory e self-consistency |
| `prompts/implement-backend-api.prompt.md` | Implementação API |
| `prompts/implement-azure-function.prompt.md` | Implementação Azure Functions |
| `prompts/implement-worker.prompt.md` | Implementação Worker |
| `prompts/generate-tests.prompt.md` | Geração/complemento de testes |
| `scripts/validate-solution.*`, `run-tests.*`, `check-format.*` | Validação técnica |

### Opcionais por especialidade

| Documento | Quando usar |
|-----------|-------------|
| `agents/reviewer-agent.md` | Revisão de código/PR |
| `agents/security-agent.md` | Segurança, auth, secrets, SAST/CodeQL |
| `agents/database-agent.md` | SQL, modelo de dados e performance |
| `agents/test-agent.md` | Estratégia e execução de testes |
| `agents/devops-agent.md` | CI/CD, artefatos e ambientes |
| `skills/*`, `instructions/*` | Por workload (.NET API, Functions, Workers, SQL, segurança) |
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
| **Prompt** | `prompts/*.prompt.md` | `prompts/*.prompt.md` (cópia operacional) |
| **Skill** | `skills/*.md` | — |
| **Instruction** | `instructions/*.md` | `instructions/*.md` (cópia) |
| **Template** | `templates/**` | Instância preenchida em `.github/` |
| **Memory (instância)** | — | `memory/*.md` |
| **Evidence (instância)** | — | `evidence/*.md` |
