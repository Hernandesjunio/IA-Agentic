# AGENTS.md — IA-Agentic

Mapa operacional para agentes de IA (Cursor, Copilot, MCP). Este repositório é o **motor stateless** da esteira; estado de entregas vive no **projeto alvo** em `/.github/`.

**Manutenção:** ao alterar agents, skills, prompts, policies ou templates, aplique `workflow/skills/agents-skill.md` e atualize este arquivo com patch mínimo.

---

## Project Overview

- **Objetivo:** esteira agentic para desenvolvimento backend (.NET API, Azure Functions, Workers, SQL Server).
- **Modelo:** dois projetos no workspace — `IA-Agentic` (motor) + projeto alvo (aplicação).
- **Entrada:** sempre pelo `workflow/agents/orchestrator-agent.md`.
- **Requisitos:** `docs/REQUIREMENTS.md` · roadmap: `docs/Fase01.md` … `docs/Fase11.md`.

---

## Repository Structure

| Caminho | Conteúdo |
|---------|----------|
| `workflow/workflow/` | Políticas 00–13 (overview, BMAD, routing, handoff, memory, evidence, validation, gates, catálogo, qualidade, riscos, diagrama) |
| `workflow/agents/` | Definições de agentes core e especialistas |
| `workflow/prompts/` | Prompts reutilizáveis |
| `workflow/skills/` | Skills por domínio técnico |
| `workflow/instructions/` | Instruções Copilot/IDE por área |
| `workflow/templates/` | Moldes copiados ao alvo no bootstrap (BMAD, memory, evidence, gates, ADR, diagrams) |
| `workflow/scripts/` | Scripts de validação (copiados ao alvo) |
| `workflow/scripts/tests/` | Testes de contrato (BATS / Pester) dos scripts em `workflow/scripts/` |
| `workflow/copilot/` | Instruções de referência do repo workflow |
| `README.md` | Visão geral do repositório, início rápido e testes dos scripts de workflow |
| `docs/` | REQUIREMENTS, Prompt, fases de implementação |
| `.cursor/rules/` | Regras do IDE (ex.: conventional commits) |

**Estado operacional (projeto alvo):** `/.github/stack.md`, `/.github/workflow-state.md`, `/.github/gates/`, `/.github/memory/`, `/.github/bmad/`, `/.github/evidence/`, `/.github/adr/`, `/.github/scripts/`, `/.github/prompts/`, `/.github/instructions/`, `/.github/skills/`.

Mapa de bootstrap: `workflow/templates/bootstrap-manifest.md`.

---

## Core Workflow

1. Abrir workspace com este repo + **projeto alvo**.
2. Iniciar pelo **orchestrator** — classificar `feature` | `refactor` | `bugfix`.
   - Quando a demanda for **ampla**, **ambígua** ou **multi-etapa**, classificar complexidade com `workflow/skills/complexity-classification-skill.md` (para decidir se precisa de spike/ADR/especialistas).
3. **Bootstrap** se `/.github/` incompleto: `workflow/prompts/bootstrap-target-project.prompt.md`.
4. Definir `/.github/stack.md` com `status: defined` antes de implementar.
5. **BMAD** no alvo (sequência): business brief → model analysis → architecture plan → decision log → execution plan. Ver `workflow/workflow/01-bmad-lifecycle.md` e `workflow/prompts/create-bmad-plan.prompt.md`.
6. Obter `status: APPROVED` em `/.github/gates/architect-approval.md` e `/.github/gates/techlead-approval.md` antes de codar (política: `workflow/workflow/09-approval-gates-policy.md`).
7. **Handoff:** atualizar memory, registrar evidence, self-consistency `pass`.

**Gates (hard stop):**

| Gate | Arquivo no alvo | Condição |
|------|-----------------|----------|
| Stack | `/.github/stack.md` | `status: defined` |
| Arquitetura | `/.github/gates/architect-approval.md` | `status: APPROVED` |
| Tech lead | `/.github/gates/techlead-approval.md` | `status: APPROVED` |
| Handoff | `/.github/memory/` + self-consistency | último `self-consistency` em `/.github/memory/validation-history.md` = `pass` e sem blocker crítico `open` |

Detalhe: `workflow/workflow/00-agentic-workflow-overview.md` · roteamento: `02-agent-routing-policy.md` · catálogo: `10-document-catalog.md` · diagrama: `13-workflow-diagram.md`.

**Proibições:** não gravar estado de entrega neste repo; não implementar sem stack + dupla aprovação; não ignorar `BLOCKED` em gates.

**Piloto:** `examples/pilot-target/` — API implementada, 8 testes OK, fase `review` · exercícios `workflow/exercises/fase03-*` … `fase05-*`

## Saída esperada (definition of done)

Ao concluir uma etapa e antes do handoff, o projeto alvo deve ter (quando aplicável à fase):

- Artefatos BMAD/gates/stack atualizados e coerentes
- Memory e evidence atualizados (com `self-consistency` registrado e `pass` quando permitido avançar)
- `workflow-state.md` atualizado com fase, próximo agente e referência do último self-consistency
- Código/testes atualizados **somente quando** os gates permitirem implementação

---

## Agents

| Agente | Arquivo | Papel |
|--------|---------|-------|
| orchestrator | `workflow/agents/orchestrator-agent.md` | Entrada única, bootstrap, gates, roteamento |
| po | `workflow/agents/po-agent.md` | Negócio, business brief BMAD |
| architect | `workflow/agents/architect-agent.md` | Plano arquitetural, gate architect |
| techlead | `workflow/agents/techlead-agent.md` | Plano de execução, gate techlead |
| backend-developer | `workflow/agents/backend-developer-agent.md` | Implementação (após gates) |
| reviewer | `workflow/agents/reviewer-agent.md` | Revisão de código/PR |
| database | `workflow/agents/database-agent.md` | SQL e modelo de dados |
| security | `workflow/agents/security-agent.md` | Segurança |
| test | `workflow/agents/test-agent.md` | Testes |
| memory | `workflow/agents/memory-agent.md` | Persistência de memory |
| devops | `workflow/agents/devops-agent.md` | CI/CD e infra |

Roteamento e pré-condições: `workflow/workflow/02-agent-routing-policy.md`. Índice e frontmatter `handoff` (hints): `workflow/agents/README.md`.

---

## Skills

| Skill | Arquivo |
|-------|---------|
| maintain AGENTS.md | `workflow/skills/agents-skill.md` |
| complexity classification | `workflow/skills/complexity-classification-skill.md` |
| backend API | `workflow/skills/backend-api-skill.md` |
| Azure Functions | `workflow/skills/azure-function-skill.md` |
| workers | `workflow/skills/worker-skill.md` |
| SQL review | `workflow/skills/sql-review-skill.md` |
| test generation | `workflow/skills/test-generation-skill.md` |
| observability | `workflow/skills/observability-skill.md` |
| error handling | `workflow/skills/error-handling-skill.md` |
| resiliency | `workflow/skills/resiliency-skill.md` |
| security | `workflow/skills/security-skill.md` |

---

## Prompts

| Prompt | Arquivo |
|--------|---------|
| bootstrap projeto alvo | `workflow/prompts/bootstrap-target-project.prompt.md` |
| pacote BMAD | `workflow/prompts/create-bmad-plan.prompt.md` |
| self-consistency | `workflow/prompts/self-consistency-check.prompt.md` |
| tarefas atômicas | `workflow/prompts/decompose-atomic-tasks.prompt.md` |
| implement backend API | `workflow/prompts/implement-backend-api.prompt.md` |
| implement Azure Function | `workflow/prompts/implement-azure-function.prompt.md` |
| implement worker | `workflow/prompts/implement-worker.prompt.md` |
| review PR | `workflow/prompts/review-pr.prompt.md` |
| review SQL | `workflow/prompts/review-sql.prompt.md` |
| generate tests | `workflow/prompts/generate-tests.prompt.md` |
| update memory | `workflow/prompts/update-memory.prompt.md` |
| validate evidence | `workflow/prompts/validate-evidence-trail.prompt.md` |

---

## Instructions

Instruções por área (Copilot/IDE): `workflow/instructions/`

- `backend-api.instructions.md`
- `azure-functions.instructions.md`
- `workers.instructions.md`
- `sql-performance.instructions.md`
- `security.instructions.md`
- `testing.instructions.md`
- `logging-observability.instructions.md`
- `error-handling.instructions.md`
- `dependency-injection.instructions.md`
- `configuration.instructions.md`

No projeto alvo: cópia em `/.github/instructions/` após bootstrap.

---

## Memory Policy

- **Política:** `workflow/workflow/04-memory-policy.md`
- **Local:** `/<projeto-alvo>/.github/memory/`
- **Templates:** `workflow/templates/memory/*.md.template`
- **Regras:** atualizar antes de cada handoff; não inferir fatos sem evidence; contradições em `contradiction-log.md`.

Arquivos: `memory.md`, `decision-memory.md`, `task-memory.md`, `project-facts.md`, `unresolved-questions.md`, `validation-history.md`, `contradiction-log.md`.

Regras práticas:

- **Fatos que impactam implementação** devem ir em `project-facts.md` com **Fonte** (evidence/código/docs/usuário); `memory.md` é contexto operacional resumido.
- **Conflito entre fontes**: registrar em `contradiction-log.md`, declarar blocker em `unresolved-questions.md` e não fazer handoff enquanto o último `self-consistency` não estiver `pass`.

---

## Handoff Policy

- **Política:** `workflow/workflow/03-handoff-protocol.md`
- **Antes do handoff:** memory → evidence (se aplicável) → `self-consistency-check.prompt.md` → `check-handoff-consistency` (quando disponível) → `workflow-state.md`
- **Critério:** último `self-consistency` em `validation-history.md` com `pass` (necessário, não suficiente — spot-check humano nas primeiras execuções)
- **Parar se:** gate insatisfeito, `BLOCKED`, self-consistency `fail`, requisito ambíguo ou blocker crítico `open`

---

## Evidence Policy

- **Política:** `workflow/workflow/05-evidence-trail-policy.md`
- **Local:** `/<projeto-alvo>/.github/evidence/`
- **Templates:** `workflow/templates/evidence/`
- **Registrar:** comandos, fontes consultadas, resultados de validação, confidence score em inferências
- **Anti-alucinação:** `workflow/workflow/07-anti-hallucination-policy.md`

---

## Validation Scripts

Executar no **projeto alvo** (`/.github/scripts/`, cópia de `workflow/scripts/`):

| Script | Uso |
|--------|-----|
| `check-stack-defined` | Stack com `status: defined` |
| `check-approval-gates` | Gates architect/techlead (`APPROVED` + `approved_by: human`) |
| `check-bmad-completeness` | Preenchimento mínimo BMAD |
| `check-memory-consistency` | Consistência de memory |
| `check-handoff-consistency` | Handoff: memory + `workflow-state` alinhados |
| `check-evidence-trail` | Trilha de evidence |
| `build-solution` | Build .NET (quando aplicável) |
| `validate-solution` | Orquestra validações essenciais |
| `run-tests` | Testes |
| `check-format` | Formatação |
| `collect-workflow-metrics` | Relatório experimentos A–E (Fase 11) |

Política completa: `workflow/workflow/06-validation-policy.md`. Experimentos: `workflow/experiments/`. Versões `.sh` e `.ps1` disponíveis.

Regra prática:

- Preferir scripts do projeto alvo para validações e rotinas repetíveis; se usar comando ad-hoc, registrar comando e resultado em `/.github/evidence/`.

---

## Backend Rules

- Seguir **instructions** e **skills** do domínio da tarefa (API, Functions, Workers, SQL).
- Stack técnica definida em `/.github/stack.md` antes de arquitetura/implementação.
- ADRs no alvo: `workflow/templates/adr/` → `/.github/adr/`.
- Diagramas: `workflow/templates/diagrams/`.
- Qualidade e riscos: `workflow/workflow/11-quality-criteria.md`, `12-risks-tradeoffs.md`.
- Bloqueios e escalação: `08-blocker-and-escalation-policy.md`.

---

## Maintenance Rules

1. **AGENTS.md:** patch mínimo; não duplicar políticas — referenciar arquivos fonte.
2. **Skill:** `workflow/skills/agents-skill.md` — validar contra artefatos reais antes de alterar.
3. **Conteúdo sem fonte:** marcar `Status: Not verified`.
4. **Commits** (quando solicitado): Conventional Commits — `.cursor/rules/conventional-commits.mdc`.
5. **Catálogo obrigatório vs opcional:** `workflow/workflow/10-document-catalog.md`.
6. **Copilot (repo workflow):** `workflow/copilot/copilot-instructions.md`.

---

## BMAD (Fase 2)

Templates em `workflow/templates/bmad/` — instanciados no alvo via bootstrap:

| Template | Agente típico |
|----------|----------------|
| `business-brief-template.md` | po-agent |
| `model-analysis-template.md` | po / architect |
| `architecture-plan-template.md` | architect-agent |
| `decision-log-template.md` | architect / techlead |
| `execution-plan-template.md` | techlead-agent |

Lifecycle: `workflow/workflow/01-bmad-lifecycle.md`.
