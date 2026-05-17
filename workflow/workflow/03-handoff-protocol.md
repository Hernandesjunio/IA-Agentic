# 03 — Handoff protocol

## Antes do handoff

1. Atualizar arquivos em `/<alvo>/.github/memory/` relevantes à etapa.
2. Registrar evidence em `/<alvo>/.github/evidence/` quando aplicável.
3. Executar **self-consistency check** (`prompts/self-consistency-check.prompt.md`) e, quando aplicável, `check-handoff-consistency` em `/.github/scripts/`.
4. Confirmar que não há blocker crítico `open` em `unresolved-questions.md`.
5. Atualizar `workflow-state.md` com fase e próximo agente.

## Self-consistency

Segundo passo que compara:

- memory vs evidence vs gates vs stack
- requisitos, premissas e critérios de aceite vs BMAD/task-memory
- blockers abertos vs próxima etapa
- Registra linha em `validation-history.md`: `self-consistency | pass/fail`
- Em `fail`: não fazer handoff; escalar ou corrigir memory
- `pass` não substitui revisão humana nas primeiras execuções: spot-check de pelo menos um artefacto (stack, gate, memory ou evidence) antes do handoff

## Pacote de handoff

Hints declarativos por agente (opcional): frontmatter `handoff` em `workflow/agents/*.md` — ver `workflow/agents/README.md`. Não substituem esta política nem `workflow-state.md` no alvo.

Entregar ao próximo agente:

- Caminho do projeto alvo
- `workflow-state.md` (fase, tipo de trabalho)
- Links para artefatos BMAD/gates atualizados
- Lista de bloqueios abertos (`unresolved-questions.md`)
- Última linha `self-consistency | pass` em `validation-history.md`
- Evidence relevante para as decisões e validações da etapa
- Diagrama de handoff/arquitetura atualizado quando o fluxo da entrega mudar

> Nota: o `memory-agent` existe para **consolidação/auditoria** quando necessário (sessões longas, merge, contradições). No fluxo normal, **cada agente** atualiza memory antes do handoff; não dependa do `memory-agent` como passo obrigatório.

## Critérios de parada

- Gate não satisfeito
- `BLOCKED` em aprovação
- Self-consistency `fail` sem resolução
- Requisito ambíguo sem critério de aceite testável
- Blocker crítico `open` sem ação de desbloqueio definida
