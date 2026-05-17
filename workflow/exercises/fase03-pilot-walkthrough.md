# Exercício Fase 3 — agentes core no piloto

Projeto alvo: `examples/pilot-target/`  
Motor: raiz `IA-Agentic/`

## Objetivo

Percorrer a esteira com os 6 agentes core, validando gates, memory e evidence sem implementar código de produção no piloto (opcional: criar stub mínimo da API fora de `.github/`).

## Pré-requisitos

- Workspace com `IA-Agentic` + `examples/pilot-target`
- `.github/` já bootstrapped (ver `evidence/bootstrap-report.md`)

---

## Etapa 1 — Orchestrator

**Agente:** `workflow/agents/orchestrator-agent.md`  
**Prompt:** `workflow/prompts/bootstrap-target-project.prompt.md` (se necessário)

1. Classificar trabalho: `feature` (cadastro de clientes).
2. Confirmar `stack.md` → `defined`.
3. Rodar `examples/pilot-target/.github/scripts/check-stack-defined.sh` (ou `.ps1`).
4. Atualizar `workflow-state.md`: fase `refine`, agente `po-agent`.
5. Handoff para PO.

**Saída esperada:** `workflow-state.md` + pacote com caminho do alvo.

---

## Etapa 2 — PO

**Agente:** `workflow/agents/po-agent.md`  
**Prompt:** `workflow/prompts/create-bmad-plan.prompt.md`

1. Completar `bmad/business-brief-template.md` (já parcial no piloto).
2. Se domínio exigir: esboçar `bmad/model-analysis-template.md`.
3. Atualizar `memory/unresolved-questions.md` se houver dúvidas.
4. Solicitar **memory-agent** ou executar `update-memory.prompt.md`.
5. **Self-consistency:** `self-consistency-check.prompt.md` → `validation-history.md` = `pass`.
6. Handoff para architect.

---

## Etapa 3 — Architect

**Agente:** `workflow/agents/architect-agent.md`  
**Pré:** stack `defined`

1. Preencher `bmad/architecture-plan-template.md` (componentes API, SQL, segurança básica).
2. Registrar decisões em `bmad/decision-log-template.md`.
3. Emitir gate: `gates/architect-approval.md` → `APPROVED` ou `BLOCKED`.
4. Se `BLOCKED`: listar bloqueios na tabela do gate; parar até refinamento.
5. Memory + self-consistency → handoff techlead.

---

## Etapa 4 — Tech Lead

**Agente:** `workflow/agents/techlead-agent.md`  
**Pré:** architect `APPROVED`

1. Preencher `bmad/execution-plan-template.md`.
2. Decompor tarefas: `decompose-atomic-tasks.prompt.md` → `memory/task-memory.md`.
3. Emitir gate: `gates/techlead-approval.md` → `APPROVED` ou `BLOCKED`.
4. Memory + self-consistency → handoff developer.

---

## Etapa 5 — Backend Developer (opcional no piloto)

**Agente:** `workflow/agents/backend-developer-agent.md`  
**Pré:** ambos gates `APPROVED`

1. Verificar hard stop: `check-approval-gates`.
2. Implementar fora de `.github/` (ex.: `src/Api/` no piloto) conforme `task-memory.md`.
3. Registrar evidence: build/test em `evidence/command-execution-report-template.md`.
4. Atualizar `workflow-state.md`: fase `develop` ou `review`.

---

## Etapa 6 — Memory (transversal)

**Agente:** `workflow/agents/memory-agent.md`  
**Política:** `workflow/workflow/04-memory-policy.md`

Executar antes de **cada** handoff:

1. Sincronizar `memory/*.md` com gates, BMAD e evidence.
2. Rodar self-consistency; em falha, `contradiction-log.md` e escalar.

---

## Validação final

No root `examples/pilot-target/`:

```bash
.github/scripts/check-stack-defined.sh
.github/scripts/check-approval-gates.sh
.github/scripts/check-memory-consistency.sh
```

Registrar resultado em `evidence/validation-report-template.md`.

## Critério de sucesso

- Todos os agentes core exercitados com handoff documentado.
- Gates architect/techlead com status explícito.
- Última linha `self-consistency | pass` em `memory/validation-history.md`.
- Nenhum blocker crítico `open` em `memory/unresolved-questions.md`.
- Evidence trail com fontes e comandos (se developer executado).
