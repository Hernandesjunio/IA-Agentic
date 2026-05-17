# Pré-validação conceitual — Agentic Workflow autêntico (IA-Agentic)

**Objetivo:** simular o fluxo descrito em `README.md`, `AGENTS.md` e políticas correlatas, sem instanciar artefatos no projeto alvo, para avaliar se o desenho atende a um **workflow agentic autêntico** (multi-agente, estado explícito, gates, trilha de evidence, anti-alucinação declarada e critérios de parada).

**Método:** cada passo abaixo foi interpretado a partir dos ficheiros lidos; onde havia tensão entre documentos, regista-se como **item de dificuldade** com **revalidação** (gargalo real vs ambiguidade, erro de leitura ou expectativa irrealista).

**Fontes principais:** `README.md`, `AGENTS.md`, `docs/REQUIREMENTS.md`, `workflow/workflow/00–09,13`, `workflow/agents/orchestrator-agent.md`, `workflow/agents/backend-developer-agent.md`, `workflow/prompts/self-consistency-check.prompt.md`, `workflow/skills/complexity-classification-skill.md`, `workflow/workflow/10-document-catalog.md`.

---

## 1. Trilha passo a passo (simulação do fluxo normativo)

| Passo | O que o documento manda | Interpretação na simulação |
|-------|-------------------------|----------------------------|
| 1 | Entrada única pelo `orchestrator-agent` (`00`, `02`, `orchestrator-agent.md`). | O utilizador não “fala” diretamente com o developer como entrada da esteira; o orchestrator classifica e roteia. |
| 2 | Classificar trabalho: `feature` \| `refactor` \| `bugfix` (`00`, `orchestrator-agent`). | Determina a rota inicial (PO opcional, architect, techlead ou atalhos descritos em `02`). |
| 3 | Se demanda ampla/ambígua/multi-etapa → `complexity-classification-skill.md` (`02`, `orchestrator-agent`). | Na simulação, isto é um **marco explícito** antes de decomposição ou plano; sem isto, o fluxo admite risco de sub-classificação. |
| 4 | Bootstrap se `/.github/` incompleto (`README`, `AGENTS`, `orchestrator-agent` fluxo 3). | Estado operacional nasce no **projeto alvo**; o motor permanece stateless. |
| 5 | `stack.md` deve atingir `status: defined` antes de implementação (`09`, `00`, `backend-developer-agent`). | Enquanto `draft`, a simulação **para** no refinamento com utilizador (`orchestrator-agent` critérios de parada). |
| 6 | BMAD no alvo na sequência sugerida (`01`, `AGENTS`). | `business-brief` → `model-analysis` (opcional por catálogo) → `architecture-plan` → `decision-log` → `execution-plan`. |
| 7 | Gates: architect e techlead `APPROVED` antes de `backend-developer-agent` (`09`, `02`, `backend-developer-agent`). | Qualquer `BLOCKED` força retorno a refinamento; **proibido** rotear developer (`02`). |
| 8 | Antes de handoff: memory → evidence (se aplicável) → self-consistency → `workflow-state.md` (`03`, `AGENTS`). | O pacote de contexto para o “próximo agente” é **contratualmente** definido (caminho, estado, BMAD/gates, bloqueios, última linha de self-consistency `pass`, evidence). |
| 9 | Self-consistency: comparar memory, evidence, gates, stack, task-memory, unresolved; append em `validation-history.md`; `fail` impede handoff (`03`, `04`, `prompts/self-consistency-check.prompt.md`). | Na simulação, isto é o **principal freio semântico** entre etapas; não é um motor transacional automático. |
| 10 | Desenvolvimento: código fora de `.github/`, evidence de build/test (`backend-developer-agent`, `05`, `06`). | Pós-implementação: scripts (`validate-solution`, `run-tests`, `check-format`) e, em `phase: review`, regras extra de evidence (`05`). |
| 11 | Especialistas por disparador (`02`): reviewer, security, database, test, devops. | Fluxo paralelo ou iterativo conforme artefactos (PR, SQL, CI). |
| 12 | Validação em camadas: scripts + negative validation + utilizador + self-consistency (`06`). | Autenticidade reforçada pela **explícita** subordinação da automação à revisão agentica/humana (`06` § escopo automatizado). |

---

## 2. Cenário feliz (simulação resumida)

1. Workspace com motor + alvo; utilizador invoca orchestrator com uma **feature** clara e escopo fechado.
2. `.github/` existe ou é bootstrapado; `stack.md` passa a `defined` com validação do utilizador onde necessário.
3. PO produz/refina business brief; architect preenche plano e marca gate **APPROVED**; techlead produz execution plan, task-memory atómica, gate **APPROVED**.
4. Memory atualizada; evidence mínima coerente; self-consistency **pass** registado; `workflow-state.md` aponta para developer.
5. Developer implementa; evidence com comandos e exit codes; scripts passam; eventual reviewer; entrega com memory final coerente.

**Leitura:** o desenho **suporta** um caminho feliz completo e auditável, desde que agentes e humanos sigam as políticas.

---

## 3. Cenários de exceção (simulação)

| Cenário | Comportamento esperado (documentado) | Resultado na simulação |
|---------|--------------------------------------|-------------------------|
| `stack.md` permanece `draft` | Orchestrator para até utilizador (`orchestrator-agent`). | **Hard stop** correto; não há implementação legítima. |
| Gate architect ou techlead `BLOCKED` | Retorno a PO/utilizador; não developer (`02`, `08`, `09`). | **Hard stop** correto; ciclo de refinamento. |
| Requisito ambíguo sem aceite testável | Tratado como blocker / self-consistency `fail` (`00`, `03`, `06`, `self-consistency-check.prompt.md`). | **Hard stop** coerente com anti-alucinação (`07`). |
| Último self-consistency `fail` | Sem handoff; corrigir memory ou escalar (`03`, `04`). | **Hard stop**; risco operacional: depende de execução honesta do check. |
| Blocker crítico `open` em `unresolved-questions.md` | Impede avanço (`04`, `06`, `08`). | Alinhado com `check-memory-consistency` descrito em `06`. |
| Falha de script de validação | Bloqueio até correção ou escalação documentada (`06`). | Fail-closed explícito. |
| Complexidade `9-10` sem spike/ADR | Orchestrator para (`orchestrator-agent`); skill exige bloqueio/refinamento (`complexity-classification-skill.md`). | **Hard stop** para mudanças de alto risco. |
| Contradição memory vs evidence | Escalation e `contradiction-log.md` (`04`, `07`, `08`). | Processo definido; não automatizado. |
| Self-consistency falha 2+ vezes | Escalar ao utilizador (`08`). | Saída humana explícita. |

---

## 4. O desenho é um “Agentic Workflow autêntico”?

**Critérios usados (conceituais):**

- **Multi-agente com papéis** — Sim (`agents/*`, routing `02`).
- **Estado e decisões persistidos fora do LLM** — Sim (`.github/` memory, gates, BMAD, evidence, `workflow-state.md`).
- **Pontos de controlo explícitos (gates)** — Sim (`09`, scripts referenciados).
- **Trilha de auditoria e anti-alucinação declarados** — Sim (`05`, `07`, `project-facts`, confidence).
- **Handoff estruturado** — Sim (`03`).
- **Execução automática end-to-end do compliance semântico** — **Não**; o repositório é normativo + scripts de **integridade mínima** (`05`, `06`).

**Veredito conceptual:** o projeto descreve um **workflow agentic autêntico no plano processual e documental**, típico de **orquestração por Copilot/Cursor com disciplina humana**. Não é um **orquestrador runtime** (sem fila de tarefas, sem agente obrigatório com sandbox que impeça violações); a autenticidade **operacional** depende da aderência das sessões aos ficheiros e à execução dos scripts no alvo.

---

## 5. Itens de dificuldade — justificativa técnica e revalidação

### D1 — Enforcement semântico vs normativo

- **Observação:** `06` e `05` afirmam que scripts não substituem revisão semântica; gates `APPROVED` podem ser violados por um agente descuidado (`07` proíbe, mas não há enforcement técnico no motor).
- **Revalidação:** **Não é bug do desenho** para o modelo “motor markdown + alvo”; é **trade-off** explícito. **Gargalo:** apenas humano/revisão de PR e cultura de uso. **Não** é alucinação do leitor.

### D2 — `bugfix`: diagrama vs política de routing

- **Observação:** `02` permite “Tech Lead **ou** Developer (se gates já aprovados)”. O diagrama em `13` mostrava só `RouteB --> TLdirect --> GateT` sem o atalho quando gates já estavam `APPROVED`.
- **Revalidação:** **Ambiguidade documental** entre `13` e `02`. **Atualização:** o fluxo Mermaid em `workflow/workflow/13-workflow-diagram.md` foi alinhado com um ramo `Gates architect+techlead já APPROVED?` → `ReqCheck` (atalho para continuar sem novo ciclo tech lead quando aplicável). **Não** é gargalo conceptual de agentic workflow.

### D3 — `architect-approved` / `techlead-approved` em `REQUIREMENTS.md` vs ficheiros `gates/*`

- **Observação:** `docs/REQUIREMENTS.md` usava fraseologia “architect-approved”; o sistema real usa `gates/architect-approval.md` com `status: APPROVED`.
- **Revalidação:** **Inconsistência terminológica leve.** **Atualização:** o princípio 6 em `docs/REQUIREMENTS.md` referencia explicitamente os caminhos e o campo `status: APPROVED`.

### D4 — Papel explícito do `memory-agent` vs “qualquer agente atualiza memory”

- **Observação:** O diagrama `13` inclui nó `memory-agent: atualizar memory`; `02` diz que `memory-agent` tem pré-condição “qualquer etapa que persista estado”, mas o orchestrator não lista “chamar memory-agent” como passo rígido.
- **Revalidação:** **Ambiguidade de encenação** (agente dedicado vs responsabilidade transversal). O protocolo `03` é claro sobre **o que** persistir, não sobre **qual** sub-agente executa. **Não** é gargalo se a equipa tratar memory como responsabilidade do agente ativo + prompt `update-memory`.

### D5 — Self-consistency como processo interno ao LLM

- **Observação:** O check é um prompt; um modelo poderia registar `pass` sem diligência real.
- **Revalidação:** **Risco operacional real** em qualquer workflow baseado em LLM. **Mitigações já no desenho:** scripts estruturais (`check-memory-consistency`, `check-evidence-trail`), evidence com exit codes, política `07` fail-closed. **Conclusão:** limitação **da classe de solução**, parcialmente endereçada; não é “erro de interpretação” do revisor.

### D6 — PO “recomendado” vs “opcional” no diagrama

- **Observação:** `02` indica stack `defined` **recomendado** para BMAD completo com PO; `13` mostra `po-agent opcional`.
- **Revalidação:** **Coerência**: optionalidade do PO é compatível com recomendação de stack para BMAD “completo”. **Sem conflito lógico.**

### D7 — Dupla aprovação + self-consistency **antes** do developer (`09`)

- **Observação:** `09` exige último self-consistency `pass` **antes** de `backend-developer-agent`; `03` pede self-consistency antes de **cada** handoff. Há potencial confusão sobre quantos passes são necessários durante implementação incremental.
- **Revalidação:** **Ambiguidade menor de cadência**: o mínimo normativo para **entrar** em dev está claro; para **sub-handoffs** dentro do dev, a prática saudável é repetir `03` em marcos. **Atualização:** secção “Cadência de self-consistency na implementação” em `workflow/workflow/06-validation-policy.md` explicita entrada em dev vs marcos longos.

---

## 6. Síntese

| Dimensão | Avaliação conceptual |
|----------|----------------------|
| Autenticidade como **framework agentic** | **Alta** — papéis, estado, gates, evidence, escalação e anti-alucinação estão articulados. |
| Autenticidade como **execução infalível sem supervisão** | **Baixa por definição** — coerente com `REQUIREMENTS.md` (workflow stateless + disciplina no alvo). |
| Lacunas corrigíveis sem mudar arquitetura | Feito: alinhamento `13`↔`02` (bugfix), termos em `REQUIREMENTS.md`, cadência em `06` (D2, D3, D7). |

---

## 7. Rastreabilidade

Este documento é **só para acompanhamento** da análise conceptual; não substitui gates, memory ou evidence de qualquer projeto alvo.

**Verificação de consistência** dos ajustes documentais (eixos tipo self-consistency): ver `docs/consistency-verification-plan-adjustments.md`.
