# Consistency verification — ajustes do plano (documentação)

**Objetivo:** validar, com critérios inspirados em `workflow/prompts/self-consistency-check.prompt.md`, se os ficheiros alterados nesta linha de trabalho permanecem **coerentes entre si** e com as políticas canónicas (`00`, `02`, `03`, `06`, `09`).

**Âmbito:** documentação do **motor** tocada nesta linha de trabalho (`README`, `AGENTS`, `docs/REQUIREMENTS`, `docs/conceptual-agentic-workflow-prevalidation`, `workflow/workflow/06`, `workflow/workflow/13`, `workflow/workflow/00`, `workflow/prompts/self-consistency-check.prompt.md`). Não valida execução de scripts nem estado de um projeto alvo real.

**Data da verificação:** 2026-05-17.

---

## 1. Mapeamento aos eixos do self-consistency (adaptado)

| Eixo (prompt) | O que foi verificado nesta revisão |
|---------------|-----------------------------------|
| Stack vs fatos | README, AGENTS, REQUIREMENTS #4/#6 vs `09` (paths e `status: defined` / `APPROVED`). |
| Gates vs política | README, AGENTS, REQUIREMENTS #6 vs `09`; ramo bugfix em `13` vs `02`. |
| Memory / handoff | README handoff vs `03`; cadência em `06` vs `09` + `03`. |
| Requisitos explícitos | REQUIREMENTS princípios vs tabela gates em `00` / `AGENTS`. |
| Próximo agente / diagrama | `13` Mermaid vs `02` (bugfix, pré-condições techlead). |
| Documento de acompanhamento | `conceptual-agentic-workflow-prevalidation.md` D2/D3/D7 vs artefactos atuais. |

---

## 2. Resultado por artefacto

| Artefacto | Resultado | Notas |
|-----------|-----------|--------|
| `README.md` (Gates e handoff) | **pass** | Alinhado a `09` e `03`; caminhos `/.github/...` explícitos. |
| `AGENTS.md` (Core + tabela gates) | **pass** (após patch) | Tabela alinhada a `09`. Linha “Estado operacional” misturava prefixos; unificada. |
| `docs/REQUIREMENTS.md` | **pass** (após patch) | Princípio 6 alinhado aos gates; princípio 4 harmonizado com o mesmo vocabulário de path do stack. |
| `workflow/workflow/06-validation-policy.md` | **pass** | Cadência de self-consistency compatível com `03` e `09`; não contradiz `check-memory-consistency` descrito. |
| `workflow/workflow/13-workflow-diagram.md` | **pass** (após patch) | Ramo bugfix coerente com `02`; legenda de handoff alinhada ao path completo de `validation-history`. |
| `workflow/workflow/00-agentic-workflow-overview.md` | **pass** (após patch) | Tabela de gates alinhada a README/AGENTS (paths sob `/.github/`). |
| `docs/conceptual-agentic-workflow-prevalidation.md` | **pass** | D2/D3/D7 refletem alterações feitas; síntese coerente. |
| `workflow/prompts/self-consistency-check.prompt.md` | **pass** | Secção **Paths** explícita (`/.github/…`); lista **Verificar** mantém nomes curtos. |

---

## 3. Achados durante a verificação

### 3.1 Corrigidos nesta passagem (drift documental)

1. **REQUIREMENTS princípio 4** — `stack.md` sem qualificar `/.github/` enquanto o princípio 6 já usava caminhos completos; risco de leitura inconsistente.
2. **`13` legenda (Handoff)** — referência só a `validation-history.md` sem `/.github/memory/`, inconsistente com README e com a coluna Handoff em `AGENTS`.
3. **`AGENTS.md` — “Estado operacional”** — mistura de `/.github/stack.md` com `gates/`, `memory/` sem prefixo; unificado para `/.github/...` onde o manifest coloca os artefactos.
4. **`00-agentic-workflow-overview.md` — tabela de gates** — mesma convenção relativa (`stack.md`, `gates/...`) que divergia do README/AGENTS; alinhada para reduzir ambiguidade na entrada da política 00.

### 3.2 Residual (aceite ou evolução futura)

1. **Diagrama `13` — bugfix sem gates (`BfGates` → `TLdirect`)** — O fluxo vai a `techlead-agent` sem nó explícito de `architect-agent`. Isto **já era** simplificação do diagrama; `02` exige `architect` `APPROVED` para o **caminho de implementação** do tech lead. Interpretação normativa: em bugfix “novo”, o orchestrator deve garantir que a pré-condição do tech lead seja satisfeita (p.ex. architect já aprovado numa entrega anterior, ou ciclo architect incorporado fora deste desenho Mermaid). **Não introduzido pelos ajustes recentes.** Mitigação: leitura conjunta com `02` e `09`, não só o Mermaid.
2. **`self-consistency-check.prompt.md`** — Nota de paths sob `/.github/` **adicionada** (2026-05-17); a lista em **Verificar** mantém nomes curtos por legibilidade.
3. **`09` lista de pré-requisitos do developer** — Usa nomes curtos de ficheiro (`stack.md`, `architect-approval.md`); semanticamente equivalente a `/.github/...`. Nenhuma alteração obrigatória.

---

## 4. Conclusão (consistency verification)

- **Veredito global:** **pass** — o plano de ajustes (bugfix em `13`, cadência em `06`, termos em REQUIREMENTS, caminhos em README/AGENTS) está **consistente** com `02`, `03`, `09` e com o documento de pré-validação conceptual, após correção dos drifts listados em 3.1.
- **Risco documental residual:** dependência do leitor em cruzar `13` com `02` para pré-condições do tech lead em bugfix (3.2.1).

---

## 5. Rastreabilidade

Ficheiros tocados na **correção de drift** desta verificação: `docs/REQUIREMENTS.md`, `workflow/workflow/13-workflow-diagram.md`, `AGENTS.md`, `workflow/workflow/00-agentic-workflow-overview.md` (além deste relatório). **Follow-up:** `workflow/prompts/self-consistency-check.prompt.md` — nota de paths `/.github/`.
