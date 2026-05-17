# Self-consistency check

Execute **antes de cada handoff** no projeto alvo.

**Paths:** os itens em **Verificar** usam nomes curtos (`stack.md`, `gates/*`, `memory/*`, …). No projeto alvo, estes artefactos vivem sob `/.github/` (ex.: `/.github/stack.md`, `/.github/gates/`, `/.github/memory/validation-history.md`). Mapa de cópia: `workflow/templates/bootstrap-manifest.md`.

## Verificar

Antes de marcar `pass`, listar explicitamente (na nota de `validation-history`) o resultado de **cada** item abaixo (`ok` / `fail` / `n/a`).

1. `stack.md` — campos coerentes com `project-facts.md`
2. `gates/*` — status compatível com BMAD e memory; se `APPROVED`, exige `approved_by: human` e metadados conforme `09-approval-gates-policy.md`
3. `memory/*` — sem contradição com `evidence/`
4. `task-memory.md` — tarefas alinhadas ao execution plan
5. `unresolved-questions.md` — sem bloqueios críticos `open`
6. Requisitos — critérios de aceite, premissas e dúvidas estão explícitos
7. Próximo agente — recebe contexto suficiente para continuar sem inferir
8. Complexidade — nota, técnica, confidence e blockers estão registrados quando aplicável

## Saída

Adicionar uma linha em `validation-history.md` no formato canônico:

| Timestamp | Tipo | Resultado | Agente | Notas |
|-----------|------|-----------|--------|-------|
| <ISO8601> | self-consistency | pass/fail | <agente atual> | <inconsistências, blockers ou OK> |

## Regra

- `fail` → não fazer handoff; corrigir memory, declarar blocker ou escalar
- `pass` → atualizar `workflow-state.md` com próximo agente, `last_self_consistency_ref` (âncora em `validation-history.md`) e `last_self_consistency_result`
- Requisito ambíguo sem critério de aceite testável → `fail` e blocker
- `pass` é **condição necessária**, não suficiente: no primeiro teste e em entregas críticas, o humano deve fazer **spot-check** de pelo menos um artefacto da etapa (stack, gate, memory ou evidence) antes de avançar
- Não marcar `pass` se algum item da checklist acima estiver `fail` ou não verificado
