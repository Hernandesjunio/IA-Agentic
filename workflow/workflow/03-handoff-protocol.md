# 03 — Handoff protocol

## Antes do handoff

1. Atualizar arquivos em `/<alvo>/.github/memory/` relevantes à etapa.
2. Registrar evidence em `/<alvo>/.github/evidence/` quando aplicável.
3. Executar **self-consistency check** (`prompts/self-consistency-check.prompt.md`).
4. Atualizar `workflow-state.md` com fase e próximo agente.

## Self-consistency

Segundo passo que compara:

- memory vs evidence vs gates vs stack
- Marca em `validation-history.md`: `consistency-check: pass | fail`
- Em `fail`: não fazer handoff; escalar ou corrigir memory

## Pacote de handoff

Entregar ao próximo agente:

- Caminho do projeto alvo
- `workflow-state.md` (fase, tipo de trabalho)
- Links para artefatos BMAD/gates atualizados
- Lista de bloqueios abertos (`unresolved-questions.md`)

## Critérios de parada

- Gate não satisfeito
- `BLOCKED` em aprovação
- Self-consistency `fail` sem resolução
