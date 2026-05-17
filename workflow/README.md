# Agentic Workflow (motor)

Repositório **stateless** da esteira agentic para desenvolvimento backend. Não armazena estado de operações — apenas políticas, agentes, prompts, skills, instructions e **templates**.

## Piloto

`../examples/pilot-target/` — API + testes; fase `review`. Exercícios: `exercises/fase03-*` … `fase05-*`.

## Uso

1. Abra um workspace com **dois projetos**: este repositório (workflow) + projeto alvo (aplicação ou piloto).
2. Inicie a sessão instruindo o **orchestrator-agent** (`agents/orchestrator-agent.md`).
3. Execute o bootstrap (`prompts/bootstrap-target-project.prompt.md`) para copiar templates → `/<projeto-alvo>/.github/`.
4. Defina `stack.md` no projeto alvo antes de qualquer etapa além de bootstrap/refino de stack.
5. Complete BMAD, classifique complexidade quando aplicável e obtenha aprovações em `gates/` antes de desenvolvimento.

## Estrutura

| Pasta | Conteúdo |
|-------|----------|
| `workflow/` | Políticas 00–13 (overview, gates, catalog, quality, diagrama) |
| `agents/` | Definições de agentes (`agents/README.md`) |
| `exercises/` | Walkthroughs (Fase 3–5, 11) |
| `experiments/` | Protocolos A–E (Fase 11) |
| `prompts/` | Prompts reutilizáveis |
| `skills/` | Skills por domínio técnico |
| `instructions/` | Instruções Copilot/IDE por área |
| `templates/` | Moldes copiados ao projeto alvo no bootstrap |
| `scripts/` | Scripts de validação (copiados ao alvo) |
| `copilot/` | Instruções de referência para o repo workflow |

## Catálogo

Obrigatoriedade por núcleo: `workflow/10-document-catalog.md`.

## Referências

- `../REQUIREMENTS.md` — requisitos e diagrama de fluxo
- `../Prompt.md` — prompt para evolução da esteira
- `../Fase01.md` … `../Fase11.md` — roadmap de implementação

## Bootstrap → projeto alvo

Ver `templates/bootstrap-manifest.md` para o mapa de cópia `templates/` → `/<alvo>/.github/`.
