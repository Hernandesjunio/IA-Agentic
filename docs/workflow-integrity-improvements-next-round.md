# Workflow integrity improvements — próxima rodada

Status: proposto  
Escopo: revisão de integridade pós-ajustes do workflow agentic  
Data: 2026-05-17  
Objetivo: registrar inconsistências e melhorias necessárias para elevar o fluxo a um padrão profissional de construção agentic de software real, sem aplicar mudanças operacionais nesta rodada.

## Método de revisão

- Foram revisados `workflow/agents/`, `workflow/prompts/`, `workflow/skills/`, `workflow/instructions/`, `workflow/workflow/`, `workflow/templates/`, `workflow/scripts/`, `AGENTS.md` e o piloto em `examples/pilot-target/.github/`.
- As referências de frontmatter seguem a prática documentada no `AGENTS.md` do `github/awesome-copilot`: instruction files devem ter frontmatter com `description` e `applyTo`; agent/skill resources também devem expor metadados suficientes para descoberta e governança.
- Cada item abaixo foi checado contra arquivos reais do repositório. Quando a conclusão depende de decisão de design, a recomendação está marcada como proposta para próxima rodada.

## Findings priorizados

### P0 — Instructions não possuem frontmatter obrigatório

Evidência:

- `workflow/instructions/backend-api.instructions.md` usa cabeçalho markdown direto, sem frontmatter `description`/`applyTo`.

```1:10:workflow/instructions/backend-api.instructions.md
# backend-api instructions

Aplicar no **projeto alvo** após `stack.md` definido.

## ASP.NET Core API

- Preferir minimal APIs ou controllers conforme padrão existente no repo.
- Versionamento e OpenAPI se indicado na stack.
- Validação de entrada (FluentValidation ou DataAnnotations) em toda rota pública.
- Retornar ProblemDetails (RFC 7807) para erros.
```

- `workflow/instructions/azure-functions.instructions.md` segue o mesmo padrão sem frontmatter.

```1:13:workflow/instructions/azure-functions.instructions.md
# azure-functions instructions

## Runtime

- Isolated worker vs in-process conforme `stack.md`.
- `host.json` e `local.settings.json` não commitar secrets.

## Triggers

- Documentar trigger/binding em comentário ou README da function.
- Idempotência em processamento de filas.
- Poison/dead-letter path definido para mensagens não processáveis.
- Timeouts e retries explícitos quando houver chamada externa.
```

- A busca por `description:`/`applyTo:` em `workflow/instructions/` não encontrou ocorrências.

Justificativa técnica:

Instructions sem frontmatter ficam menos descobríveis por ferramentas compatíveis com Copilot/Cursor, não declaram escopo de aplicação por glob e podem ser aplicadas fora do contexto correto. Isso aumenta risco de comportamento inconsistente entre API, Worker, SQL, segurança e testes.

Sugestão:

- Adicionar frontmatter em todas as 10 instructions:
  - `description: '<descrição objetiva>'`
  - `applyTo: '<glob específico>'`
- Manter nomes lower-case hyphen já existentes.
- Usar globs conservadores, por exemplo:
  - backend API: `**/*.cs, **/*.csproj, **/Program.cs`
  - SQL: `**/*.sql, **/*Migration*.cs`
  - GitHub Actions/segurança quando aplicável: `**/.github/workflows/*.yml, **/*.csproj`

Self-consistency:

- Evidência local confirma ausência de frontmatter.
- A recomendação é uma melhoria de estrutura, não uma alegação de comportamento runtime.
- O item deve ser aplicado em lote para evitar instructions com padrões divergentes.

### P0 — Skills não possuem frontmatter padronizado e parte delas não declara gatilho de uso

Evidência:

- `workflow/skills/backend-api-skill.md` não possui frontmatter, mas ao menos declara `Quando usar`.

```1:18:workflow/skills/backend-api-skill.md
# backend-api skill

Domínio: APIs ASP.NET Core no projeto alvo.

## Quando usar

Tarefas `TASK-*` marcadas como API em `task-memory.md`.

## Referências

- `instructions/backend-api.instructions.md`
- `prompts/implement-backend-api.prompt.md`

## Checklist rápido

- [ ] Gates APPROVED + stack defined
- [ ] Boundaries API/Application/Domain/Infrastructure preservados
- [ ] DTOs, ProblemDetails e OpenAPI conforme stack
```

- `workflow/skills/security-skill.md` não possui frontmatter e não declara `Quando usar`; começa direto por domínio e referências.

```1:17:workflow/skills/security-skill.md
# security skill

Revisão de segurança e conformidade.

## Referências

- `instructions/security.instructions.md`
- `agents/security-agent.md`
- Bloqueios → `blocker-declaration-template.md`

## Checklist rápido

- [ ] AuthN/AuthZ, ownership de recurso e dados sensíveis revisados.
- [ ] Secrets fora do repo e configurações obrigatórias validadas.
- [ ] Dependências vulneráveis avaliadas.
- [ ] CodeQL/SAST condicional registrado quando stack/CI exigir.
- [ ] Findings críticos viram `BLOCKED` com evidence.
```

- `workflow/skills/agents-skill.md` é exceção positiva por já possuir frontmatter `name`/`description`.

Justificativa técnica:

Skills sem `name`/`description` e sem gatilho explícito dificultam seleção agentic confiável. Em um fluxo real, isso pode fazer o agente ignorar skills críticas, ou aplicá-las por associação nominal sem contexto suficiente.

Sugestão:

- Padronizar todas as skills com frontmatter:
  - `name: <lowercase-hyphen>`
  - `description: '<10-1024 chars explicando quando usar>'`
- Padronizar corpo mínimo:
  - `Quando usar`
  - `Entradas`
  - `Saídas`
  - `Checklist`
  - `Evidence esperada`
  - `Critério de parada`
- Manter `agents-skill.md` como referência de formato e documentar exceções quando uma skill for apenas operacional.

Self-consistency:

- A evidência mostra diferença estrutural real entre skills.
- A sugestão não muda regra de negócio; melhora descoberta, governança e repetibilidade.

### P0 — Skills copiadas/referenciadas no alvo têm contrato quebrado

Evidência:

- O bootstrap copia scripts, instructions e prompts, mas não copia `workflow/skills/*`.

```17:22:workflow/templates/bootstrap-manifest.md
| `templates/metrics/workflow-metrics-report.md.template` | `.github/metrics/workflow-metrics-report.md` |
| `scripts/*` | `.github/scripts/*` |
| `instructions/*.instructions.md` | `.github/instructions/*` |
| `prompts/*.prompt.md` | `.github/prompts/*` |
| `copilot/copilot-instructions.md` | Referência no repo workflow apenas |
| `templates/target-copilot-instructions.md.template` | `.github/copilot-instructions.md` |
```

- O prompt de implementação backend, que é copiado para o alvo, referencia `skills/backend-api-skill.md`.

```11:15:workflow/prompts/implement-backend-api.prompt.md
## Entrada

- ID da tarefa (ex. `TASK-003`)
- `instructions/backend-api.instructions.md` + `skills/backend-api-skill.md`
```

- No piloto sincronizado não há `.github/skills/*.md`.

Justificativa técnica:

Depois do bootstrap, o agente trabalhando no projeto alvo recebe prompts que apontam para uma skill inexistente no próprio alvo. Isso cria ambiguidade operacional: ou o agente precisa saber voltar ao repositório workflow, ou a referência quebra em contexto isolado.

Sugestão:

- Escolher uma das estratégias:
  - copiar `workflow/skills/*` para `.github/skills/*` no bootstrap; ou
  - alterar prompts copiados para referenciar explicitamente o repo workflow, por exemplo `workflow/skills/backend-api-skill.md`;
  - ou consolidar instructions + skill em target-copilot-instructions quando o alvo não receber skills.
- Atualizar `bootstrap-target-project.prompt.md`, `bootstrap-manifest.md`, `AGENTS.md` e piloto conforme a decisão.

Self-consistency:

- A referência quebrada foi confirmada por manifesto, prompt e ausência de arquivos no piloto.
- A sugestão depende de decisão de arquitetura do workflow, por isso deve ir para próxima rodada.

### P1 — Prompts de Azure Functions e Workers não consomem suas skills

Evidência:

- `implement-azure-function.prompt.md` referencia instruction, mas não referencia `azure-function-skill.md`.

```9:13:workflow/prompts/implement-azure-function.prompt.md
## Entrada

- Tarefa atômica ID
- `instructions/azure-functions.instructions.md`
```

- `implement-worker.prompt.md` referencia instruction, mas não referencia `worker-skill.md`.

```9:13:workflow/prompts/implement-worker.prompt.md
## Entrada

- Tarefa atômica ID
- `instructions/workers.instructions.md`
```

- Em contraste, `implement-backend-api.prompt.md` referencia instruction e skill.

```11:15:workflow/prompts/implement-backend-api.prompt.md
## Entrada

- ID da tarefa (ex. `TASK-003`)
- `instructions/backend-api.instructions.md` + `skills/backend-api-skill.md`
```

Justificativa técnica:

As skills de Function e Worker contêm checklist específico de idempotência, observabilidade, retry/backoff, shutdown e evidence. Se os prompts não as exigem, agentes podem seguir apenas instructions genéricas e pular critérios que foram adicionados para reduzir risco operacional.

Sugestão:

- Atualizar `implement-azure-function.prompt.md` para exigir `skills/azure-function-skill.md`.
- Atualizar `implement-worker.prompt.md` para exigir `skills/worker-skill.md`.
- Se a decisão do P0 for não copiar skills ao alvo, usar caminho absoluto/relativo ao repo workflow em todos os prompts.

Self-consistency:

- A divergência foi comparada entre três prompts do mesmo grupo `implement-*`.
- A sugestão preserva o padrão já usado para backend API.

### P1 — `task-memory` não acompanha o contrato de complexidade da decomposição

Evidência:

- `decompose-atomic-tasks.prompt.md` exige coluna `Complexidade` na saída de `task-memory.md`.

```28:31:workflow/prompts/decompose-atomic-tasks.prompt.md
Atualizar `memory/task-memory.md`:

| ID | Tarefa | Complexidade | Status | Agente | Evidence |
|----|--------|---------------|--------|--------|----------|
```

- O template canônico de `task-memory.md` ainda não possui coluna `Complexidade`.

```1:8:workflow/templates/memory/task-memory.md.template
# Task memory

| ID | Tarefa atômica | Status | Agente | Evidence |
|----|----------------|--------|--------|----------|
| | | todo | | |

Status: `todo` | `in_progress` | `done` | `blocked`
```

Justificativa técnica:

O prompt instrui agentes a gravarem uma estrutura diferente do template instanciado. Isso cria drift entre geração e validação, dificulta métricas por complexidade e pode levar agentes a editar tabelas de forma incompatível entre entregas.

Sugestão:

- Atualizar `workflow/templates/memory/task-memory.md.template` para incluir `Complexidade`.
- Atualizar scripts/métricas que leem `task-memory.md`, se algum depender de posições de coluna.
- Sincronizar o piloto e documentar migração de task-memory existente.

Self-consistency:

- O conflito foi confirmado entre prompt e template.
- A sugestão é necessária para manter o contrato de complexidade recém-adicionado.

### P1 — Scripts de memory ignoram a coluna `Impacto` e usam heurística textual

Evidência:

- O template de perguntas/bloqueios define coluna explícita `Impacto`.

```1:11:workflow/templates/memory/unresolved-questions.md.template
# Unresolved questions / blockers

| ID | Pergunta / bloqueio | Responsável | Status | Impacto | Ação necessária | Evidence |
|----|---------------------|-------------|--------|---------|-----------------|----------|
| | | | open | bloqueante/não bloqueante | | |

## Regras

- `Impacto = bloqueante` impede handoff e aprovação de gate enquanto `Status = open`.
- Dúvida de requisito sem critério de aceite testável deve ser registrada como bloqueante.
- Itens não bloqueantes devem explicar por que não impedem a próxima etapa.
```

- O script `.sh` decide se é bloqueante por busca textual na linha, não pela coluna `Impacto`.

```36:48:workflow/scripts/check-memory-consistency.sh
open_blockers=0
if [[ -f "$UNRESOLVED" ]]; then
  open_blockers="$(
    awk -F'|' '
      function trim(s) { gsub(/^[ \t]+|[ \t]+$/, "", s); return s }
      /^\|/ {
        if ($0 ~ /^\|[[:space:]-]+\|/) next
        id=trim($2)
        if (id == "" || tolower(id) == "id") next
        status=tolower(trim($5))
        line=tolower($0)
        if (status ~ /open/ && line !~ /não bloqueia|nao bloqueia|non-blocking|opcional|fase posterior/) c++
```

- O script `.ps1` repete a mesma heurística textual.

```41:55:workflow/scripts/check-memory-consistency.ps1
$openBlockers = 0
if (Test-Path $unresolved) {
    foreach ($line in Get-Content $unresolved) {
        if ($line -notmatch '^\|') { continue }
        if ($line -match '^\|[\s-]+\|') { continue }

        $cells = $line.Trim('|').Split('|') | ForEach-Object { $_.Trim() }
        if ($cells.Count -lt 4) { continue }
        if ($cells[0].ToLowerInvariant() -eq "id") { continue }

        $status = $cells[3].ToLowerInvariant()
        $raw = $line.ToLowerInvariant()
        $isNonBlocking = $raw -match 'não bloqueia|nao bloqueia|non-blocking|opcional|fase posterior'
        if ($status -match 'open' -and -not $isNonBlocking) {
```

Justificativa técnica:

A política criou um campo estruturado (`Impacto`), mas a validação ignora esse campo. Isso permite falso positivo/falso negativo: uma linha pode conter a expressão “não bloqueia” em outro contexto, ou usar `Impacto = não bloqueante` sem a frase exata esperada pelo script.

Sugestão:

- Parsear a coluna `Impacto` pelo cabeçalho, não por índice fixo.
- Bloquear somente quando `Status = open` e `Impacto = bloqueante`.
- Falhar se `Status = open` e `Impacto` estiver vazio ou fora de enum conhecido.
- Manter paridade `.sh`/`.ps1` e atualizar piloto.

Self-consistency:

- O template e os scripts foram comparados diretamente.
- A sugestão reduz ambiguidade e alinha validação automatizada ao contrato persistido.

### P1 — Validação de confidence baixo não consulta `user-validation`

Evidência:

- O script `.sh` falha qualquer score menor que `0.7`, apenas emitindo mensagem de que exige user-validation.

```95:118:workflow/scripts/check-evidence-trail.sh
confidence="$EVIDENCE/confidence-score-template.md"
if [[ -f "$confidence" ]] && has_populated_table_row "$confidence"; then
  awk -F'|' '
    /^\|/ && $0 !~ /^\|[[:space:]-]+\|/ {
      claim=$2; score=$3; base=$4
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", claim)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", score)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", base)
      if (claim == "Afirmação" || claim == "") next
      if (score !~ /^(0(\.[0-9]+)?|1(\.0+)?)$/ || base == "") {
        print "Confidence evidence must include score 0-1 and base evidence: " $0 > "/dev/stderr"
        bad=1
      }
      if (score + 0 < 0.7) low=1
    }
    END {
      if (bad) exit 2
      if (low) exit 3
    }
  ' "$confidence" || {
    code=$?
    [[ "$code" -eq 3 ]] && fail "Confidence score below 0.7 requires user-validation in validation-history.md"
    exit "$code"
```

- O script `.ps1` tem o mesmo comportamento.

```95:112:workflow/scripts/check-evidence-trail.ps1
$confidence = Join-Path $evidenceDir "confidence-score-template.md"
if ((Test-Path $confidence) -and (Test-PopulatedTableRow -Path $confidence)) {
    foreach ($line in Get-Content $confidence) {
        if ($line -notmatch '^\|' -or $line -match '^\|[\s-]+\|' -or $line -match '^\|\s*Afirmação\s*\|') { continue }
        $cols = $line.Split('|')
        if ($cols.Count -lt 5) { continue }
        $claim = $cols[1].Trim()
        $scoreText = $cols[2].Trim()
        $base = $cols[3].Trim()
        $score = 0.0
        if ($claim -and (-not [double]::TryParse($scoreText, [ref]$score) -or $score -lt 0 -or $score -gt 1 -or -not $base)) {
            Write-Error "Confidence evidence must include score 0-1 and base evidence: $line"
            exit 1
        }
        if ($score -lt 0.7) {
            Write-Error "Confidence score below 0.7 requires user-validation in validation-history.md"
```

Justificativa técnica:

A política esperada é “confidence baixo exige validação do usuário”. O script atual não verifica se a validação existe; ele sempre falha. Isso transforma um fluxo desbloqueável por `user-validation` em bloqueio permanente.

Sugestão:

- Quando houver score `< 0.7`, procurar em `memory/validation-history.md` uma linha `user-validation | pass` relacionada à afirmação, evidence ou data posterior.
- Se não houver vínculo suficiente, falhar com mensagem objetiva.
- Atualizar `confidence-score-template.md` para incluir `Validation ref`.

Self-consistency:

- A mensagem do script e a política foram comparadas com o comportamento real.
- A sugestão preserva o hard stop, mas permite desbloqueio auditável.

### P2 — `workflow-state` ainda mantém campo de self-consistency com semântica livre

Evidência:

- O template aponta para o resultado canônico, mas o valor ainda é texto livre.

```1:13:workflow/templates/workflow-state.md.template
---
work_type: feature
# feature | refactor | bugfix
phase: bootstrap
# bootstrap | stack | refine | architect | techlead | develop | review | done
current_agent: orchestrator
target_project_path:
workflow_root_path:
last_handoff:
last_self_consistency: pending
# pending | validation-history.md latest self-consistency pass/fail
updated_at:
---
```

Justificativa técnica:

Após tornar `validation-history.md` fonte canônica, `workflow-state.md` deveria evitar duplicar resultado ou deveria guardar um ponteiro estruturado. O campo atual pode virar `pass`, caminho textual, timestamp ou frase livre, dificultando automação futura.

Sugestão:

- Trocar por campos estruturados:
  - `last_self_consistency_ref: memory/validation-history.md#<timestamp>`
  - `last_self_consistency_result: pass|fail|pending`
- Ou remover o resultado e manter somente `last_handoff` + fase.
- Atualizar bootstrap, piloto, handoff e diagramas conforme decisão.

Self-consistency:

- O item não contradiz a fonte canônica atual; aponta risco de ambiguidade futura.
- Classificação P2 porque os scripts já usam `validation-history.md`.

### P2 — Agents são documentos operacionais, mas não têm metadados para uso como Copilot custom agents

Evidência:

- `workflow/agents/orchestrator-agent.md` inicia como markdown simples, sem frontmatter de agente.

```1:17:workflow/agents/orchestrator-agent.md
# orchestrator-agent

## Objetivo

Entrada única da esteira: classificar trabalho, bootstrap no projeto alvo, validar gates e rotear agentes.

## Entrada

- Instrução do usuário (feature, refactor, bugfix ou refinamento)
- Caminho do **projeto alvo**
- Caminho do **projeto workflow** (este repo)

## Saída

- `workflow-state.md` atualizado no projeto alvo
- Próximo agente definido e pacote de handoff
- Bootstrap executado quando necessário
```

Justificativa técnica:

Se estes arquivos forem consumidos apenas como documentação interna, o formato atual é aceitável. Se a intenção é usá-los como custom agents em ferramentas compatíveis, faltam metadados como `name`, `description`, `tools` e `model`, além de convenção de extensão/nome conforme a plataforma alvo.

Sugestão:

- Decidir formalmente entre:
  - manter `workflow/agents/*.md` como especificação operacional; ou
  - criar materialização separada `*.agent.md` com frontmatter compatível.
- Não misturar os dois contratos no mesmo arquivo sem validação.
- Se materializar custom agents, criar script/validador de frontmatter.

Self-consistency:

- A evidência mostra ausência de frontmatter; a sugestão está condicionada à decisão de runtime dos agents.
- Não há alegação de que o formato atual quebre o workflow documental.

## Validações realizadas nesta auditoria

- `git status --short`: árvore limpa antes da auditoria.
- Busca por `description:`/`applyTo:` em `workflow/instructions/`: sem ocorrências.
- Busca por referências de skills em `workflow/`: confirmou consumo parcial apenas por alguns agents/prompts.
- Comparação direta entre prompts, templates e scripts para os contratos `task-memory`, `unresolved-questions`, `confidence` e `workflow-state`.

## Próxima rodada recomendada

1. Padronizar frontmatter de instructions e skills.
2. Decidir se skills serão copiadas ao alvo ou referenciadas no repo workflow.
3. Corrigir consumo de skills em prompts de Functions/Workers.
4. Alinhar `task-memory.md.template` com complexidade.
5. Tornar scripts de memory/evidence estruturais, parseando colunas/refs em vez de heurística textual.
6. Formalizar materialização de agents como docs ou custom agents.
