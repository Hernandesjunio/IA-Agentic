# Fase 11 — Roadmap e qualidade (alinhado ao Prompt.md)

## Ordem de implementação

| Iteração | Conteúdo | Pasta / artefato |
|----------|----------|------------------|
| 1 | Workflow documental + gates + diagrama | `workflow/workflow/00`–`13` |
| 2 | Templates + bootstrap | `workflow/templates/`, `bootstrap-manifest.md` |
| 3 | Agentes core (6) | `workflow/agents/` |
| 4 | Anti-alucinação | policies 05–08, evidence templates, blocker template |
| 5 | Workload packs | `instructions/`, `skills/` |
| 6 | Scripts validação | `workflow/scripts/` → cópia no alvo |
| 7 | Copilot no alvo | `target-copilot-instructions.md.template` |
| 8 | Experimentos A–E | métricas abaixo |

## Métricas (detalhe em `workflow/workflow/11-quality-criteria.md`)

- Acurácia da solução vs baseline sem workflow
- Retrabalho (tarefas reabertas)
- Falhas de regra de negócio
- Testes gerados e passando
- Comandos com evidence
- Contradições em `contradiction-log`
- Clareza de handoff (self-consistency pass rate)
- Consumo de contexto por etapa

## Modelo de workspace

1. Repo **IA-Agentic** (workflow stateless)
2. Repo **aplicação** (estado em `/.github/`)

## Início de sessão

1. orchestrator-agent + `bootstrap-target-project.prompt.md`
2. `stack.md` → defined
3. Fluxo conforme `13-workflow-diagram.md`
