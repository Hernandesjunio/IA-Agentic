# IA-Agentic

Esteira agentic **stateless** para desenvolvimento backend com Copilot / Cursor / VS Code.

## Documentação

| Arquivo | Descrição |
|---------|-----------|
| [REQUIREMENTS.md](REQUIREMENTS.md) | Requisitos, gates, diagrama de fluxo |
| [Prompt.md](Prompt.md) | Prompt para evolução da esteira |
| [workflow/README.md](workflow/README.md) | Motor da esteira (pastas e uso) |
| Fase01.md … Fase11.md | Roadmap de implementação do conteúdo |

## Início rápido

1. Abra workspace com este repo + **projeto alvo** (aplicação ou piloto `examples/pilot-target/`).
2. Instrua o `workflow/agents/orchestrator-agent.md`.
3. Execute bootstrap: `workflow/prompts/bootstrap-target-project.prompt.md`.
4. Defina `stack.md` no projeto alvo (`/.github/stack.md`).

**Exercícios:** Fase 3–5 e [Fase 11 métricas](../workflow/exercises/fase11-metrics-experiment.md) no piloto `examples/pilot-target/`

**Roadmap:** Fases 01–11 concluídas — ver `Fase11.md`

## Estrutura criada

Todo o motor está em [`workflow/`](workflow/) — agentes, políticas 00–13, templates e scripts.

Documentos do `Prompt.md`: catálogo (`10-document-catalog`), qualidade (`11-quality-criteria`), riscos (`12-risks-tradeoffs`), diagrama (`13-workflow-diagram`).
