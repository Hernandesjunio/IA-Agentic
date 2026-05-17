# Copilot instructions (workflow repo)

Este repositório é o **motor** da esteira agentic. Não contém estado de entregas.

## Ao trabalhar em um projeto alvo

1. Use o estado em `/<projeto-alvo>/.github/` (stack, gates, memory).
2. Respeite gates: stack `defined`, architect + techlead `APPROVED` antes de codar.
3. Inicie pelo orchestrator-agent e bootstrap se `.github/` não existir.
4. Atualize memory e rode self-consistency antes de handoff.

## Referências

- `workflow/00-agentic-workflow-overview.md`
- `workflow/09-approval-gates-policy.md`
- `../REQUIREMENTS.md`
