# Workflow templates — melhorias de integridade (evidence, gates, memory)

Status: implementado (2026-05-17)  
Escopo: templates em `workflow/templates/evidence/`, `workflow/templates/gates/`, `workflow/templates/memory/`  
Data: 2026-05-17  
Objetivo: consolidar inconsistências de referência, validação automatizada e condições de criação dos artefactos, com justificativa técnica e sugestão de ajuste.

## Método

- Inventário dos ficheiros nas três pastas.
- Cruzamento com `workflow/workflow/05-evidence-trail-policy.md`, `workflow/templates/bootstrap-manifest.md`, `workflow/scripts/check-evidence-trail.*`, `workflow/scripts/check-memory-consistency.*`, `workflow/scripts/collect-workflow-metrics.sh`, prompts e catálogo `10-document-catalog.md`.

---

## Evidence (`workflow/templates/evidence/`)

### 1. `evidence-trail-template.md` — sem validação estrutural no script

**Evidência:** `05-evidence-trail-policy.md` lista o template; `check-evidence-trail.sh`/`.ps1` aplica regras detalhadas apenas a `command-execution-report-template.md`, `source-map-template.md` e `confidence-score-template.md`.

**Justificativa técnica:** O mínimo objetivo aceita qualquer `.md` em `evidence/` com conteúdo; o *trail* pode permanecer só com cabeçalho sem falha do script, enfraquecendo o append-only operacional descrito na política.

**Sugestão:** Alinhar política e código: (a) documentar explicitamente que o *trail* é validado só em revisão humana/agentica; ou (b) estender o script com parsing por cabeçalho quando houver linhas de dados em `evidence-trail-template.md`.

### 2. `validation-report-template.md` — órfão face à validação objetiva

**Evidência:** Referenciado em `review-pr.prompt.md`, `validate-evidence-trail.prompt.md` e catálogo; não há checagem de estrutura em `check-evidence-trail`.

**Justificativa técnica:** Divergência entre “obrigatório no processo” (prompts) e *enforcement* automatizado — risco de relatórios ausentes em fases críticas sem falha de CI/script local.

**Sugestão:** Definir na política 05 quando o ficheiro é obrigatório (ex.: após `validate-solution` ou review de PR); opcionalmente validar presença de conclusão `pass`/`fail` e exit codes quando `workflow-state.phase` — `review` (ou flag equivalente).

### 3. Lista de templates em `05-evidence-trail-policy.md` incompleta

**Evidência:** Secção “Templates” omite `blocker-declaration-template.md`; catálogo e prompts referem-no; scripts procuram `blocker-declaration*.md`.

**Justificativa técnica:** Fonte normativa fragmentada — agentes podem ignorar o template formal de bloqueio.

**Sugestão:** Incluir `blocker-declaration-template.md` na lista e uma linha sobre gatilhos (gate `BLOCKED`, tarefa `blocked`, política 08).

### 4. `bootstrap-manifest.md` — linha redundante para blocker

**Evidência:** `templates/evidence/*` já cobre todos os ficheiros; entrada duplicada `templates/evidence/blocker-declaration-template.md`.

**Justificativa técnica:** Redundância pode sugerir exceção de cópia ou ordem especial inexistente.

**Sugestão:** Remover a linha duplicada ou notar explicitamente “já incluído em `evidence/*`”.

### 5. `check-evidence-trail` — aviso sobre `unresolved-questions` com padrão legado

**Evidência:** Regex/`Select-String` assume número fixo de colunas; template atual tem 7 colunas (`Impacto`, etc.).

**Justificativa técnica:** Falso negativo no aviso “open sem blocker declaration”; desalinhamento com `check-memory-consistency` já baseado em cabeçalho.

**Sugestão:** Detetar `open` + impacto bloqueante com o mesmo critério que `check-memory-consistency` ou documentar o aviso como *best-effort*.

---

## Gates (`workflow/templates/gates/`)

### 6. Nomenclatura BMAD `*-template.md` nos critérios

**Evidência:** Gates apontam para `bmad/architecture-plan-template.md` e `bmad/execution-plan-template.md` — nomes que existem em `workflow/templates/bmad/` e são copiados iguais para `.github/bmad/`.

**Justificativa técnica:** Conflito cognitivo “template vs documento final”; tecnicamente os caminhos estão corretos.

**Sugestão:** Nota nas gates: “documento de trabalho no alvo até aprovação”; evolução futura opcional — renomear no alvo e atualizar referências (mudança maior, ADR).

### 7. `techlead-approval` — `run-tests` / `check-format` sem vínculo explícito ao bootstrap

**Evidência:** Critérios citam validações que assumem scripts em `.github/scripts/` após bootstrap.

**Justificativa técnica:** Projetos com bootstrap parcial referenciam artefactos inexistentes.

**Sugestão:** Bullet explícito “scripts conforme `bootstrap-manifest`” ou referência à origem em `workflow/scripts/` até cópia.

### 8. Conjunto mínimo de gates (apenas architect + techlead)

**Evidência:** Alinhado a `AGENTS.md` e `09-approval-gates-policy.md`.

**Justificativa técnica:** Não há templates órfãos na pasta; extensão futura (ex.: gate segurança) exigiria novo template + `check-approval-gates` + manifest.

**Sugestão:** Manter; registar no documento de melhoria global quando novo gate for introduzido.

---

## Memory (`workflow/templates/memory/`)

### 9. `memory.md.template` — links rápidos incompletos

**Evidência:** Menciona `workflow-state.md` no texto; links só stack, gates, BMAD. Handoff e self-consistency dependem de `validation-history.md`, `evidence/`, `project-facts.md`.

**Justificativa técnica:** Mapa de sessão incompleto aumenta risco de saltar ficheiros obrigatórios ao handoff.

**Sugestão:** Acrescentar `../workflow-state.md`, `validation-history.md`, `unresolved-questions.md`, `task-memory.md`, `../evidence/` (caminhos relativos a `memory/`).

### 10. `unresolved-questions.md.template` — placeholder `bloqueante/não bloqueante`

**Evidência:** Célula de exemplo com texto composto; `check-memory-consistency` espera valores discretos enum-compatíveis.

**Justificativa técnica:** Utilizador pode deixar o placeholder — falha de validação ou interpretação ambígua.

**Sugestão:** Célula vazia no modelo + nota explícita ou exemplo comentado em HTML; valores permitidos: bloqueante / não bloqueante (+ sinónimos documentados nos scripts).

### 11. `contradiction-log.md.template` — `open` na coluna Resolução

**Evidência:** Linha modelo usa `open` como valor de resolução.

**Justificativa técnica:** Ambiguidade semântica (estado vs resolução); `collect-workflow-metrics.sh` conta coluna de resolução com `$5 ~ /open`.

**Sugestão:** Renomear cabeçalho para “Status/Resolução” ou usar `pendente` no exemplo; documentar contrato no topo da tabela.

### 12. `decision-memory` / `project-facts` — condição de criação só fora do template

**Evidência:** Regras em `update-memory.prompt.md` e `04-memory-policy.md`.

**Justificativa técnica:** Quem abre só o `.template` não vê *quando* instanciar.

**Sugestão:** Bloco curto “Criar/atualizar quando…” com referência a `update-memory.prompt.md` / política 04.

### 13. `collect-workflow-metrics.sh` vs. contrato `Impacto` em `unresolved-questions`

**Evidência:** Métrica `critical_blockers` ainda usa heurística textual na linha e posições fixas; `check-memory-consistency` exige coluna `Impacto` explícita.

**Justificativa técnica:** Divergência entre métricas e gate de memória — relatórios de experimento podem contradizer `check-memory-consistency`.

**Sugestão:** Refatorar o awk de `critical_blockers` para o mesmo critério `Status=open` ∧ `Impacto=bloqueante` (deteção por cabeçalho), em paridade com os scripts de consistência.

---

## Validações recomendadas após implementação

- `check-evidence-trail` / `check-memory-consistency` no projeto alvo piloto.
- Revisão manual de `05-evidence-trail-policy.md` vs. corpo real dos scripts.
- `collect-workflow-metrics.sh` com `unresolved-questions.md` de teste (bloqueante vs não bloqueante).

## Referência

Análise detalhada originada na auditoria de integridade dos templates (evidence / gates / memory), 2026-05-17.
