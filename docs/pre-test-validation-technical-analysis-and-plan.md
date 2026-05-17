# Análise da validação técnica pré-teste e plano de ajustes (IA-Agentic)

**Fonte analisada:** `VALIDACAO-TECNICA-PRE-TESTE.md` (gerado noutro ambiente, com referências a Copilot Spaces avaliando um motor de workflow usado tipicamente no Cursor).

**Objetivo deste documento:** (1) avaliar cada achado com evidência no repositório atual; (2) corrigir premissas factuais quando necessário; (3) classificar o que é **implementável no motor** vs o que exige **processo humano, produto IDE ou infraestrutura externa**; (4) definir um **plano de execução** em `docs/` para as alterações recomendadas.

**Data:** 2026-05-17.

---

## 1. Contexto: Copilot Spaces vs Cursor (limite da avaliação externa)

A validação original mistura comportamento do **GitHub Copilot** (carregamento de `/.github/instructions/`, Spaces) com a esteira mantida neste repositório, frequentemente consumida no **Cursor** (regras em `.cursor/rules/`, `AGENTS.md`, indexing próprio).

| Tema | Implicação |
|------|----------------|
| **Carregamento automático de contexto** | Depende do produto e da versão. Não é garantido que o Cursor injete todos os ficheiros em `/.github/instructions/` em todas as sessões da mesma forma que o Copilot. O valor do **bootstrap seletivo** é universal (menos ruído para humanos e modelos), mas o argumento “P0 porque o Copilot carrega tudo” deve ser lido como **hipótese a confirmar no IDE real**. |
| **Gates em Markdown** | Qualquer agente com permissão de escrita no workspace pode alterar `status: APPROVED`. **Não há enforcement criptográfico** só com ficheiros markdown e grep local. Mitigação útil = convenção + templates + scripts + **revisão humana** ou **CI com aprovação humana** (fora do âmbito mínimo deste repo). |
| **Self-consistency** | Verificação **estrutural** entre artefactos gerados na mesma sessão; não substitui revisão independente, segundo modelo ou auditoria humana. |

---

## 2. Correção de premissas factuais (estado actual do repo)

| Afirmação na validação externa | Verificação no repo | Conclusão |
|--------------------------------|---------------------|-----------|
| `validate-solution.sh` é “stub” de ~366 B e não valida nada | O script **encadeia** `check-stack-defined`, `check-approval-gates`, `check-memory-consistency`, `check-evidence-trail`, `run-tests` e `check-format` (ver `workflow/scripts/validate-solution.sh`). | **Parcialmente incorreto.** O tamanho pequeno reflecte **orquestração**, não ausência de validação. |
| Falta `dotnet build` explícito | `run-tests.sh` usa `dotnet test` quando encontra `.sln`/`.slnx` ou projeto de testes; `check-format.sh` usa `dotnet format` na solução. Isto **implica compilação** na prática para muitos projectos, mas não substitui um passo dedicado “build-only” (útil para falhar cedo sem testes ou quando `test` não é invocado). | **Nuance:** gap real opcional = **build explícito** ou mensagem mais clara na cadeia `validate-solution`. |
| `check-approval-gates` só faz grep a `APPROVED` | Confirmado em `workflow/scripts/check-approval-gates.sh`. | **Correcto.** |
| Bootstrap copia `skills/*`, `prompts/*`, `instructions/*` | Confirmado em `workflow/templates/bootstrap-manifest.md`. | **Correcto.** |
| `01-bmad-lifecycle.md` é muito curto, sem critérios por fase | Confirmado (~15 linhas). | **Correcto** no espírito (completude documental limitada). |

---

## 3. Análise detalhada por gap (validação externa §2)

### Gap 1 — Auto-aprovação de gates sem verificação externa

**Avaliação:** **Válido como risco operacional.** O script só verifica a string `status: APPROVED`.

**Implementável no motor:**

- Templates de gate com `approved_by`, `evidence_ref`, `updated_at` preenchidos de forma disciplinada.
- Política `09` e `orchestrator-agent` a exigirem **fluxo**: agente propõe conteúdo; **humano** altera gate, ou agente só preenche `PENDING` com proposta.

**Não implementável como “bloqueio técnico absoluto” só com este repo:**

- Impedir que um agente com ferramentas de escrita edite markdown **sem** um sistema externo (branch protection, ambiente só-leitura para o agente, job de CI que valida assinatura/revisor, etc.).  
**Fundamento:** o controlo de acesso efectivo é do **ambiente de execução**, não do formato do ficheiro.

---

### Gap 2 — `validate-solution` como stub / falta de validação real

**Avaliação:** **Reformulação necessária.** O script **não** é stub; é **agregador**. O risco residual é: dependência de `dotnet test`/`format` vs um **build** explícito; e de `ALLOW_VALIDATION_SKIP` / `VALIDATION_TEST_COMMAND` permitirem atalhos (**por desenho**, com evidência).

**Plano:** ver secção 6 (P0 ajustado).

---

### Gap 3 — Self-consistency auto-referencial

**Avaliação:** **Válido conceptualmente.** Consistência interna ≠ verdade factual.

**Implementável:**

- `03-handoff-protocol.md`, `AGENTS.md` e `self-consistency-check.prompt.md` a declararem que `pass` é **necessário mas não suficiente**; spot-check humano no piloto; opcional **segunda sessão** ou revisor humano.

**Parcialmente não implementável no repo:**

- Garantir “verificação externa” **sem** processo humano ou segunda pipeline.  
**Fundamento:** o motor fornece **artefactos e prompts**, não um árbitro independente unless instalado (CI, outro agente com política estrita, humano).

---

### Gap 4 — BMAD sem critérios de completude por fase

**Avaliação:** **Válido.** `01-bmad-lifecycle.md` lista a sequência mas não define “done mínimo” por documento.

**Implementável:**

- Tabela de critérios mínimos em `01-bmad-lifecycle.md` **e/ou** secções “Definition of done (mínimo)” nos templates `workflow/templates/bmad/*`.

---

### Gap 5 — Bootstrap copia contexto excessivo

**Avaliação:** **Válido** para redução de ruído; a severidade “High por Copilot carregar tudo” **depende do IDE** (ver secção 1).

**Implementável:**

- Manifest ou variantes (`bootstrap-manifest-minimal.md` / perfis), `stack.md` com `project_type` ou lista de capacidades, prompt de bootstrap a copiar subsets.

**Risco de implementação:**

- Manter **backward compatibility** para quem já depende de cópia completa; documentar perfis.

---

### Gap 6 — Orchestrator sem entrada “mid-flow”

**Avaliação:** **Válido.** `orchestrator-agent.md` não obriga a ler `workflow-state.md` **antes** de decidir bootstrap vs retomar.

**Implementável:**

- Passo explícito: diagnóstico de `/.github/workflow-state.md`, `stack.md`, gates — só bootstrap se critério “incompleto” for verdadeiro (definir critério no próprio orchestrator ou política).

---

### Gap 7 — Sobreposição memory-agent vs cada agente

**Avaliação:** **Válido** como ambiguidade de roteamento.

**Implementável:**

- `memory-agent.md`, `02-agent-routing-policy.md`, possivelmente `03-handoff-protocol.md`: regra **default** (cada agente actualiza memory da sua etapa; `memory-agent` para consolidação, contradições, sessões longas).

---

### Gap 8 — Script `check-bmad-completeness`

**Avaliação:** **Razoável** como heurística (linhas mínimas, secções obrigatórias). **Limitação:** contagem de linhas não garante qualidade; pode gerar falso positivo/negativo.

**Implementável:**

- Script `.sh`/`.ps1` com limiar configurável e lista de ficheiros obrigatórios sob `/.github/bmad/`.

---

### Gap 9 — Protocolo humano para aprovar gates

**Avaliação:** **Válido** para onboarding e governança percebida.

**Implementável:**

- Secção explícita em `09-approval-gates-policy.md` (passos: abrir ficheiro, rever checklist, alterar status, opcional commit/PR).

---

### Gap 10 — `run-tests` / validação no alvo

**Avaliação:** **Parcialmente válido.** `run-tests.sh` já falha com código ≠ 0 em vários casos (dotnet sem projeto; stack .NET sem dotnet na permissão sem skip). Revisar **edge cases**: glob `tests/**/*.csproj` pode não expandir como esperado em bash sem `globstar`; vale **teste de contrato** (já sugerido na validação externa §9).

**Implementável:**

- Endurecer mensagens, testes BATS/Pester em `workflow/scripts/tests/`, alinhar com Gap 2 (build explícito se necessário).

---

## 4. Síntese das secções 3–9 do documento externo (riscos, gates, agentes, skills, prompts, scripts)

- **Tabela de riscos de alucinação (§3):** Bem alinhada à arquitectura **markdown + agente honours policy**. Reforço: itens marcados “não suficiente” na validação externa continuam **não resolvíveis só com texto** sem disciplina humana ou CI.
- **Contexto mínimo vs excesso (§4):** Boas práticas; implementação parcial via **documentação** (`AGENTS.md`, orchestrator) e bootstrap seletivo (Gap 5).
- **Gates validação (§5):** Correcta observação de que **handoff/self-consistency** não tem script dedicado no inventário actual — candidato a `check-handoff-consistency` ou extensão de `check-memory-consistency` (avaliar colisão semântica).
- **Agentes (§6):** Sugestões de clarificar architect/techlead **não escrevem APPROVED** sem humano — coerente com Gap 1 e **implementável** como norma.
- **Skills vs instructions (§7):** Útil; `backend-api-skill` vs `backend-api.instructions.md` pode ser um parágrafo em `AGENTS.md` ou na skill (sem duplicar políticas longas).
- **Prompts (§8):** Limites de escopo em prompts de implementação — **implementável** com linhas de “uma tarefa atómica por invocação”.
- **Scripts (§9):** Lista útil; priorizar testes de contrato para `check-approval-gates` e cadeia `validate-solution`.

---

## 5. Itens pouco ou não implementáveis *como "prova automática de humano no loop"*

| Pedido implícito na validação externa | Justificativa técnica |
|---------------------------------------|------------------------|
| Provar que só um humano aprovou o gate | Requer identidade forte (assinatura, SSO, PR aprovado por conta humana) **fora** do grep em markdown. |
| Eliminar falsos positivos de self-consistency com o mesmo modelo | Requer segundo canal (outro modelo, regra CI, checklist humana). O repo pode **obrigar processo**, não **garantir epistemologia**. |
| Métrica “&lt; 40 ficheiros lidos por sessão” (§13) | Depende de telemetria do IDE; o motor não controla o contador. |
| Garantir que Copilot não inflaciona contexto | Depende do produto; mitigação portátil = menos ficheiros copiados + instruções ao utilizador sobre workspace. |

---

## 6. Plano de trabalho recomendado (entregas no motor)

Prioridades alinhadas à validação externa, **ajustadas** ao estado real dos scripts.

### Prioridade 0 — Integridade percebida do primeiro teste

| ID | Entrega | Ficheiros / notas |
|----|---------|-------------------|
| P0-1 | **Documentar** cadeia real do `validate-solution` (não é “vazio”): que passos corre; quando `ALLOW_VALIDATION_SKIP` é legítimo. | `README.md` ou `workflow/workflow/06-validation-policy.md` (parágrafo curto). |
| P0-2 | **Opcional mas recomendado:** adicionar `dotnet build` explícito (ex. `--no-restore` após restore documentado) na cadeia ou script `build-solution.*`, para falhar cedo e clarificar evidence. | `workflow/scripts/`, invocado por `validate-solution.*`. |
| P0-3 | Templates de gate: `approved_by`, `evidence_ref`, `updated_at`; política `09` + **Human approval protocol**. | `workflow/templates/gates/*`, `workflow/workflow/09-approval-gates-policy.md` |
| P0-4 | **Orçhestrator:** diagnóstico primeiro — ler `workflow-state.md` / existência mínima de `.github` antes de bootstrap; definir “incompleto”. | `workflow/agents/orchestrator-agent.md` |
| P0-5 | `check-approval-gates`: se `approved_by` existir, validar valor canónico (`human` vs `agent`) e, se `agent`, exigir `evidence_ref` não vazio **ou** falhar (política a escolha do projeto). | `workflow/scripts/check-approval-gates.*` |

**Dependências:** P0-3 e P0-5 devem ser desenhados em conjunto para não contradizer projectos existentes (migração: gates sem novos campos = aviso ou fallback `PENDING`).

### Prioridade 1 — Completude BMAD, bootstrap, memory

| ID | Entrega | Ficheiros |
|----|---------|-----------|
| P1-1 | Critérios mínimos por fase BMAD | `workflow/workflow/01-bmad-lifecycle.md`, `workflow/templates/bmad/*` |
| P1-2 | `check-bmad-completeness.*` + testes de contrato | `workflow/scripts/`, `workflow/scripts/tests/` |
| P1-3 | Bootstrap seletivo (perfil ou `project_type`) | `workflow/templates/bootstrap-manifest.md` (ou manifestos múltiplos), `workflow/prompts/bootstrap-target-project.prompt.md`, `workflow/templates/stack.md.template` |
| P1-4 | Clarificar `memory-agent` vs updates per-agent | `workflow/agents/memory-agent.md`, `workflow/workflow/02-agent-routing-policy.md`, talvez `03-handoff-protocol.md` |
| P1-5 | Self-consistency: checklist visível + reforço “não suficiente para qualidade real” | `workflow/prompts/self-consistency-check.prompt.md`, `workflow/workflow/03-handoff-protocol.md`, `AGENTS.md` |

### Prioridade 2 — Hardening e observabilidade

| ID | Entrega | Ficheiros |
|----|---------|-----------|
| P2-1 | `check-handoff-consistency.*` (última entrada `validation-history` com `self-consistency` e `pass`) | `workflow/scripts/` |
| P2-2 | Rever globs / mensagens em `run-tests.*`; testes de contrato | `workflow/scripts/run-tests.*`, testes |
| P2-3 | Skills: “quando invocar” para observability/error-handling/resiliency | `workflow/skills/*.md` (secção curta) |
| P2-4 | Prompts de implementação: limite de escopo explícito | `workflow/prompts/implement-*.prompt.md`, `generate-tests.prompt.md` |

---

## 7. Checklist de aceitação do plano (para fechar o “primeiro teste”)

- [ ] P0-3 e P0-4 merged e lidos pelo encarregado do teste piloto.
- [ ] Scripts `validate-solution` e `run-tests` executados **no projeto alvo real** com evidence registada (sem `ALLOW_VALIDATION_SKIP` inadvertido).
- [ ] Decisão explícita: gates com `approved_by: human` no piloto.
- [ ] Spot-check humano de pelo menos um artefacto por fase (pode constar em `03` ou runbook do teste).
- [ ] Confirmado comportamento de contexto no IDE usado (Cursor vs Copilot) para calibrar P1-3.

---

## 8. Conclusão

A validação externa identifica **riscos reais** (gates cosméticos, consistência interna vs verdade, bootstrap largo, BMAD sem “done” mínimo). Contudo, a **caracterização de `validate-solution` como stub** não corresponde ao comportamento actual do repositório: trata-se de um **orquestrador** que deve ser **documentado** e, se desejado, **reforçado** com build explícito.

Este plano separa o que é **melhoria documental e de scripts** (implementável aqui) do que **não pode ser garantido por markdown local** sem processo humano ou plataforma de aprovação — distinção relevante quando a avaliação nasce num ecossistema (Copilot Spaces) diferente do runtime típico (Cursor + workspace multi-root).

**Manutenção:** após executar entregas, aplicar `workflow/skills/agents-skill.md` e actualizar `AGENTS.md` com patch mínimo, conforme política do repo.

---

## 9. Status de implementação (2026-05-17)

| ID plano | Estado | Notas |
|----------|--------|-------|
| P0-1 … P0-5 | **Concluído** | Gates, `09`, orchestrator, `build-solution`, `check-approval-gates` endurecido |
| P1-1 … P1-5 | **Concluído** | BMAD lifecycle/templates, `check-bmad-completeness`, bootstrap profiles, memory-agent, self-consistency/handoff |
| P2-1 … P2-4 | **Concluído** | `check-handoff-consistency`, `run-tests` globs, prompts/skills, limites de escopo em implement/generate-tests |

**Testes:** `workflow/scripts/tests/run-workflow-tests.sh bats` — **42/42 ok** (integração piloto continua sob `WORKFLOW_FULL_VALIDATION=1`).

---

## 10. Self-consistency pós-implementação (ciclo 1)

| Eixo | Resultado | Achado / acção |
|------|-----------|----------------|
| `09` vs templates vs `check-approval-gates` | **pass** (após patch) | Bloqueios do tech lead estavam sob “Protocolo humano” — **corrigido** (reorganização de secções). |
| `validate-solution` vs `06-validation-policy` | **pass** | Cadeia documentada inclui `build-solution`. |
| `orchestrator` vs bootstrap profiles | **pass** | Perfil `api-minimal` referenciado no prompt e `stack.md.template`. |
| `architect`/`techlead` vs `09` | **pass** | Agentes não devem escrever `APPROVED`; humano aprova. |
| `memory-agent` vs `03`/`02` | **pass** | Consolidação sob demanda; update normal por agente. |
| Piloto `examples/pilot-target` | **pass** (parcial) | Gates actualizados; scripts sincronizados a partir de `workflow/scripts/`. |

**Ciclo 2:** revalidação após correcção do `09` — sem novos achados estruturais.

**Limitações assumidas (não corrigíveis só no motor):** impedir escrita de `APPROVED` por agente depende do ambiente; `self-consistency: pass` continua a não provar verdade factual sem spot-check humano.
