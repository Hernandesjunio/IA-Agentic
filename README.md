# IA-Agentic

Repositório **motor (stateless)** da esteira agentic para desenvolvimento backend (.NET API, Azure Functions, Workers, SQL Server). O estado de entregas e artefactos operacionais vivem no **projeto alvo**, em `/.github/` (copiado a partir de `workflow/templates/` no bootstrap).

## Início rápido

1. Abrir o workspace com este repositório e o **projeto alvo** (aplicação).
2. Entrada da esteira: [`workflow/agents/orchestrator-agent.md`](workflow/agents/orchestrator-agent.md).
3. Se `/.github/` estiver incompleto no alvo, seguir [`workflow/prompts/bootstrap-target-project.prompt.md`](workflow/prompts/bootstrap-target-project.prompt.md) e [`workflow/templates/bootstrap-manifest.md`](workflow/templates/bootstrap-manifest.md).
4. Requisitos e roadmap: [`docs/REQUIREMENTS.md`](docs/REQUIREMENTS.md), [`docs/Fase01.md`](docs/Fase01.md) … [`docs/Fase11.md`](docs/Fase11.md).

## Mapa do repositório

| Área | Conteúdo |
|------|-----------|
| [`workflow/workflow/`](workflow/workflow/) | Políticas 00–13 (overview, BMAD, routing, handoff, memory, evidence, validation, gates, …) |
| [`workflow/agents/`](workflow/agents/) | Definições dos agentes (orchestrator, po, architect, techlead, …) |
| [`workflow/prompts/`](workflow/prompts/) | Prompts reutilizáveis |
| [`workflow/skills/`](workflow/skills/) | Skills por domínio |
| [`workflow/instructions/`](workflow/instructions/) | Instruções por área (Copilot/IDE) |
| [`workflow/templates/`](workflow/templates/) | Moldes para o alvo (BMAD, memory, evidence, gates, ADR, …) |
| [`workflow/scripts/`](workflow/scripts/) | Scripts de validação (cópia em `/.github/scripts/` no alvo) |
| [`workflow/scripts/tests/`](workflow/scripts/tests/) | Testes de contrato (BATS + Pester opcional) destes scripts |
| [`examples/pilot-target/`](examples/pilot-target/) | Piloto de referência (API + `.github/` preenchido) |
| [`docs/`](docs/) | Documentação de requisitos, fases e planos de melhoria |

## Gates e handoff (resumo)

- **Stack:** `/.github/stack.md` com `status: defined`.
- **Arquitetura / tech lead:** `/.github/gates/architect-approval.md` e `/.github/gates/techlead-approval.md` com `status: APPROVED` antes de implementar (semântica: `workflow/workflow/09-approval-gates-policy.md`).
- **Handoff:** memory e evidence no alvo atualizados; último **self-consistency** `pass` em `/.github/memory/validation-history.md` (protocolo: `workflow/workflow/03-handoff-protocol.md`).

Detalhe completo dos agentes, skills, prompts, políticas de memory/evidence e scripts de validação: **[`AGENTS.md`](AGENTS.md)**.

## Testes dos scripts de workflow

Requer **Node.js** (`npx`) ou `bats` no PATH; para PowerShell, **Pester 5+** opcional (`Install-Module Pester`).

```bash
cd workflow/scripts/tests
./run-workflow-tests.sh bats    # só BATS
./run-workflow-tests.sh pester # Pester (se instalado)
./run-workflow-tests.sh all    # BATS + Pester
```

## Manutenção

Alterações a agentes, skills, prompts, policies ou templates: seguir [`workflow/skills/agents-skill.md`](workflow/skills/agents-skill.md) e atualizar [`AGENTS.md`](AGENTS.md) com patch mínimo.
