# Execução — workflow integrity (rodada próxima)

Data: 2026-05-17  

## Itens aplicados

| Item | Ação |
|------|------|
| P0 instructions | Frontmatter `description` + `applyTo` nas 10 instructions em `workflow/instructions/`; piloto sincronizado. |
| P0 skills | Frontmatter `name`/`description` e corpo com **Quando usar**, **Entradas**, **Saídas**, **Checklist**, **Evidence esperada**, **Critério de parada** (paridade com `agents-skill` onde faltava). |
| P0 bootstrap + contrato skills | `bootstrap-manifest.md` + `bootstrap-target-project.prompt.md` passam a copiar `workflow/skills/*` → `.github/skills/`; `AGENTS.md` lista `skills/` no alvo; piloto com 11 skills. |
| P1 prompts Functions/Workers | `implement-azure-function.prompt.md` e `implement-worker.prompt.md` exigem skill correspondente. |
| P1 task-memory | Template e piloto: coluna **Complexidade** alinhada a `decompose-atomic-tasks.prompt.md`. |
| P1 memory scripts | `check-memory-consistency.sh`/`.ps1`: bloqueio por coluna **Impacto** (cabeçalho), não por heurística na linha; enum inválido/vazio em `open` falha. |
| P1 evidence confidence | Template com coluna **Validation ref**; scripts exigem ref que aparece em linha `user-validation` + `pass` quando score &lt; 0.7; `validation-history` ausente → `/dev/null` no bash. |
| P2 workflow-state | Template e piloto: `last_self_consistency_ref` + `last_self_consistency_result` (substituem texto livre único). |
| P2 agents Copilot | Frontmatter `name` + `description` em todos os `workflow/agents/*-agent.md` (especificação + descoberta; sem segundo ficheiro `.agent.md`). |

## Self-consistency

- `bash .github/scripts/check-memory-consistency.sh` e `check-evidence-trail.sh` no piloto: **OK**.
- Mesma validação com `pwsh` nos `.ps1`: **OK**.
- Entrada em `memory/validation-history.md` (piloto): `self-consistency | pass` para esta rodada; `workflow-state` atualizado com `last_self_consistency_ref` correspondente.

## Notas

- Correção acidental: ficheiro escrito sob `IAL-Agentic/...` foi removido; conteúdo correto está em `IA-Agentic/examples/pilot-target/.github/memory/unresolved-questions.md`.
- Decisão P0: **copiar skills para o alvo** no bootstrap (alternativa ao path fixo só no repo motor).
