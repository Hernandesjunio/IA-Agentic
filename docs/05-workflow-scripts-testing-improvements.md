# Workflow scripts — plano de testes automatizados (Bash + PowerShell)

Status: implementado (BATS + runner Pester; Pester opcional se módulo instalado)  
Escopo: `workflow/scripts/*.sh` e `workflow/scripts/*.ps1` (16 ficheiros, 8 pares lógicos)  
Data: 2026-05-17  
Objetivo: máxima cobertura prática dos **contratos operacionais** (exit codes, mensagens críticas, ausência de falsos positivos/negativos) e **paridade sh ↔ ps1**, sem duplicar lógica de negócio nos testes.

---

## Há testes “unitários” em `.sh` / `.ps1`?

Sim, com ressalvas úteis:

| Abordagem | O que cobre | Quando usar |
|-----------|-------------|--------------|
| **Testes de contrato / integração leve** | Script invocado com `$ROOT` apontando para uma **fixture** (árvore `.github/` sintética em `mktemp` / `$env:TEMP`) | **Principal** — espelha uso real (orchestrator, CI, piloto). |
| **Testes “unitários” de funções** | Só faz sentido se extrair funções para ficheiros `*.inc.sh` / módulo `.psm1` e o script principal fizer `source` | Opcional — melhora isolamento, aumenta refactors. |
| **Golden files** | Saída stdout/stderr completa | Opcional — útil para `collect-workflow-metrics`; frágil a timestamps/path absoluto. |

Recomendação do plano: **BATS (bats-core)** para Bash e **Pester 5** para PowerShell, pastas `workflow/scripts/tests/bats/` e `workflow/scripts/tests/pester/`, fixtures em `workflow/scripts/tests/fixtures/<caso>/`.

---

## Princípios de cobertura

1. **Paridade**: cada caso crítico documentado para `*.sh` deve ter equivalente em `*.ps1` (ou tabela explícita de exceção justificada).
2. **Exit codes canónicos**: `0` sucesso; `1` falha geral; `2` só onde o script já usa (ex.: `check-memory-consistency` em certas validações) — testes devem fixar o contrato.
3. **Sem rede / sem repo real**: fixtures só em disco temporário; `run-tests`/`check-format` mockados ou apontando para projeto mínimo controlado (ver secção por script).
4. **CI**: job Linux (Bash + BATS); job Windows ou `pwsh` em Linux (Pester) — matriz a definir no repositório alvo ou neste motor.

---

## Infraestrutura proposta

| Peça | Bash | PowerShell |
|------|------|------------|
| Runner | `bats` (bats-core 1.x) | `Invoke-Pester` |
| Helpers | `setup_file` / `setup` com `FIXTURE_ROOT=$(mktemp -d)` | `BeforeAll { $fixture = New-Item -ItemType Directory -Path ([IO.Path]::GetTempPath() + [guid]::NewGuid()) }` |
| Invocação | `bash "$REPO/workflow/scripts/check-stack-defined.sh" "$FIXTURE_ROOT"` | `& "$PSScriptRoot/../../check-stack-defined.ps1" -ProjectRoot $fixture` |
| Limpeza | `teardown` → `rm -rf` | `AfterAll { Remove-Item -Recurse -Force $fixture }` |

**Dependências de desenvolvimento** (não obrigatórias para runtime do workflow): documentar em `docs` ou `workflow/scripts/tests/README.md` após implementação — `bats-core`, `bats-assert`/`bats-support` (opcional), módulo Pester (PowerShell Gallery).

---

## Plano por par de scripts (máxima cobertura de integridade)

Legenda: **P** = pass esperado, **F** = falha esperada, **W** = aviso (stderr), **N/A** = comportamento não aplicável.

### 1. `check-stack-defined` (.sh / .ps1)

| ID | Cenário | Esperado |
|----|---------|----------|
| S1 | Sem `.github/stack.md` | F + mensagem “Missing” |
| S2 | `stack.md` sem `status: defined` | F |
| S3 | `status: defined` (YAML frontmatter ou linha isolada conforme script) | P + “OK” |

---

### 2. `check-approval-gates` (.sh / .ps1)

| ID | Cenário | Esperado |
|----|---------|----------|
| G1 | Falta `gates/architect-approval.md` | F |
| G2 | Falta `gates/techlead-approval.md` | F |
| G3 | Existe mas `status` ≠ APPROVED | F |
| G4 | Ambos `status: APPROVED` | P |

---

### 3. `check-memory-consistency` (.sh / .ps1)

| ID | Cenário | Esperado |
|----|---------|----------|
| M1 | Sem `validation-history.md` | F |
| M2 | Último self-consistency ≠ pass | F |
| M3 | self-consistency pass + sem `unresolved-questions` | P |
| M4 | UQ: `open` + `Impacto` vazio | F (validação inválida) |
| M5 | UQ: `open` + `não bloqueante` | P |
| M6 | UQ: `open` + `bloqueante` | F |
| M7 | UQ: `open` + texto de impacto desconhecido | F |
| M8 | `contradiction-log`: coluna Resolução/Status com `pendente` / `open` em linha de dados | F (conta como open) |
| M9 | `contradiction-log`: apenas `resolvido` / célula vazia em linhas modelo | P (ajustar à regra real do awk) |

**Nota:** após qualquer mudança no awk, regressão obrigatória nos casos M4–M9.

---

### 4. `check-evidence-trail` (.sh / .ps1) — maior superfície

| ID | Cenário | Esperado |
|----|---------|----------|
| E1 | Sem pasta `.github/evidence/` | F |
| E2 | Pasta vazia ou só `.md` vazios | F |
| E3 | Um `.md` com linha de tabela preenchida (não separador) | P (mínimo global) |
| E4 | `command-execution-report-template.md` com comando preenchido e Exit não numérico | F |
| E5 | `source-map-template.md` com claim preenchida sem ref/verificado | F |
| E6 | `confidence-score-template.md` score fora 0–1 | F |
| E7 | score &lt; 0.7 sem validation ref / sem match em `validation-history` | F |
| E8 | `evidence-trail-template.md` com linhas de dados e Ref vazio | F |
| E9 | `workflow-state.md` com `phase: review` + sem `validation-report-template.md` | F |
| E10 | `phase: review` + relatório sem tabela populada em **## Scripts** | F |
| E11 | `phase: review` + Scripts OK mas **Conclusão** só placeholder `pass \| fail` | F |
| E12 | `phase: review` + Scripts com Exit numérico + linha `pass` ou `fail` em **## Conclusão** | P |
| E13 | `phase: review` + tabela **Gaps** com coluna “Impacto” não deve ser validada como Script/Exit | P (regressão) |
| E14 | UQ bloqueante open sem `blocker-declaration*.md` e sem “BLOCKED” em evidence | W (stderr) |
| E15 | UQ open não bloqueante sem blocker | P (sem WARN) |

---

### 5. `collect-workflow-metrics` (.sh / .ps1)

| ID | Cenário | Esperado |
|----|---------|----------|
| C1 | Projeto mínimo sem `metrics/` | P + cria `workflow-metrics-report.md` |
| C2 | `critical_blockers`: UQ open+bloqueante incrementa métrica | verificar número no markdown gerado |
| C3 | `critical_blockers`: open+não bloqueante não incrementa | paridade com memory script |
| C4 | `contradictions_open` com cabeçalho `Status / Resolução` + `pendente` | contagem &gt; 0 se aplicável |
| C5 | Conteúdo do relatório: presença das secções Experimento A–E | assert estrutural (não golden completo) |

Evitar asserts em **timestamp** ou path absoluto do gerador local; opcional normalizar `Projeto alvo` no assert.

---

### 6. `run-tests` (.sh / .ps1)

| ID | Cenário | Esperado |
|----|---------|----------|
| T1 | Sem solution/projeto de teste configurado | documentar comportamento atual (F ou skip) |
| T2 | Com fixture mínima que `dotnet test` / `npm test` conclui em &lt; N s | P — **ou** mock: variável de ambiente `WORKFLOW_RUN_TESTS_CMD` (só se aprovado por ADR) para substituir comando |

**Risco:** dependência de SDK. Plano: fixture `examples/pilot-target` ou projeto `tests/fixtures/minimal-dotnet` versionado só para CI, **ou** teste de integração marcado `@slow` / job separado.

---

### 7. `check-format` (.sh / .ps1)

| ID | Cenário | Esperado |
|----|---------|----------|
| F1 | Repo sem formatter / sem ficheiros alvo | documentar exit atual |
| F2 | Ficheiro intencionalmente mal formatado | F |
| F3 | Após formatar fixture | P |

---

### 8. `validate-solution` (.sh / .ps1)

| ID | Cenário | Esperado |
|----|---------|----------|
| V1 | Fixture que falha no **primeiro** sub-script | F + propagação correta |
| V2 | Fixture “piloto feliz” (stack + gates + memory + evidence + tests + format) | P |

Implementação típica: **reutilizar** `examples/pilot-target` como fixture dourada para V2 em CI Linux; V1 construir fixtures que quebram cada sub-passo (cópia parcial do piloto).

---

## Ordem de implementação sugerida

1. Infra + README + 1 prova de conceito: `check-stack-defined` (BATS + Pester).  
2. `check-approval-gates` → `check-memory-consistency` → `check-evidence-trail`.  
3. `collect-workflow-metrics`.  
4. `validate-solution` (orquestração).  
5. `run-tests` / `check-format` (dependem de toolchain — último ou job condicional).

---

## Métricas de sucesso

- **Cobertura de cenários**: ≥ 90% dos IDs da tabela acima implementados para `.sh`; paridade ≥ 85% para `.ps1` (exceções documentadas).  
- **CI verde** em `master` com os dois runners.  
- **Regressão zero** nas políticas 04–07 quando scripts mudarem (testes falham primeiro).

---

## Referência

- Inventário atual: `workflow/scripts/` (16 ficheiros).  
- Políticas relacionadas: `workflow/workflow/05-evidence-trail-policy.md`, `04-memory-policy.md`, `06-validation-policy.md`.  
- Melhoria anterior (templates): `docs/04-workflow-templates-integrity-improvements.md`.
