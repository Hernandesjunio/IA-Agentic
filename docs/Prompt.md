# Prompt — estruturação da agentic workflow

Use o texto abaixo em outra IA ou no Agent mode deste repositório.

---

Aja como especialista em Agentic Workflow para desenvolvimento backend com GitHub Copilot, VS Code, Cursor, BMAD, MCP, prompt engineering, skills, custom instructions e técnicas anti-alucinação.

## Contexto

Estou criando uma esteira agentic **stateless** para desenvolvimento backend:

- APIs .NET, Azure Functions, Workers/Console, SQL Server
- Testes automatizados, validações `.ps1` / `.sh`
- ADRs, diagramas Mermaid, handoff entre agentes
- Memória persistente **somente no projeto alvo** (não no repo do workflow)

### Modelo de workspace (obrigatório)

Dois projetos na mesma workspace:

1. **Projeto workflow** — políticas, definições de agentes, prompts, skills, instructions e **templates** de estado (sem dados de entrega).
2. **Projeto alvo** — aplicação a construir/refatorar; todo estado operacional em `/<projeto-alvo>/.github/` (memory, evidence, BMAD preenchido, `stack.md`, gates de aprovação).

A sessão inicia com instrução ao **orchestrator-agent**, que executa **bootstrap** (copiar templates → projeto alvo) antes de qualquer outro trabalho.

### Fluxo e agentes

- **Entrada única:** orchestrator-agent (classifica: nova feature | refatoração | correção de bug).
- **Roteamento flexível:** nem toda atividade começa no PO (ex.: refinar história → artefatos → architect).
- **Gates:** sem `stack.md` definido, ninguém avança além de bootstrap/orchestrator/stack.
- **Desenvolvimento:** só após aprovação explícita de **architect-agent** e **techlead-agent** (`APPROVED`); `BLOCKED` por segurança/fragilidade/ambiguidade → refinamento, sem código.
- **Handoff:** persistir memory no projeto alvo + self-consistency antes de passar ao próximo agente.

Agentes prioritários na fase inicial: orchestrator, po, architect, techlead, backend-developer, memory. Demais agentes (reviewer, security, database, test, devops) em fases posteriores.

### Técnicas obrigatórias

- evidence trail, negative validation, user as validation
- blocker declaration, confidence scoring, contradiction escalation
- ground truth policy, atomic task decomposition
- persistent memory consistency (no projeto alvo)
- validation scripts no projeto alvo
- handoff protocol com self-consistency pré-handoff
- decision log, ADR integration, Mermaid

## Tarefa

Estruture o **projeto workflow** (templates + motor) e documente o que será **instanciado no projeto alvo**, alinhado a `REQUIREMENTS.md`.

## Entregue

1. Estrutura de pastas do **projeto workflow** e do **projeto alvo** (pós-bootstrap).
2. Documentos obrigatórios vs opcionais (em cada repo).
3. Responsabilidade de cada documento.
4. Especificação dos agentes (objetivo, entrada, saída, restrições, parada, escalação) — destacar orchestrator, architect e techlead com política APPROVED/BLOCKED.
5. Skills e instructions necessárias.
6. Prompt files reutilizáveis (incluir `bootstrap-target-project` e `self-consistency-check`).
7. Templates BMAD, stack, gates, evidence, memory.
8. Estratégia de memória no **projeto alvo** (workflow sem estado).
9. Estratégia de validação com scripts no **projeto alvo**.
10. Fluxo Mermaid completo (orchestrator → gates → handoff).
11. Roadmap incremental em fases.
12. Critérios objetivos de qualidade da workflow.

## Implementação neste repositório

Artefatos gerados em `workflow/` conforme entregáveis acima. Consulte:

- `workflow/workflow/10-document-catalog.md` — itens 2–3
- `workflow/workflow/11-quality-criteria.md` — item 12
- `workflow/workflow/12-risks-tradeoffs.md` — restrições (justificativas)
- `workflow/workflow/13-workflow-diagram.md` — item 10

## Restrições

- Não implementar código da aplicação alvo.
- Workflow **nunca** armazena estado de operação — apenas templates.
- Todo estado, memory e `stack.md` ficam no `.github/` do **projeto alvo**.
- Não prosseguir sem stack definida.
- Não iniciar desenvolvimento sem architect + techlead APPROVED.
- Evitar agentes demais na fase 1; priorizar Copilot/VS Code.
- Separar claramente: instruction, prompt, skill, agent, template, memory (instância), evidence (instância).
- Justificativa técnica por decisão; riscos, trade-offs e simplificações.
