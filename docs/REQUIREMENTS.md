# Agentic Workflow — Requisitos e estrutura

Sistema agentic workflow para desenvolvimento backend com GitHub Copilot / VS Code / Cursor. Foco: backend (.NET, Azure Functions, Workers, SQL Server).

## Princípios arquiteturais

1. **Workflow stateless** — o repositório do workflow não mantém estado de nenhuma operação em andamento ou concluída.
2. **Dois projetos no workspace** — ao usar a esteira, o workspace contém:
   - **Projeto workflow** — motor da esteira: políticas, agentes, prompts, skills, instructions e **apenas templates** de estado.
   - **Projeto alvo** — aplicação a construir ou refatorar; todo estado operacional fica em `/<projeto-alvo>/.github/`.
3. **Bootstrap obrigatório** — a sessão só começa após o agente (via orchestrator) instanciar artefatos no projeto alvo a partir dos templates (memory, evidence, BMAD, stack, gates, etc.).
4. **Gate de stack** — nenhum agente (exceto orchestrator/bootstrap) prossegue sem `/.github/stack.md` (no projeto alvo) com `status: defined`.
5. **Entrada pelo orchestrator** — nem toda atividade começa no PO; o orchestrator classifica o trabalho e roteia (refino de história, arquitetura, implementação, etc.).
6. **Gate de aprovação** — desenvolvimento só após `/.github/gates/architect-approval.md` e `/.github/gates/techlead-approval.md` com `status: APPROVED` (conceito equivalente ao de aprovação formal de arquitetura e de tech lead); bloqueios de segurança/fragilidade exigem retorno ao refinamento.
7. **Memória antes do handoff** — cada etapa concluída persiste estado no projeto alvo e executa self-consistency antes do handoff.

---

## 1. Estrutura do projeto workflow (somente templates e motor)

Raiz sugerida: repositório `IA-Agentic` (ou nome equivalente).

```
workflow/
  README.md
  workflow/
    00-agentic-workflow-overview.md
    01-bmad-lifecycle.md
    02-agent-routing-policy.md
    03-handoff-protocol.md
    04-memory-policy.md
    05-evidence-trail-policy.md
    06-validation-policy.md
    07-anti-hallucination-policy.md
    08-blocker-and-escalation-policy.md
    09-approval-gates-policy.md
    10-document-catalog.md
    11-quality-criteria.md
    12-risks-tradeoffs.md
    13-workflow-diagram.md

  agents/
    orchestrator-agent.md          # entrada única; classifica e roteia
    po-agent.md
    architect-agent.md
    techlead-agent.md
    backend-developer-agent.md
    reviewer-agent.md
    security-agent.md
    database-agent.md
    test-agent.md
    devops-agent.md
    memory-agent.md

  prompts/
    bootstrap-target-project.prompt.md
    create-bmad-plan.prompt.md
    decompose-atomic-tasks.prompt.md
    implement-backend-api.prompt.md
    implement-azure-function.prompt.md
    implement-worker.prompt.md
    review-pr.prompt.md
    review-sql.prompt.md
    generate-tests.prompt.md
    update-memory.prompt.md
    validate-evidence-trail.prompt.md
    self-consistency-check.prompt.md

  skills/
    backend-api-skill.md
    azure-function-skill.md
    worker-skill.md
    sql-review-skill.md
    test-generation-skill.md
    observability-skill.md
    error-handling-skill.md
    resiliency-skill.md
    security-skill.md

  instructions/
    backend-api.instructions.md
    azure-functions.instructions.md
    workers.instructions.md
    testing.instructions.md
    sql-performance.instructions.md
    security.instructions.md
    logging-observability.instructions.md
    error-handling.instructions.md
    dependency-injection.instructions.md
    configuration.instructions.md

  templates/                       # cópia para o projeto alvo no bootstrap
    stack.md.template
    workflow-state.md.template
    gates/
      architect-approval.md.template
      techlead-approval.md.template
    memory/
      memory.md.template
      decision-memory.md.template
      task-memory.md.template
      project-facts.md.template
      unresolved-questions.md.template
      validation-history.md.template
      contradiction-log.md.template
    bmad/
      business-brief-template.md
      model-analysis-template.md
      architecture-plan-template.md
      decision-log-template.md
      execution-plan-template.md
    evidence/
      evidence-trail-template.md
      source-map-template.md
      validation-report-template.md
      command-execution-report-template.md
      confidence-score-template.md
      blocker-declaration-template.md
    adr/
      adr-template.md
      adr-index.md
    diagrams/
      context-flow-template.md
      agent-handoff-flow-template.md
      backend-request-flow-template.md
      azure-function-flow-template.md

  scripts/                         # templates de validação (copiados ao alvo)
    validate-solution.sh
    validate-solution.ps1
    run-tests.sh
    run-tests.ps1
    check-format.sh
    check-format.ps1
    check-stack-defined.ps1
    check-stack-defined.sh
    check-memory-consistency.ps1
    check-evidence-trail.ps1
    check-approval-gates.ps1

  copilot/
    copilot-instructions.md        # referência Copilot no repo workflow
```

**Proibido no projeto workflow:** arquivos de memory/evidence/BMAD preenchidos com dados de uma entrega real.

---

## 2. Estrutura instanciada no projeto alvo (estado operacional)

Criada/atualizada pelo **bootstrap** no início de cada uso da esteira:

```
/<projeto-alvo>/.github/
  stack.md                         # obrigatório; status: draft | defined
  workflow-state.md                # tipo: feature | refactor | bugfix; fase atual
  gates/
    architect-approval.md          # APPROVED | BLOCKED + bloqueios
    techlead-approval.md
  memory/
    memory.md
    decision-memory.md
    task-memory.md
    project-facts.md
    unresolved-questions.md
    validation-history.md
    contradiction-log.md
  bmad/                            # instâncias preenchidas por agentes
  evidence/
  adr/
  diagrams/
  scripts/                         # cópia dos scripts de validação
  copilot-instructions.md          # aponta para stack e gates do próprio repo
  instructions/                    # subset Copilot (espelho ou symlink lógico)
  prompts/                         # prompts operacionais no contexto do alvo
```

---

## 3. Fluxo resumido

```mermaid
flowchart TD
  Start[Instrução inicial ao orchestrator] --> Boot[Bootstrap no projeto alvo]
  Boot --> Stack{stack.md defined?}
  Stack -->|não| FillStack[Preencher stack / usuário valida]
  FillStack --> Stack
  Stack -->|sim| Route[Orchestrator roteia por intenção]
  Route --> PO[PO / refinamento]
  Route --> Arch[Architect]
  Route --> TL[Tech Lead]
  PO --> Arch
  Arch --> GateA{architect APPROVED?}
  GateA -->|BLOCKED| Refine[Refinamento requisitos]
  Refine --> PO
  GateA -->|APPROVED| TL
  TL --> GateT{techlead APPROVED?}
  GateT -->|BLOCKED| Refine
  GateT -->|APPROVED| Mem[Persistir memory + self-consistency]
  Mem --> Dev[Backend Developer]
  Dev --> Review[Reviewer / testes / scripts]
```

---

## 4. Responsabilidades-chave

| Componente | Responsabilidade |
|------------|------------------|
| **orchestrator-agent** | Entrada única; classifica feature/refactor/bugfix; dispara bootstrap; roteia agentes; valida gates antes de avançar. |
| **po-agent** | Refino de história/negócio e artefatos BMAD iniciais (quando roteado). |
| **architect-agent** | Plano arquitetural; emite APPROVED/BLOCKED; bloqueios de segurança/fragilidade não tolerados. |
| **techlead-agent** | Plano de execução técnico; mesma política de aprovação; alinhado à stack. |
| **backend-developer-agent** | Só após stack defined + ambas aprovações. |
| **memory-agent** | Atualização de memory no projeto alvo; suporte ao self-consistency. |
| **templates/** | Moldes copiados uma vez por sessão/entrega (idempotente se arquivo já existir, política em overview). |

---

## 5. Gates obrigatórios (hard stop)

1. `stack.md` → `status: defined` (runtime, framework, DB, testes, observabilidade, deploy).
2. `gates/architect-approval.md` → `APPROVED`.
3. `gates/techlead-approval.md` → `APPROVED`.
4. Antes de cada handoff: memory atualizada + `self-consistency-check` = pass (ou escalação documentada).

Scripts: `check-stack-defined.*`, `check-approval-gates.ps1`, `check-memory-consistency.ps1` rodam no **projeto alvo**.

---

## 6. Fases de implementação (referência)

- **Fase 1:** overview, routing, approval gates, orchestrator, bootstrap, stack template.
- **Fase 2:** handoff, memory policy, self-consistency prompt.
- **Fase 3+:** demais agentes, BMAD, evidence, scripts, Copilot no alvo.

Documentos detalhados por fase: `Fase01.md` … `Fase11.md`.
